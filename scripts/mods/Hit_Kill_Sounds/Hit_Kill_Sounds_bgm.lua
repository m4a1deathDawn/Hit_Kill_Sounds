-- luacheck: globals get_mod Managers Mods Wwise CLASS Vector3 Quaternion
local HKS = get_mod("Hit_Kill_Sounds")

local BGM = {}

local MUSIC_ZONE_GROUP = "music_zone"
local HUB_GAME_MODE = "hub"
local SILENCED_MUSIC_ZONE = "None"
local WWISE_GAME_SYNC_MANAGER_PATH = "scripts/managers/wwise_game_sync/wwise_game_sync_manager"
local LIVE_VOLUME_DECAY = 0.01
local LIVE_VOLUME_MIN_DISTANCE = 0
local LIVE_VOLUME_MAX_DISTANCE = 100
local STOP_FADE_OUT_DURATION = 0.4
local MAX_INIT_RETRIES = 5
local INIT_RETRY_INTERVAL = 0.5
local PLAYING_POLL_INTERVAL = 0.5

local BGM_FILES = {
    "Lobby_BGM1.mp3",
    "Lobby_BGM2.mp3",
    "Lobby_BGM3.mp3",
    "Lobby_BGM4.mp3",
    "Lobby_BGM5.mp3",
    "Lobby_BGM6.mp3",
}

local BGM_PATHS = {}
local BGM_FILESYSTEM_PATHS = {}

for i, filename in ipairs(BGM_FILES) do
    BGM_PATHS[i] = "mods/Hit_Kill_Sounds/audio/BGM/" .. filename
    BGM_FILESYSTEM_PATHS[i] = "../mods/Hit_Kill_Sounds/audio/BGM/" .. filename
end

local simple_audio
local initialized = false
local manager_hook_installed = false
local native_music_suppressed = false
local native_restore_pending = false
local native_restore_state
local native_restore_from_mission = false
-- DMF namespaces this table by Mod and keeps it when Mod objects are rebuilt.
local native_restore_storage = HKS:persistent_table("Hit_Kill_Sounds_native_music_restore_v1")
local custom_bgm = false
local failed_tracks = {}
local track_unexpected_stops = {}
local MAX_UNEXPECTED_STOP_RETRIES = 2
local play_id
local current_index
local previous_index
local generation = 0
local last_mode
local playback_blocked = false
local files_valid
local warnings = {}
local saved_native_music_state
local volume_update_pending = false
local bgm_clock = 0
local init_retry_count = 0
local retry_after_clock = 0
local next_playing_poll_at = 0
local preview_suspended = false

local function loc_bgm(key, fallback, ...)
    if HKS and type(HKS.localize) == "function" then
        local ok, text = pcall(HKS.localize, HKS, key, ...)
        if ok and type(text) == "string" and text ~= "" and text ~= "<" .. key .. ">" then
            return text
        end
    end
    if select("#", ...) > 0 then
        local ok_fmt, formatted = pcall(string.format, fallback, ...)
        if ok_fmt then
            return formatted
        end
    end
    return fallback
end

local function warn_once(key, message)
    if warnings[key] then
        return
    end

    warnings[key] = true
    HKS:warning("%s", message)
end

local function get_game_mode_name()
    local state = Managers and Managers.state
    local game_mode = state and state.game_mode

    if not game_mode or type(game_mode.game_mode_name) ~= "function" then
        return nil
    end

    local ok, game_mode_name = pcall(function()
        return game_mode:game_mode_name()
    end)

    return ok and game_mode_name or nil
end

local function is_hub()
    return get_game_mode_name() == HUB_GAME_MODE
end

local function is_gameplay_ui_ready()
    local ui = Managers and Managers.ui

    if not ui or type(ui.get_current_sub_state_name) ~= "function" then
        return false
    end

    local ok, sub_state_name = pcall(function()
        return ui:get_current_sub_state_name()
    end)

    return ok and sub_state_name == "GameplayStateRun"
end

local function should_run()
    return (type(HKS.is_enabled) ~= "function" or HKS:is_enabled())
        and HKS:get("enabled") ~= false
        and HKS:get("lobby_bgm_enabled") == true
        and is_hub()
end

local function get_simple_audio()
    if simple_audio == nil and get_mod then
        simple_audio = get_mod("SimpleAudio")
    end

    return simple_audio
end

local function file_exists(path)
    local lua_mods = Mods and Mods.lua
    local lua_io = lua_mods and lua_mods.io

    if not lua_io or type(lua_io.open) ~= "function" then
        return nil
    end

    local ok, handle = pcall(lua_io.open, path, "rb")
    if not ok or not handle then
        return false
    end

    pcall(function()
        handle:close()
    end)

    return true
end

local function validate_bgm_files()
    for _, path in ipairs(BGM_FILESYSTEM_PATHS) do
        if file_exists(path) == false then
            warn_once(
                "missing_file",
                loc_bgm(
                    "bgm_warn_missing_file",
                    "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because the file is missing: %s",
                    tostring(path)
                )
            )
            return false
        end
    end

    return true
end

local function get_volume()
    local volume = tonumber(HKS:get("lobby_bgm_volume")) or 100

    if volume < 0 then
        return 0
    elseif volume > 100 then
        return 100
    end

    return volume
end

local function apply_live_volume(active_play_id)
    local SimpleAudio = get_simple_audio()

    if not active_play_id or not SimpleAudio or type(SimpleAudio.set_position) ~= "function" then
        return false
    end

    -- SimpleAudio 的公开实时增益入口是 set_position。通过固定虚拟距离生成
    -- 0-100 的 spatial_volume，并传入覆盖位置，避免改变真实 BGM 的空间位置。
    -- 播放实例以 100 为 base volume，确保音量滑块可以双向调整。
    local distance = (100 - get_volume()) / 2
    local ok, updated = pcall(function()
        return SimpleAudio.set_position(
            active_play_id,
            Vector3(0, 0, distance),
            LIVE_VOLUME_DECAY,
            LIVE_VOLUME_MIN_DISTANCE,
            LIVE_VOLUME_MAX_DISTANCE,
            Vector3.zero(),
            Quaternion.identity()
        )
    end)

    return ok and updated == true
end

local function valid_play_id(value)
    local numeric_id = tonumber(value)

    return numeric_id and numeric_id > 0
end

local function choose_next_index()
    local candidates = {}
    local excluded_index = current_index or previous_index
    for index = 1, #BGM_PATHS do
        if not failed_tracks[index] then
            candidates[#candidates + 1] = index
        end
    end
    if #candidates > 1 and excluded_index then
        for i = #candidates, 1, -1 do
            if candidates[i] == excluded_index then
                table.remove(candidates, i)
            end
        end
    end
    return #candidates > 0 and candidates[math.random(#candidates)] or nil
end

local function official_music_zone_state()
    local wwise_game_sync = Managers and Managers.wwise_game_sync
    local wwise_state_groups = wwise_game_sync and wwise_game_sync._wwise_state_groups
    local zone_group = wwise_state_groups and wwise_state_groups[MUSIC_ZONE_GROUP]
    local zone_state

    if zone_group and type(zone_group.wwise_state) == "function" then
        local ok, state = pcall(function()
            return zone_group:wwise_state()
        end)

        if ok and type(state) == "string" then
            zone_state = state
        end
    end

    local mission_manager = Managers and Managers.state and Managers.state.mission
    local mission
    if mission_manager and type(mission_manager.mission) == "function" then
        local ok, result = pcall(function()
            return mission_manager:mission()
        end)

        if ok then
            mission = result
        end
    end

    local mission_state = mission and mission.wwise_state
    local mission_state_confirmed = type(mission_state) == "string"
        and mission_state ~= "" and mission_state ~= SILENCED_MUSIC_ZONE

    -- The official zone group also follows mission.wwise_state, including transition frames.
    if mission_state_confirmed then
        zone_state = mission_state
    end

    if not zone_state and wwise_game_sync and wwise_game_sync._wwise_state_group_states then
        zone_state = wwise_game_sync._wwise_state_group_states[MUSIC_ZONE_GROUP]
    end

    -- 未知状态不应被当作恢复状态写回，否则可能把原生音乐留在 None。
    if type(zone_state) ~= "string" or zone_state == "" or zone_state == SILENCED_MUSIC_ZONE then
        return nil
    end

    return zone_state, mission_state_confirmed
end

local function save_native_restore()
    native_restore_storage.pending_restore = {
        pending = true,
        zone_state = native_restore_state,
        saved_native_music_state = saved_native_music_state,
        mission_state_confirmed = native_restore_from_mission,
        created_by = "Hit_Kill_Sounds",
    }
end

local function read_native_restore()
    local record = native_restore_storage.pending_restore
    if type(record) ~= "table" or record.created_by ~= "Hit_Kill_Sounds" or record.pending ~= true then
        return
    end

    native_restore_pending = true
    native_music_suppressed = true
    native_restore_state = record.zone_state
    native_restore_from_mission = record.mission_state_confirmed == true
    saved_native_music_state = record.saved_native_music_state
end

local function try_restore_native_music()
    if not native_music_suppressed and not native_restore_pending then
        return true
    end

    local zone_state, mission_state_confirmed = official_music_zone_state()
    -- A confirmed mission target outranks stale group/cache state during teardown and reload.
    -- A newly confirmed mission (including hub on return) can still replace that target.
    if mission_state_confirmed or not native_restore_from_mission then
        native_restore_state = zone_state or native_restore_state or saved_native_music_state
        native_restore_from_mission = mission_state_confirmed == true
    end
    native_restore_pending = true
    save_native_restore()

    if native_restore_state then
        local wwise_game_sync = Managers and Managers.wwise_game_sync
        if wwise_game_sync and type(wwise_game_sync._set_state) == "function" then
            pcall(function()
                wwise_game_sync:_set_state(MUSIC_ZONE_GROUP, native_restore_state)
            end)
        end

        -- A cache hit (or an exception after the manager changed its cache) proves nothing.
        -- Pending restore bypasses our suppression hooks; only the direct call confirms recovery.
        if Wwise and type(Wwise.set_state) == "function" then
            local ok, result = pcall(Wwise.set_state, MUSIC_ZONE_GROUP, native_restore_state)
            if ok and result ~= false then
                native_restore_pending = false
                saved_native_music_state = nil
                native_restore_state = nil
                native_restore_from_mission = false
                native_music_suppressed = false
                native_restore_storage.pending_restore = nil
                return true
            end
        end
    end

    warn_once(
        "restore_failed",
        loc_bgm(
            "bgm_warn_restore_failed",
            "[Hit_Kill_Sounds] Could not restore the official music_zone state; restoration will be retried."
        )
    )
    return false
end

local function mute_native_music()
    if native_restore_pending or not is_hub() or not Wwise or type(Wwise.set_state) ~= "function" then
        return false
    end

    saved_native_music_state = saved_native_music_state or official_music_zone_state() or HUB_GAME_MODE

    native_music_suppressed = true
    local ok = pcall(function()
        Wwise.set_state(MUSIC_ZONE_GROUP, SILENCED_MUSIC_ZONE)
    end)

    if not ok then
        -- A native call can fail after side effects; do not discard restoration state.
        try_restore_native_music()
    end

    return ok
end

local function stop_playback_only()
    generation = generation + 1
    volume_update_pending = false

    local active_play_id = play_id
    play_id = nil

    local SimpleAudio = get_simple_audio()
    if active_play_id and SimpleAudio and type(SimpleAudio.stop_file) == "function" then
        pcall(SimpleAudio.stop_file, active_play_id, STOP_FADE_OUT_DURATION)
    end
end

local function block_playback(key, message)
    playback_blocked = true
    warn_once(key, message)

    if native_music_suppressed or native_restore_pending then
        try_restore_native_music()
    end
end

local function play_track(index)
    if native_restore_pending then
        return false
    end

    local SimpleAudio = get_simple_audio()
    local path = BGM_PATHS[index]

    if not SimpleAudio or type(SimpleAudio.play_file) ~= "function"
        or type(SimpleAudio.stop_file) ~= "function" then
        block_playback(
            "simple_audio_missing",
            loc_bgm(
                "bgm_warn_simple_audio_missing",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because "
                    .. "SimpleAudio.play_file is unavailable; official music was left unchanged."
            )
        )
        return false
    end

    if not path or not is_hub() or HKS:get("enabled") == false or HKS:get("lobby_bgm_enabled") ~= true then
        return false
    end

    local callback_generation = generation
    local ok, new_play_id = pcall(function()
        return SimpleAudio.play_file(path, {
            audio_type = "music",
            volume = 100,
            on_finished = function(finished_play_id)
                if finished_play_id ~= play_id or callback_generation ~= generation then
                    return
                end

                play_id = nil

                if not should_run() then
                    BGM.stop(true)
                    return
                end

                -- 切状态过渡帧中不直接起播，交由 BGM.update 在 GameplayStateRun 就绪后安全续播。
                if not is_gameplay_ui_ready() then
                    retry_after_clock = bgm_clock + 0.25
                    return
                end

                local next_index = choose_next_index()
                if not next_index then
                    block_playback(
                        "no_bgm_files",
                        loc_bgm(
                            "bgm_warn_no_playable_files",
                            "[Hit_Kill_Sounds] Custom Mourningstar BGM has no playable files; "
                                .. "official music was restored."
                        )
                    )
                    return
                end

                play_track(next_index)
            end,
        })
    end)

    if not ok or not valid_play_id(new_play_id) then
        -- Never leave native music suppressed while waiting for another attempt.
        try_restore_native_music()
        -- SimpleAudio 异步初始化期间先走重试计数，避免过早将有效 UserAudio 曲目永久拉黑。
        init_retry_count = init_retry_count + 1
        if init_retry_count <= MAX_INIT_RETRIES then
            retry_after_clock = bgm_clock + INIT_RETRY_INTERVAL
            return false
        end
        if custom_bgm then
            failed_tracks[index] = true
            init_retry_count = 0
            warn_once(
                "custom_track_" .. index,
                loc_bgm("bgm_warn_custom_track_failed", "[Hit_Kill_Sounds] UserAudio BGM failed: %s", tostring(path))
            )
            if choose_next_index() then
                retry_after_clock = bgm_clock + INIT_RETRY_INTERVAL
                return false
            end
            block_playback(
                "custom_all_failed",
                loc_bgm(
                    "bgm_warn_custom_all_failed",
                    "[Hit_Kill_Sounds] All UserAudio BGM tracks failed; official music was left/restored."
                )
            )
            return false
        end

        block_playback(
            "play_failed",
            loc_bgm(
                "bgm_warn_play_failed",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM playback failed for %s; official music was left/restored.",
                tostring(path)
            )
        )
        return false
    end

    init_retry_count = 0
    retry_after_clock = 0
    next_playing_poll_at = bgm_clock + PLAYING_POLL_INTERVAL
    play_id = new_play_id
    previous_index = current_index
    current_index = index

    if not apply_live_volume(new_play_id) then
        pcall(SimpleAudio.stop_file, new_play_id)
        play_id = nil
        block_playback(
            "live_volume_unavailable",
            loc_bgm(
                "bgm_warn_live_volume_unavailable",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM was not started because its live volume "
                    .. "could not be applied safely."
            )
        )
        return false
    end

    -- 原生音乐只有在 SimpleAudio 已经返回有效 play_id 后才允许静音。
    if not native_music_suppressed and not mute_native_music() then
        pcall(SimpleAudio.stop_file, new_play_id)
        play_id = nil
        block_playback(
            "native_mute_failed",
            loc_bgm(
                "bgm_warn_native_mute_failed",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM was not started because "
                    .. "the official hub music could not be safely muted."
            )
        )
        return false
    end

    return true
end

local function install_music_state_hook()
    local manager_class = CLASS and CLASS.WwiseGameSyncManager

    if not manager_class then
        local ok, result = pcall(require, WWISE_GAME_SYNC_MANAGER_PATH)
        if ok then
            manager_class = result
        end
    end

    if not manager_class then
        warn_once(
            "wwise_manager_missing",
            loc_bgm(
                "bgm_warn_wwise_manager_missing",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because "
                    .. "WwiseGameSyncManager could not be loaded."
            )
        )
        return false
    end

    local ok = pcall(function()
        HKS:hook(manager_class, "_set_state", function(func, self, group_name, new_state, ...)
            if group_name == MUSIC_ZONE_GROUP and native_music_suppressed
                and not native_restore_pending and is_hub() then
                return func(self, group_name, SILENCED_MUSIC_ZONE, ...)
            end

            return func(self, group_name, new_state, ...)
        end)
    end)

    if not ok then
        warn_once(
            "wwise_manager_hook_failed",
            loc_bgm(
                "bgm_warn_wwise_hook_failed",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because the "
                    .. "Wwise music_zone hook could not be installed."
            )
        )
        return false
    end

    manager_hook_installed = true
    return true
end

local function install_music_event_hook()
    local SimpleAudio = get_simple_audio()

    if not SimpleAudio or type(SimpleAudio.hook_sound) ~= "function" then
        return false
    end

    local ok = pcall(function()
        SimpleAudio.hook_sound("^wwise/events/music/play_music_manager$", function()
            if native_music_suppressed and not native_restore_pending and is_hub() then
                return false
            end
        end)
    end)

    return ok
end

local function native_music_control_available()
    return manager_hook_installed and Wwise and type(Wwise.set_state) == "function"
end

local function stop_bgm(reset_track)
    stop_playback_only()

    local restored = try_restore_native_music()

    if reset_track then
        current_index = nil
        previous_index = nil
    end

    return restored
end

local function reload_bgm_paths()
    local custom = HKS.HitKillSoundsCustomAudio
    local paths = custom and custom.get_bgm_paths and custom.get_bgm_paths() or {}
    custom_bgm = #paths > 0
    failed_tracks = {}
    track_unexpected_stops = {}
    current_index = nil
    previous_index = nil
    playback_blocked = false
    init_retry_count = 0
    retry_after_clock = 0
    if custom_bgm then
        BGM_PATHS = {}
        for i, path in ipairs(paths) do
            BGM_PATHS[i] = path
        end
    else
        BGM_PATHS = {}
        for i, filename in ipairs(BGM_FILES) do
            BGM_PATHS[i] = "mods/Hit_Kill_Sounds/audio/BGM/" .. filename
        end
    end
    -- Custom paths were already validated at startup/rescan. No manifest/track disk I/O in update/callbacks.
    files_valid = custom_bgm or validate_bgm_files()
    if files_valid == false then
        playback_blocked = true
    end
end

BGM.init = function()
    if initialized then
        return
    end

    read_native_restore()
    get_simple_audio()
    install_music_state_hook()
    install_music_event_hook()
    if native_restore_pending then
        try_restore_native_music()
    end

    reload_bgm_paths()
    initialized = true
end

BGM.refresh_playlist = function()
    if not initialized then
        return
    end
    local was_playing = play_id ~= nil
    if was_playing then
        stop_playback_only()
    end
    reload_bgm_paths()
    if not preview_suspended then
        if should_run() and not playback_blocked then
            BGM.update(0)
        end
        if not play_id and (native_music_suppressed or native_restore_pending) then
            stop_bgm(true)
        end
    end
end

BGM.update = function(dt)
    bgm_clock = bgm_clock + math.max(tonumber(dt) or 0, 0)
    if native_restore_pending then
        try_restore_native_music()
    end

    if not initialized or native_restore_pending then
        return
    end

    local game_mode_name = get_game_mode_name()
    if game_mode_name ~= last_mode then
        if last_mode == HUB_GAME_MODE or game_mode_name ~= HUB_GAME_MODE then
            stop_bgm(true)
        end

        playback_blocked = false
        failed_tracks = {}
        track_unexpected_stops = {}
        init_retry_count = 0
        retry_after_clock = 0
        last_mode = game_mode_name

        if files_valid == false then
            playback_blocked = true
        end
    end

    if preview_suspended then
        return
    end

    if not should_run() then
        if play_id or native_music_suppressed or native_restore_pending then
            stop_bgm(true)
        end

        return
    end

    if playback_blocked then
        return
    end

    -- 进入 hub 的过渡帧还没有 GameplayStateRun 时，先等待，避免对尚未
    -- 完成初始化的 SimpleAudio 实例调用 set_position。
    if not is_gameplay_ui_ready() then
        return
    end

    if play_id and volume_update_pending then
        volume_update_pending = false

        if not apply_live_volume(play_id) then
            warn_once(
                "live_volume_update_failed",
                loc_bgm(
                    "bgm_warn_live_volume_update_failed",
                    "[Hit_Kill_Sounds] Custom Mourningstar BGM volume could not be updated live; "
                        .. "the current track was kept without restarting."
                )
            )
        end
    end

    -- 周期性探活 SimpleAudio.is_file_playing，避免解码错误/设备重置不触发 on_finished 时大厅永久静音，
    -- 并按曲目记录意外停播次数，避免单首损坏曲目无限重播循环。
    if play_id and bgm_clock >= next_playing_poll_at then
        next_playing_poll_at = bgm_clock + PLAYING_POLL_INTERVAL
        local SimpleAudio = get_simple_audio()
        if SimpleAudio and type(SimpleAudio.is_file_playing) == "function" then
            local ok_play, playing = pcall(SimpleAudio.is_file_playing, play_id)
            if ok_play and playing == false then
                local stopped_index = current_index
                play_id = nil
                volume_update_pending = false
                try_restore_native_music()
                if stopped_index then
                    local stop_count = (track_unexpected_stops[stopped_index] or 0) + 1
                    track_unexpected_stops[stopped_index] = stop_count
                    if stop_count >= MAX_UNEXPECTED_STOP_RETRIES then
                        failed_tracks[stopped_index] = true
                        local failed_path = BGM_PATHS[stopped_index]
                        if custom_bgm then
                            warn_once(
                                "custom_track_" .. stopped_index,
                                loc_bgm(
                                    "bgm_warn_custom_track_failed",
                                    "[Hit_Kill_Sounds] UserAudio BGM failed: %s",
                                    tostring(failed_path)
                                )
                            )
                            if not choose_next_index() then
                                block_playback(
                                    "custom_all_failed",
                                    loc_bgm(
                                        "bgm_warn_custom_all_failed",
                                        "[Hit_Kill_Sounds] All UserAudio BGM tracks failed; "
                                            .. "official music was left/restored."
                                    )
                                )
                                return
                            end
                        elseif not choose_next_index() then
                            block_playback(
                                "play_failed",
                                loc_bgm(
                                    "bgm_warn_play_failed",
                                    "[Hit_Kill_Sounds] Custom Mourningstar BGM playback failed for %s; "
                                        .. "official music was left/restored.",
                                    tostring(failed_path)
                                )
                            )
                            return
                        end
                    end
                end
                retry_after_clock = bgm_clock + INIT_RETRY_INTERVAL
            end
        end
    end

    if not native_music_control_available() then
        block_playback(
            "native_control_unavailable",
            loc_bgm(
                "bgm_warn_native_control_unavailable",
                "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because safe "
                    .. "native hub music control is unavailable; official music was left unchanged."
            )
        )
        return
    end

    if files_valid == nil then
        files_valid = validate_bgm_files()
        if not files_valid then
            playback_blocked = true
            return
        end
    end

    if files_valid == false then
        playback_blocked = true
        return
    end

    if not play_id then
        if bgm_clock < retry_after_clock then
            return
        end

        local next_index = choose_next_index()
        if not next_index then
            block_playback(
                "no_bgm_files",
                loc_bgm(
                    "bgm_warn_no_bgm_files",
                    "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because no "
                        .. "BGM files are configured; official music was left unchanged."
                )
            )
            return
        end

        play_track(next_index)
    end
end

BGM.set_preview_suspended = function(suspended)
    local next_suspended = suspended == true
    if preview_suspended == next_suspended then
        return
    end
    preview_suspended = next_suspended
    if next_suspended then
        stop_playback_only()
        if is_hub() and native_music_control_available() and not native_music_suppressed then
            mute_native_music()
        end
    else
        if initialized and should_run() and not playback_blocked then
            BGM.update(0)
        end
        if not play_id and (native_music_suppressed or native_restore_pending) then
            stop_bgm(true)
        end
    end
end

BGM.stop = function(reset_track)
    preview_suspended = false
    return stop_bgm(reset_track == true)
end

BGM.on_setting_changed = function(setting_id)
    if setting_id == "lobby_bgm_volume" then
        if play_id and should_run() then
            if is_gameplay_ui_ready() then
                if not apply_live_volume(play_id) then
                    warn_once(
                        "live_volume_update_failed",
                        loc_bgm(
                            "bgm_warn_live_volume_update_failed",
                            "[Hit_Kill_Sounds] Custom Mourningstar BGM volume could not be updated live; "
                                .. "the current track was kept without restarting."
                        )
                    )
                end
            else
                volume_update_pending = true
            end
        end

        return
    end

    if setting_id == "enabled" or setting_id == "lobby_bgm_enabled" then
        playback_blocked = false
        failed_tracks = {}
        track_unexpected_stops = {}
        init_retry_count = 0
        retry_after_clock = 0

        if should_run() then
            BGM.update(0)
        else
            BGM.stop(true)
        end
    end
end

BGM.shutdown = function()
    preview_suspended = false
    -- stop_bgm invalidates callbacks before stopping our instance and persisting any failed restore.
    stop_bgm(true)
    initialized = false
    last_mode = nil
    init_retry_count = 0
    retry_after_clock = 0
end

HKS.HitKillSoundsBGM = BGM

return BGM
