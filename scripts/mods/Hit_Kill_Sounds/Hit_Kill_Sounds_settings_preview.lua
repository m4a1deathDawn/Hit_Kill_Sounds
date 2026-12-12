-- luacheck: globals get_mod Managers require pairs ipairs pcall math tostring tonumber RESOLUTION_LOOKUP Vector3 Quaternion
local HKS = get_mod("Hit_Kill_Sounds")

local ok_hud_util, HudUtil = pcall(require, "scripts/utilities/ui/hud")
if not ok_hud_util then
    HudUtil = nil
end

local Preview = {}

local HUD_DEFS = {
    {key = "BF5", path = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_hud", layer = 100, use_hud_scale = true},
    {key = "BF1", path = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_bf1_hud", layer = 101, use_hud_scale = true},
    {key = "CF", path = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_cf_hud", layer = 102, use_hud_scale = true},
    {key = "Valorant", path = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_valorant_hud", layer = 103, use_hud_scale = true},
    {key = "bf4_feed", path = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_score_feed_hud", layer = 104, use_hud_scale = true},
    {key = "hitmarker", path = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_hitmarker_hud", layer = 105, use_hud_scale = false},
}

local BUILTIN_BGM_PATHS = {
    "mods/Hit_Kill_Sounds/audio/BGM/Lobby_BGM1.mp3",
    "mods/Hit_Kill_Sounds/audio/BGM/Lobby_BGM2.mp3",
    "mods/Hit_Kill_Sounds/audio/BGM/Lobby_BGM3.mp3",
    "mods/Hit_Kill_Sounds/audio/BGM/Lobby_BGM4.mp3",
    "mods/Hit_Kill_Sounds/audio/BGM/Lobby_BGM5.mp3",
    "mods/Hit_Kill_Sounds/audio/BGM/Lobby_BGM6.mp3",
}

local state = {
    active = false,
    preview_style = "BF5",
    preview_tab = "general",
    hud_elements = {},
    bgm_play_id = nil,
    bgm_live_vol = false,
    bgm_current_track = nil,
    bgm_poll_acc = 0,
    bgm_vol_restart_due = nil,
    bgm_index = 1,
    hud_render_settings = {},
}

local SETTINGS_VIEW_NAME = "hks_settings_view"

local function is_settings_view_open()
    local ui = Managers and Managers.ui
    if not ui or type(ui.view_active) ~= "function" then
        return true
    end
    local ok, active = pcall(ui.view_active, ui, SETTINGS_VIEW_NAME)
    return (not ok) or active == true
end

HKS.is_settings_preview_active = function()
    if state.active ~= true then
        return false
    end
    if not is_settings_view_open() then
        Preview.stop(nil)
        return false
    end
    return true
end

HKS.get_settings_preview_style = function()
    return state.preview_style
end

HKS.get_settings_preview_tab = function()
    return state.preview_tab
end

HKS.should_hud_run = function(hud_instance)
    if state.active then
        return hud_instance and hud_instance._hks_preview_host == true
    end
    return not (hud_instance and hud_instance._hks_preview_host == true)
end

local function get_simple_audio()
    return get_mod("SimpleAudio")
end

local function get_simple_assets()
    return get_mod("SimpleAssets")
end

local preview_parent = {
    _hks_preview_host = true,
    player_extensions = function()
        local hud = Managers and Managers.ui and Managers.ui.get_hud and Managers.ui:get_hud()
        return hud and hud.player_extensions and hud:player_extensions() or nil
    end,
    player_camera = function()
        local hud = Managers and Managers.ui and Managers.ui.get_hud and Managers.ui:get_hud()
        return hud and hud.player_camera and hud:player_camera() or nil
    end,
}

local function get_element_scale(use_hud_scale, fallback_scale)
    if use_hud_scale and HudUtil and HudUtil.hud_scale then
        local ok, s = pcall(HudUtil.hud_scale)
        if ok and tonumber(s) and tonumber(s) > 0 then
            return tonumber(s)
        end
    end
    local screen_scale = RESOLUTION_LOOKUP and tonumber(RESOLUTION_LOOKUP.scale)
    if screen_scale and screen_scale > 0 then
        return screen_scale
    end
    return tonumber(fallback_scale) or 1
end

local function begin_preview_managers()
    if HKS.HitKillIconManager and HKS.HitKillIconManager.begin_preview then
        HKS.HitKillIconManager.begin_preview()
    end
    if HKS.HitKillBF5Text and HKS.HitKillBF5Text.begin_preview then
        HKS.HitKillBF5Text.begin_preview()
    end
    if HKS.HitKillBF1Manager and HKS.HitKillBF1Manager.begin_preview then
        HKS.HitKillBF1Manager.begin_preview()
    end
    if HKS.HitKillSoundsScoreFeed and HKS.HitKillSoundsScoreFeed.begin_preview then
        HKS.HitKillSoundsScoreFeed.begin_preview()
    end
    if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.begin_preview then
        HKS.HitKillHitmarkerManager.begin_preview()
    end
    if HKS.HitKillSoundsEvents and HKS.HitKillSoundsEvents.begin_preview_icon_states then
        HKS.HitKillSoundsEvents.begin_preview_icon_states()
    end
end

local function end_preview_managers()
    if HKS.HitKillIconManager and HKS.HitKillIconManager.end_preview then
        HKS.HitKillIconManager.end_preview()
    end
    if HKS.HitKillBF5Text and HKS.HitKillBF5Text.end_preview then
        HKS.HitKillBF5Text.end_preview()
    end
    if HKS.HitKillBF1Manager and HKS.HitKillBF1Manager.end_preview then
        HKS.HitKillBF1Manager.end_preview()
    end
    if HKS.HitKillSoundsScoreFeed and HKS.HitKillSoundsScoreFeed.end_preview then
        HKS.HitKillSoundsScoreFeed.end_preview()
    end
    if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.end_preview then
        HKS.HitKillHitmarkerManager.end_preview()
    end
    if HKS.HitKillSoundsEvents and HKS.HitKillSoundsEvents.end_preview_icon_states then
        HKS.HitKillSoundsEvents.end_preview_icon_states()
    end
end

Preview.start = function(start_scale)
    if state.active then
        Preview.stop(nil)
    end
    local loaded_classes = {}
    for i = 1, #HUD_DEFS do
        local def = HUD_DEFS[i]
        local ok_req, hud_class = pcall(require, def.path)
        if ok_req and hud_class and hud_class.new then
            loaded_classes[i] = hud_class
        end
    end

    begin_preview_managers()
    state.active = true
    state.hud_elements = {}

    local fallback_scale = tonumber(start_scale) or 1
    for i = 1, #HUD_DEFS do
        local def = HUD_DEFS[i]
        local hud_class = loaded_classes[i]
        if hud_class then
            local elem_scale = get_element_scale(def.use_hud_scale, fallback_scale)
            local ok_new, instance = pcall(hud_class.new, hud_class, preview_parent, def.layer, elem_scale)
            if ok_new and instance then
                instance._hks_preview_host = true
                instance._hks_preview_key = def.key
                instance._hks_use_hud_scale = def.use_hud_scale == true
                state.hud_elements[#state.hud_elements + 1] = instance
            end
        end
    end
end

Preview.set_context = function(active_tab, icon_subtab)
    state.preview_tab = active_tab or "general"
    if active_tab == "icons" and icon_subtab then
        state.preview_style = icon_subtab
    elseif active_tab == "bf4_feed" then
        state.preview_style = "bf4_feed"
    elseif active_tab == "hitmarker" then
        state.preview_style = "hitmarker"
    elseif HKS and HKS.get and HKS:get("enabled") ~= false and HKS:get("kill_icon_enabled") ~= false then
        state.preview_style = HKS:get("kill_icon_style") or "BF5"
    else
        state.preview_style = nil
    end
end

Preview.clear_visuals = function()
    if HKS.HitKillIconManager and HKS.HitKillIconManager.clear then
        HKS.HitKillIconManager.clear()
    end
    if HKS.HitKillBF5Text and HKS.HitKillBF5Text.clear then
        HKS.HitKillBF5Text.clear()
    end
    if HKS.HitKillBF1Manager and HKS.HitKillBF1Manager.clear then
        HKS.HitKillBF1Manager.clear()
    end
    if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.clear then
        HKS.HitKillHitmarkerManager.clear()
    end
    if HKS.HitKillSoundsEvents then
        if HKS.HitKillSoundsEvents.clear_cf_icon_state then
            HKS.HitKillSoundsEvents.clear_cf_icon_state()
        end
        if HKS.HitKillSoundsEvents.clear_valorant_icon_state then
            HKS.HitKillSoundsEvents.clear_valorant_icon_state()
        end
    end
    if HKS.HitKillSoundsScoreFeed and HKS.HitKillSoundsScoreFeed.clear then
        HKS.HitKillSoundsScoreFeed.clear()
    end
end

Preview.reset_streaks = function()
    if HKS.reset_preview_killstreak_counters then
        HKS.reset_preview_killstreak_counters("settings_preview_reset")
    end
    Preview.clear_visuals()
end

Preview.get_display_streak = function(active_tab, icon_subtab)
    if HKS:get("killstreak_enabled") == false then
        return 0
    end
    local counters = HKS.HitKillSoundsPreviewKillstreakCounters
    if not counters then
        return 0
    end
    local now = Managers and Managers.time and Managers.time:time("main") or 0
    local function read_counter(name)
        local c = counters[name]
        if not c or not c.get_count then
            return 0
        end
        if c.is_expired and c:is_expired(now) then
            return 0
        end
        return tonumber(c:get_count()) or 0
    end

    if active_tab == "bf4_feed" then
        return read_counter("bf4_feed_counter")
    end
    if active_tab == "icons" and icon_subtab == "CF" then
        return read_counter("cf_icon_counter")
    end
    if active_tab == "icons" and icon_subtab == "Valorant" then
        return read_counter("valorant_icon_counter")
    end
    if active_tab == "kill_sound" then
        local snd_style = HKS:get("killstreak_sound_style") or "off"
        if snd_style == "CF" then
            return read_counter("cf_sound_counter")
        elseif snd_style == "Valorant" then
            return read_counter("valorant_sound_counter")
        end
    end
    local icon_style = HKS:get("kill_icon_style") or "BF5"
    if icon_style == "CF" then
        return read_counter("cf_icon_counter")
    elseif icon_style == "Valorant" then
        return read_counter("valorant_icon_counter")
    end
    return read_counter("bf4_feed_counter")
end

Preview.trigger_event = function(event_type, with_audio, opts)
    local events = HKS.HitKillSoundsEvents
    if not events or not events.preview_trigger then
        return
    end
    local merged_opts = opts or {}
    merged_opts.preview_style = merged_opts.preview_style or state.preview_style
    merged_opts.preview_tab = merged_opts.preview_tab or state.preview_tab
    events.preview_trigger(event_type, with_audio == true, merged_opts)
end

Preview.preview_source_sample = function(pool, game_key, variant, volume_pct)
    local events = HKS.HitKillSoundsEvents
    if events and events.preview_source_sample then
        events.preview_source_sample(pool, game_key, variant, volume_pct)
    end
end

local function is_gameplay_ui_ready()
    local ui = Managers and Managers.ui
    if not ui or type(ui.get_current_sub_state_name) ~= "function" then
        return false
    end
    local ok, sub_state_name = pcall(ui.get_current_sub_state_name, ui)
    return ok and sub_state_name == "GameplayStateRun"
end

local function apply_bgm_preview_volume(play_id)
    local sa = get_simple_audio()
    if not play_id or not sa or type(sa.set_position) ~= "function" or not is_gameplay_ui_ready() then
        return false
    end
    local vol = math.max(0, math.min(100, tonumber(HKS:get("lobby_bgm_volume")) or 100))
    local distance = (100 - vol) / 2
    local ok, updated = pcall(
        sa.set_position,
        play_id,
        Vector3(0, 0, distance),
        0.01,
        0,
        100,
        Vector3.zero(),
        Quaternion.identity()
    )
    return ok and updated == true
end

Preview.update_bgm_preview_volume = function()
    if not state.bgm_play_id then
        return
    end
    if state.bgm_live_vol then
        apply_bgm_preview_volume(state.bgm_play_id)
    elseif state.bgm_current_track then
        -- 主菜单下 SimpleAudio.set_position 不可用，延迟 0.25s 以新音量重播当前曲目。
        state.bgm_vol_restart_due = 0.25
    end
end

Preview.is_bgm_preview_playing = function()
    local sa = get_simple_audio()
    if not sa or not state.bgm_play_id then
        return false
    end
    if sa.is_file_playing then
        local ok, playing = pcall(sa.is_file_playing, state.bgm_play_id)
        if ok and playing then
            return true
        end
        state.bgm_play_id = nil
        state.bgm_live_vol = false
        state.bgm_current_track = nil
        state.bgm_vol_restart_due = nil
        if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.set_preview_suspended then
            HKS.HitKillSoundsBGM.set_preview_suspended(false)
        end
        return false
    end
    return true
end

Preview.stop_bgm_preview = function()
    local sa = get_simple_audio()
    if sa and state.bgm_play_id and sa.stop_file then
        pcall(sa.stop_file, state.bgm_play_id, 0.25)
    end
    state.bgm_play_id = nil
    state.bgm_live_vol = false
    state.bgm_current_track = nil
    state.bgm_vol_restart_due = nil
    state.bgm_poll_acc = 0
    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.set_preview_suspended then
        HKS.HitKillSoundsBGM.set_preview_suspended(false)
    end
end

local function start_bgm_preview_track(track)
    local sa = get_simple_audio()
    if not sa or not sa.play_file or not track then
        return false
    end
    local vol_pct = math.max(0, math.min(100, tonumber(HKS:get("lobby_bgm_volume")) or 100))
    local use_live_vol = type(sa.set_position) == "function"
        and Vector3 ~= nil and Quaternion ~= nil and is_gameplay_ui_ready()

    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.set_preview_suspended then
        HKS.HitKillSoundsBGM.set_preview_suspended(true)
    end

    local ok, pid = pcall(sa.play_file, track, {
        audio_type = "music",
        volume = use_live_vol and 100 or vol_pct,
        loop = true,
    })
    if ok and pid and tonumber(pid) and tonumber(pid) > 0 then
        state.bgm_play_id = pid
        state.bgm_live_vol = false
        state.bgm_current_track = track
        state.bgm_vol_restart_due = nil
        state.bgm_poll_acc = 0
        if use_live_vol then
            if apply_bgm_preview_volume(pid) then
                state.bgm_live_vol = true
            else
                pcall(sa.stop_file, pid, 0)
                local ok2, pid2 = pcall(sa.play_file, track, {
                    audio_type = "music",
                    volume = vol_pct,
                    loop = true,
                })
                if ok2 and pid2 and tonumber(pid2) and tonumber(pid2) > 0 then
                    state.bgm_play_id = pid2
                else
                    state.bgm_play_id = nil
                    state.bgm_current_track = nil
                    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.set_preview_suspended then
                        HKS.HitKillSoundsBGM.set_preview_suspended(false)
                    end
                    return false
                end
            end
        end
        return true
    end
    state.bgm_play_id = nil
    state.bgm_live_vol = false
    state.bgm_current_track = nil
    state.bgm_vol_restart_due = nil
    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.set_preview_suspended then
        HKS.HitKillSoundsBGM.set_preview_suspended(false)
    end
    if HKS and HKS.warning then
        HKS:warning("%s", "[Hit_Kill_Sounds] BGM preview playback failed: " .. tostring(track))
    end
    return false
end

Preview.toggle_bgm_preview = function()
    if Preview.is_bgm_preview_playing() then
        Preview.stop_bgm_preview()
        return false
    end
    local sa = get_simple_audio()
    if not sa or not sa.play_file then
        return false
    end
    local custom = HKS.HitKillSoundsCustomAudio
    local paths = custom and custom.get_bgm_paths and custom.get_bgm_paths()
    if not paths or #paths == 0 then
        paths = BUILTIN_BGM_PATHS
    end
    local idx = ((state.bgm_index - 1) % #paths) + 1
    state.bgm_index = (idx % #paths) + 1
    return start_bgm_preview_track(paths[idx])
end

Preview.rescan_user_audio = function()
    local custom = HKS.HitKillSoundsCustomAudio
    if custom and custom.rescan then
        custom.rescan()
    end
end

Preview.rescan_user_fonts = function()
    local fb = HKS.HitKillSoundsFontBackend
    if fb and fb.rescan_user_fonts then
        return fb.rescan_user_fonts()
    end
    return nil
end

Preview.get_diagnostics = function()
    local sa = get_simple_audio()
    local assets = get_simple_assets()
    local custom = HKS.HitKillSoundsCustomAudio
    local summary = custom and custom.get_summary and custom.get_summary() or {
        hit_normal = 0,
        hit_headshot = 0,
        kill_normal = 0,
        kill_headshot = 0,
        bgm = 0,
    }
    local fb = HKS.HitKillSoundsFontBackend
    local fonts_diag = fb and fb.get_diagnostics and fb.get_diagnostics() or nil
    return {
        simple_audio = sa ~= nil,
        simple_assets = assets ~= nil,
        summary = summary,
        fonts = fonts_diag,
    }
end

Preview.on_resolution_modified = function()
    for i = 1, #state.hud_elements do
        local elem = state.hud_elements[i]
        if elem then
            elem._update_scenegraph = true
            if elem.on_resolution_modified then
                elem:on_resolution_modified()
            end
        end
    end
end

local function prepare_hud_render_settings(base_render_settings, use_hud_scale)
    local rs = state.hud_render_settings
    local fallback = base_render_settings and base_render_settings.scale or 1
    local scale = get_element_scale(use_hud_scale, fallback)
    rs.scale = scale
    rs.inverse_scale = 1 / math.max(scale, 0.001)
    rs.using_hud_scale = use_hud_scale and true or nil
    rs.alpha_multiplier = 1
    return rs
end

Preview.update = function(dt, t, ui_renderer, render_settings, null_input_service, base_layer)
    if not state.active or not ui_renderer then
        return
    end
    local bgm_state_changed = false
    local step_dt = math.max(tonumber(dt) or 0, 0)
    if state.bgm_play_id then
        state.bgm_poll_acc = state.bgm_poll_acc + step_dt
        if state.bgm_poll_acc >= 0.5 then
            state.bgm_poll_acc = 0
            if not Preview.is_bgm_preview_playing() then
                bgm_state_changed = true
            end
        end
        if state.bgm_play_id and state.bgm_vol_restart_due ~= nil then
            state.bgm_vol_restart_due = state.bgm_vol_restart_due - step_dt
            if state.bgm_vol_restart_due <= 0 then
                state.bgm_vol_restart_due = nil
                local track = state.bgm_current_track
                local sa = get_simple_audio()
                if sa and state.bgm_play_id and sa.stop_file then
                    pcall(sa.stop_file, state.bgm_play_id, 0.08)
                end
                state.bgm_play_id = nil
                if not (track and start_bgm_preview_track(track)) then
                    bgm_state_changed = true
                end
            end
        end
    end
    local layer_root = (tonumber(base_layer) or 0) + 50
    for i = 1, #state.hud_elements do
        local elem = state.hud_elements[i]
        if elem then
            local rs = prepare_hud_render_settings(render_settings, elem._hks_use_hud_scale)
            elem._draw_layer = layer_root + i
            if elem.begin_update then
                elem:begin_update(dt, t, ui_renderer, rs, null_input_service)
            end
            if elem.update then
                elem:update(dt, t, ui_renderer, rs, null_input_service)
            end
            if elem.end_update then
                elem:end_update(dt, t, ui_renderer, rs, null_input_service)
            end
        end
    end
    return bgm_state_changed
end

Preview.draw = function(dt, t, ui_renderer, render_settings, null_input_service, base_layer)
    if not state.active or not ui_renderer then
        return
    end
    local layer_root = (tonumber(base_layer) or 0) + 50
    for i = 1, #state.hud_elements do
        local elem = state.hud_elements[i]
        if elem then
            local rs = prepare_hud_render_settings(render_settings, elem._hks_use_hud_scale)
            elem._draw_layer = layer_root + i
            if elem.draw then
                elem:draw(dt, t, ui_renderer, rs, null_input_service)
            end
        end
    end
end

Preview.stop = function(ui_renderer)
    pcall(Preview.stop_bgm_preview)
    local elements = state.hud_elements
    state.hud_elements = {}
    for i = 1, #elements do
        local elem = elements[i]
        if elem and elem.destroy then
            pcall(elem.destroy, elem, ui_renderer)
        end
    end
    local was_active = state.active
    state.active = false
    if was_active then
        pcall(Preview.clear_visuals)
        pcall(end_preview_managers)
        if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.invalidate_settings then
            pcall(HKS.HitKillHitmarkerManager.invalidate_settings)
        end
    end
end

HKS.HitKillSoundsSettingsPreview = Preview
return Preview
