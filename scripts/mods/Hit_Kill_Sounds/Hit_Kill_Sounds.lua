-- luacheck: globals get_mod table Managers require pairs ipairs pcall
local HKS = get_mod("Hit_Kill_Sounds")
local UISoundEvents = require("scripts/settings/ui/ui_sound_events")

local SETTINGS_VIEW_NAME = "hks_settings_view"
local SETTINGS_VIEW_PATH = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_view"

local function close_settings_view_if_open()
    if Managers and Managers.ui and Managers.ui.view_active and Managers.ui:view_active(SETTINGS_VIEW_NAME) then
        Managers.ui:close_view(SETTINGS_VIEW_NAME)
    end
    if HKS.HitKillSoundsSettingsPreview and HKS.HitKillSoundsSettingsPreview.stop then
        HKS.HitKillSoundsSettingsPreview.stop(nil)
    end
end

local function toggle_settings_view()
    if not Managers or not Managers.ui then
        return
    end
    if Managers.ui:view_active(SETTINGS_VIEW_NAME) then
        Managers.ui:close_view(SETTINGS_VIEW_NAME)
        return
    end
    if Managers.ui:open_view(SETTINGS_VIEW_NAME) then
        if Managers.ui.close_all_views then
            Managers.ui:close_all_views(false, {SETTINGS_VIEW_NAME})
        elseif Managers.ui:view_active("dmf_options_view") then
            Managers.ui:close_view("dmf_options_view")
        end
    end
end

local function stop_hit_kill_audio()
    if HKS.HitKillSoundsAudioBackend and HKS.HitKillSoundsAudioBackend.stop_all then
        HKS.HitKillSoundsAudioBackend.stop_all()
    elseif HKS.HitKillSoundsPlayer and HKS.HitKillSoundsPlayer.stop_all then
        HKS.HitKillSoundsPlayer.stop_all()
    end
end

local function clear_score_feed(include_live_backup)
    if HKS.HitKillSoundsScoreFeed then
        if HKS.HitKillSoundsScoreFeed.clear then
            HKS.HitKillSoundsScoreFeed.clear()
        end
        if include_live_backup and HKS.HitKillSoundsScoreFeed.clear_live then
            HKS.HitKillSoundsScoreFeed.clear_live()
        end
    end
end

local function reset_killstreak_counter(counter_id, reason)
    local counters = HKS.HitKillSoundsKillstreakCounters
    local counter = counters and counters[counter_id]

    if counter and counter.reset then
        counter:reset(reason)
    end
end

local function reset_all_killstreak_counters(reason)
    local counters = HKS.HitKillSoundsKillstreakCounters

    if not counters then
        return
    end

    for _, counter in pairs(counters) do
        if counter and counter.reset then
            counter:reset(reason)
        end
    end
end

HKS.reset_killstreak_counter = reset_killstreak_counter
HKS.reset_all_killstreak_counters = reset_all_killstreak_counters

local function clear_kill_state()
    if HKS.HitKillIconManager then
        if HKS.HitKillIconManager.clear then HKS.HitKillIconManager.clear() end
        if HKS.HitKillIconManager.clear_live then HKS.HitKillIconManager.clear_live() end
    end

    if HKS.HitKillBF5Text then
        if HKS.HitKillBF5Text.clear then HKS.HitKillBF5Text.clear() end
        if HKS.HitKillBF5Text.clear_live then HKS.HitKillBF5Text.clear_live() end
    end

    if HKS.HitKillBF1Manager then
        if HKS.HitKillBF1Manager.clear then HKS.HitKillBF1Manager.clear() end
        if HKS.HitKillBF1Manager.clear_live then HKS.HitKillBF1Manager.clear_live() end
    end

    if HKS.HitKillHitmarkerManager then
        if HKS.HitKillHitmarkerManager.clear then HKS.HitKillHitmarkerManager.clear() end
        if HKS.HitKillHitmarkerManager.clear_live then HKS.HitKillHitmarkerManager.clear_live() end
    end

    reset_all_killstreak_counters("clear_kill_state")
    if HKS.reset_preview_killstreak_counters then
        HKS.reset_preview_killstreak_counters("clear_kill_state")
    end

    if HKS.HitKillSoundsEvents then
        if HKS.HitKillSoundsEvents.clear_cf_icon_state then
            HKS.HitKillSoundsEvents.clear_cf_icon_state()
        end
        if HKS.HitKillSoundsEvents.clear_valorant_icon_state then
            HKS.HitKillSoundsEvents.clear_valorant_icon_state()
        end
        if HKS.HitKillSoundsEvents.clear_live_icon_states then
            HKS.HitKillSoundsEvents.clear_live_icon_states()
        end
        if HKS.HitKillSoundsEvents.clear_attribution_state then
            HKS.HitKillSoundsEvents.clear_attribution_state()
        end
    end

    clear_score_feed(true)
end

-- 使用 io_dofile 加载其他模块
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_player")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_audio_backend")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_assets_backend")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_font_backend")

HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_killstreak")

local KillstreakCounter = HKS.HitKillSoundsKillstreakCounter
local killstreak_counters = {}

if KillstreakCounter and KillstreakCounter.new then
    killstreak_counters.bf4_feed_counter = KillstreakCounter.new("bf4_feed_counter")
    killstreak_counters.cf_sound_counter = KillstreakCounter.new("cf_sound_counter")
    killstreak_counters.cf_icon_counter = KillstreakCounter.new("cf_icon_counter")
    killstreak_counters.valorant_sound_counter = KillstreakCounter.new("valorant_sound_counter")
    killstreak_counters.valorant_icon_counter = KillstreakCounter.new("valorant_icon_counter")
end

HKS.HitKillSoundsKillstreakCounters = killstreak_counters
HKS.HitKillSoundsKillstreakStates = killstreak_counters

HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_score_feed")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_bf5_text")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_custom_audio")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_events")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_bgm")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_schema")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_preview")
HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_view_definitions")

HKS:add_global_localize_strings({
    hks_ui_view_title = {
        en = "Hit / Kill Sounds Settings",
        ["zh-cn"] = "Hit / Kill Sounds 设置工坊",
    },
})

HKS:add_require_path(SETTINGS_VIEW_PATH)
HKS:register_view({
    view_name = SETTINGS_VIEW_NAME,
    view_settings = {
        name = SETTINGS_VIEW_NAME,
        init_view_function = function()
            return true
        end,
        class = "HitKillSoundsSettingsView",
        disable_game_world = false,
        display_name = "hks_ui_view_title",
        game_world_blur = 0,
        load_always = true,
        load_in_hub = true,
        package = nil,
        path = SETTINGS_VIEW_PATH,
        state_bound = true,
        enter_sound_events = {
            UISoundEvents.default_menu_enter,
        },
        exit_sound_events = {
            UISoundEvents.default_menu_exit,
        },
    },
    view_transitions = {},
    view_options = {
        close_all = true,
        close_previous = false,
        close_transition_time = nil,
        transition_time = nil,
    },
})

HKS.open_settings_ui = function()
    toggle_settings_view()
end

HKS:command("hks", HKS:localize("cmd_hks_desc"), function()
    toggle_settings_view()
end)

local HUD_VISIBILITY_GROUPS = {
    "alive",
    "player_in_danger_zone",
    "communication_wheel",
    "emote_wheel",
    "tactical_overlay",
}

local HITMARKER_VISIBILITY_GROUPS = {
    "alive",
    "player_in_danger_zone",
}

-- HUD元素配置
local hud_elements = {
    {
        filename = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_hud",
        class_name = "HudHitKillICON",
        visibility_groups = HUD_VISIBILITY_GROUPS,
    },
    {
        filename = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_bf1_hud",
        class_name = "HudHitKillBF1",
        visibility_groups = HUD_VISIBILITY_GROUPS,
    },
    -- §13.D.2 CF HUD（2026-07-01）
    {
        filename = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_cf_hud",
        class_name = "HudHitKillCF",
        visibility_groups = HUD_VISIBILITY_GROUPS,
    },
    {
        filename = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_valorant_hud",
        class_name = "HudHitKillValorant",
        visibility_groups = HUD_VISIBILITY_GROUPS,
    },
    -- §21 BF4 风格文字击杀信息与独立计分 HUD
    {
        filename = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_score_feed_hud",
        class_name = "HudHitKillScoreFeed",
        visibility_groups = HUD_VISIBILITY_GROUPS,
    },
    -- 自定义击中反馈（Hitmarker）HUD，与原生 HudElementCrosshair 保持一致的 use_hud_scale = false 与可见组
    {
        filename = "Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_hitmarker_hud",
        class_name = "HudHitKillHitmarker",
        use_hud_scale = false,
        visibility_groups = HITMARKER_VISIBILITY_GROUPS,
    },
}

local HUD_DRAW_LAYER_MODES = {
    default = {base = 0, hitmarker = 355},
    above_hud = {base = 380, hitmarker = 386},
    above_overlays = {base = 520, hitmarker = 526},
    topmost = {base = 960, hitmarker = 966},
}

local HUD_ELEMENT_LAYER_OFFSETS = {
    HudHitKillICON = 0,
    HudHitKillBF1 = 1,
    HudHitKillCF = 2,
    HudHitKillValorant = 3,
    HudHitKillScoreFeed = 4,
}

HKS.resolve_hud_draw_layer = function(class_name, base_layer)
    local mode_key = HKS and HKS.get and HKS:get("hud_draw_layer") or "default"
    local spec = HUD_DRAW_LAYER_MODES[mode_key] or HUD_DRAW_LAYER_MODES.default
    local fallback = tonumber(base_layer) or 0
    if class_name == "HudHitKillHitmarker" then
        return math.max(fallback, spec.hitmarker)
    end
    if spec.base <= 0 then
        return fallback
    end
    return math.max(fallback, spec.base + (HUD_ELEMENT_LAYER_OFFSETS[class_name] or 0))
end

HKS.apply_live_hud_draw_layers = function()
    local ui = Managers and Managers.ui
    if not ui or type(ui.get_hud) ~= "function" then
        return
    end
    local ok, hud = pcall(ui.get_hud, ui)
    if not ok or not hud or type(hud.element) ~= "function" then
        return
    end
    for _, hud_element in ipairs(hud_elements) do
        local elem = hud:element(hud_element.class_name)
        if elem then
            elem._draw_layer = HKS.resolve_hud_draw_layer(hud_element.class_name, elem._hks_base_draw_layer or 0)
        end
    end
end

-- 注册HUD路径
for _, hud_element in ipairs(hud_elements) do
    HKS:add_require_path(hud_element.filename)
end

local function filter_supported_visibility_groups(target_groups, available_groups)
    if type(available_groups) ~= "table" then
        return target_groups
    end

    local lookup = {}
    local has_entries = false
    for _, settings in ipairs(available_groups) do
        if type(settings) == "table" and type(settings.name) == "string" then
            lookup[settings.name] = true
            has_entries = true
        end
    end

    if not has_entries then
        return target_groups
    end

    local filtered = {}
    for _, group_name in ipairs(target_groups) do
        if lookup[group_name] then
            table.insert(filtered, group_name)
        end
    end

    return filtered
end

-- Hook UIHud来添加HUD元素（浅拷贝 elements，不原地污染引擎缓存，且跳过观战 HUD）。
-- 即使当前 Mod 处于禁用态，也始终注册 6 个 HUD 元素并由各自启用守卫空转，
-- 配合 on_enabled 的幂等补装路径，确保局内重新启用 Mod 后立即生效。
HKS:hook("UIHud", "init", function(func, self, elements, visibility_groups, params)
    if (params and params.renderer_name == "spectator_hud_ui_renderer") or
        type(elements) ~= "table" then
        return func(self, elements, visibility_groups, params)
    end

    local merged_elements = {}
    for i = 1, #elements do
        merged_elements[i] = elements[i]
    end

    for _, hud_element in ipairs(hud_elements) do
        if not table.find_by_key(merged_elements, "class_name", hud_element.class_name) then
            local target_groups = hud_element.visibility_groups or HUD_VISIBILITY_GROUPS
            table.insert(merged_elements, {
                class_name = hud_element.class_name,
                filename = hud_element.filename,
                use_hud_scale = hud_element.use_hud_scale ~= false,
                visibility_groups = filter_supported_visibility_groups(target_groups, visibility_groups),
            })
        end
    end

    return func(self, merged_elements, visibility_groups, params)
end)

local function ensure_live_hud_elements_installed()
    local ui = Managers and Managers.ui
    if not ui or type(ui.get_hud) ~= "function" then
        return
    end
    local ok, hud = pcall(ui.get_hud, ui)
    if not ok or not hud or type(hud._elements) ~= "table" then
        return
    end
    if hud._params and hud._params.renderer_name == "spectator_hud_ui_renderer" then
        return
    end
    if type(hud._verify_elements) ~= "function" or type(hud._setup_element) ~= "function" then
        return
    end

    local to_install = {}
    for _, hud_element in ipairs(hud_elements) do
        if not hud._elements[hud_element.class_name] then
            local target_groups = hud_element.visibility_groups or HUD_VISIBILITY_GROUPS
            to_install[#to_install + 1] = {
                class_name = hud_element.class_name,
                filename = hud_element.filename,
                use_hud_scale = hud_element.use_hud_scale ~= false,
                visibility_groups = filter_supported_visibility_groups(target_groups, hud._visibility_groups),
            }
        end
    end

    if #to_install == 0 then
        return
    end

    local ok_verify = pcall(hud._verify_elements, hud, to_install)
    if not ok_verify then
        return
    end

    for _, def in ipairs(to_install) do
        if not hud._elements[def.class_name] then
            local ok_setup = pcall(hud._setup_element, hud, def)
            if ok_setup and type(hud._element_definitions) == "table" then
                if not table.find_by_key(hud._element_definitions, "class_name", def.class_name) then
                    table.insert(hud._element_definitions, def)
                end
            end
        end
    end
end

local GAMEPLAY_STATES = {
    StateGameplay = true,
    GameplayStateRun = true,
    StateRun = true,
}

local CLEAR_ON_ENTER_STATES = {
    StateLoading = true,
    StateVictoryDefeat = true,
    StateGameScore = true,
    StateMainMenu = true,
    StateExitToMainMenu = true,
    StateMissionServerExit = true,
}

HKS.on_game_state_changed = function(status, state)
    if status == "enter" and GAMEPLAY_STATES[state] then
        stop_hit_kill_audio()
        clear_kill_state()
        HKS:start_player()
    elseif status == "exit" and GAMEPLAY_STATES[state] then
        close_settings_view_if_open()
        if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.stop then
            HKS.HitKillSoundsBGM.stop(true)
        end
        HKS:stop_player()
        clear_kill_state()
    elseif status == "enter" and CLEAR_ON_ENTER_STATES[state] then
        close_settings_view_if_open()
        stop_hit_kill_audio()
        clear_kill_state()
    end
end

HKS.update = function(dt)
    if HKS.is_enabled and not HKS:is_enabled() then
        -- 禁用态仍允许 BGM 模块完成挂起的官方音乐恢复，跳过音频队列与文字馈送更新。
        if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.update then
            HKS.HitKillSoundsBGM.update(dt)
        end
        return
    end

    if HKS.HitKillSoundsAudioBackend and HKS.HitKillSoundsAudioBackend.update then
        HKS.HitKillSoundsAudioBackend.update(dt)
    end

    if HKS.HitKillSoundsScoreFeed and HKS.HitKillSoundsScoreFeed.update then
        HKS.HitKillSoundsScoreFeed.update(dt)
    end

    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.update then
        HKS.HitKillSoundsBGM.update(dt)
    end

    if HKS.HitKillSoundsFontBackend and HKS.HitKillSoundsFontBackend.update then
        HKS.HitKillSoundsFontBackend.update(dt)
    end
end

HKS.start_player = function()
    -- legacy 播放器保持惰性：只有 AudioBackend 真正发送 fallback 播放请求，
    -- 或 legacy 图标加载明确需要 HTTP 服务时，player.lua 才启动外部进程。
end

HKS.stop_player = function()
    stop_hit_kill_audio()
end

local function initialize_mod_runtime()
    if HKS.HitKillSoundsInitialized then
        return
    end

    HKS.HitKillSoundsInitialized = true

    if HKS.get and HKS.set and HKS:get("killstreak_sound_style_migrated") ~= true then
        local style = HKS:get("killstreak_sound_style")
        if (style == nil or style == "off") and HKS:get("cf_kill_sound_enabled") == true then
            HKS:set("killstreak_sound_style", "CF", false)
        end
        HKS:set("killstreak_sound_style_migrated", true, false)
    end

    if HKS.HitKillSoundsCustomAudio then
        HKS.HitKillSoundsCustomAudio.init()
    end

    if HKS.HitKillSoundsAudioBackend then
        HKS.HitKillSoundsAudioBackend.init()
    end
    if HKS.HitKillSoundsAssetsBackend then
        HKS.HitKillSoundsAssetsBackend.init()
    end
    if HKS.HitKillSoundsFontBackend and HKS.HitKillSoundsFontBackend.init then
        HKS.HitKillSoundsFontBackend.init()
    end
    if HKS.HitKillSoundsEvents then
        HKS.HitKillSoundsEvents:init_damage_hooks()
    end
    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.init then
        HKS.HitKillSoundsBGM.init()
    end
    -- 不在这里检查播放器，因为此时播放器可能还没完全启动
end

HKS.on_all_mods_loaded = function()
    if HKS.is_enabled and not HKS:is_enabled() then
        return
    end

    initialize_mod_runtime()
end

local master_reset_settings = {
    enabled = true,
}

local killstreak_reset_settings = {
    killstreak_enabled = true,
    cf_killstreak_reset_time = true,
    cf_killstreak_max = true,
}

local sound_counter_reset_settings = {
    kill_target = true,
    kill_sound_enabled = true,
    kill_melee_sound_enabled = true,
    killstreak_sound_style = true,
    valorant_ui_fx_enabled = true,
    kill_dot = true,
    companion_kill_sound_enabled = true,
}

local icon_counter_reset_settings = {
    kill_icon_target = true,
    kill_icon_enabled = true,
    kill_icon_style = true,
    kill_dot_icon = true,
    companion_kill_icon_enabled = true,
    bf5_icon_color_mode = true,
    kill_icon_elite_color_r = true,
    kill_icon_elite_color_g = true,
    kill_icon_elite_color_b = true,
    kill_icon_special_color_r = true,
    kill_icon_special_color_g = true,
    kill_icon_special_color_b = true,
    bf5_boss_icon_enabled = true,
    bf5_icon_flow_direction = true,
    kill_icon_boss_color_r = true,
    kill_icon_boss_color_g = true,
    kill_icon_boss_color_b = true,
    bf1_display_mode = true,
    bf1_value_mode = true,
    bf1_victim_color_mode = true,
    bf1_icon_color_mode = true,
    bf1_boss_icon_enabled = true,
    kill_icon_transparency_bf1 = true,
    bf1_bg_opacity = true,
    bf1_normal_color_r = true,
    bf1_normal_color_g = true,
    bf1_normal_color_b = true,
    bf1_headshot_color_r = true,
    bf1_headshot_color_g = true,
    bf1_headshot_color_b = true,
    bf1_elite_color_r = true,
    bf1_elite_color_g = true,
    bf1_elite_color_b = true,
    bf1_special_color_r = true,
    bf1_special_color_g = true,
    bf1_special_color_b = true,
    bf1_boss_color_r = true,
    bf1_boss_color_g = true,
    bf1_boss_color_b = true,
    kill_icon_vertical_position_bf1 = true,
    kill_icon_horizontal_position_bf1 = true,
    kill_icon_size_bf1 = true,
    kill_icon_duration_bf1 = true,
    valorant_emblem_style = true,
    valorant_particle_fx_enabled = true,
    kill_icon_transparency_valorant = true,
    kill_icon_size_valorant = true,
    kill_icon_vertical_position_valorant = true,
    kill_icon_horizontal_position_valorant = true,
}

local bf4_counter_reset_settings = {
    bf4_feed_enabled = true,
    bf4_feed_target = true,
    kill_dot_icon = true,
    companion_kill_icon_enabled = true,
}

local score_feed_reset_settings = {
    bf4_feed_enabled = true,
    bf4_feed_direction = true,
    bf4_feed_kill_line_mode = true,
    bf4_feed_show_weapon = true,
    bf4_feed_show_victim = true,
    bf4_feed_target = true,
    bf4_feed_duration = true,
    bf4_feed_horizontal_position = true,
    bf4_feed_vertical_position = true,
    bf4_feed_text_scale = true,
}

local hitmarker_reset_settings = {
    hitmarker_enabled = true,
    hitmarker_style = true,
    hitmarker_animation_mode = true,
    hitmarker_size = true,
    hitmarker_opacity = true,
    hitmarker_duration = true,
    hitmarker_follow_crosshair = true,
    hitmarker_color_normal_r = true,
    hitmarker_color_normal_g = true,
    hitmarker_color_normal_b = true,
    hitmarker_color_weakspot_r = true,
    hitmarker_color_weakspot_g = true,
    hitmarker_color_weakspot_b = true,
    hitmarker_color_crit_r = true,
    hitmarker_color_crit_g = true,
    hitmarker_color_crit_b = true,
    hitmarker_color_armor_reduced_r = true,
    hitmarker_color_armor_reduced_g = true,
    hitmarker_color_armor_reduced_b = true,
    hitmarker_color_armor_blocked_r = true,
    hitmarker_color_armor_blocked_g = true,
    hitmarker_color_armor_blocked_b = true,
    hitmarker_color_kill_normal_r = true,
    hitmarker_color_kill_normal_g = true,
    hitmarker_color_kill_normal_b = true,
    hitmarker_color_kill_elite_r = true,
    hitmarker_color_kill_elite_g = true,
    hitmarker_color_kill_elite_b = true,
    hitmarker_color_kill_special_r = true,
    hitmarker_color_kill_special_g = true,
    hitmarker_color_kill_special_b = true,
    hitmarker_color_kill_boss_r = true,
    hitmarker_color_kill_boss_g = true,
    hitmarker_color_kill_boss_b = true,
}

local font_reset_settings = {
    font_bf4_style = true,
    font_bf5_style = true,
    font_bf1_style = true,
    font_cjk_fallback = true,
}

HKS.on_setting_changed = function(setting_id)
    if setting_id == "hud_draw_layer" then
        if HKS.apply_live_hud_draw_layers then
            HKS.apply_live_hud_draw_layers()
        end
        return
    end
    if font_reset_settings[setting_id] and HKS.HitKillSoundsFontBackend
        and HKS.HitKillSoundsFontBackend.on_setting_changed then
        HKS.HitKillSoundsFontBackend.on_setting_changed(setting_id)
    end
    if HKS.HitKillIconManager and HKS.HitKillIconManager.invalidate_settings then
        HKS.HitKillIconManager.invalidate_settings()
    end

    if (setting_id == "enabled" or hitmarker_reset_settings[setting_id]) and HKS.HitKillHitmarkerManager then
        if HKS.HitKillHitmarkerManager.invalidate_settings then
            HKS.HitKillHitmarkerManager.invalidate_settings()
        end
        if (setting_id == "enabled" or setting_id == "hitmarker_enabled") and
            (HKS:get("enabled") == false or HKS:get("hitmarker_enabled") ~= true) then
            if HKS.HitKillHitmarkerManager.clear then
                HKS.HitKillHitmarkerManager.clear()
            end
            if HKS.HitKillHitmarkerManager.clear_live then
                HKS.HitKillHitmarkerManager.clear_live()
            end
        end
    end

    if setting_id == "bf5_text_feedback_enabled" then
        if HKS:get("bf5_text_feedback_enabled") == false and HKS.HitKillBF5Text then
            if HKS.HitKillBF5Text.clear then HKS.HitKillBF5Text.clear() end
            if HKS.HitKillBF5Text.clear_live then HKS.HitKillBF5Text.clear_live() end
        end
    elseif setting_id == "bf5_hit_score_enabled" then
        if HKS:get("bf5_hit_score_enabled") == false and HKS.HitKillBF5Text and HKS.HitKillBF5Text.clear_hit_hold then
            HKS.HitKillBF5Text.clear_hit_hold()
        end
    end

    -- Any setting switch cancels stale one-shot requests and active voices. BGM owns
    -- a separate SimpleAudio play_id and is refreshed by its own setting handler below.
    -- BF4 text-feed and custom hitmarker changes only refresh their own HUD state.
    -- Output-specific target and eligibility changes reset only the affected counter instance.
    if not score_feed_reset_settings[setting_id]
        and not hitmarker_reset_settings[setting_id]
        and not font_reset_settings[setting_id] then
        stop_hit_kill_audio()
    end

    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.on_setting_changed and
        (setting_id == "enabled" or setting_id == "lobby_bgm_enabled" or setting_id == "lobby_bgm_volume") then
        HKS.HitKillSoundsBGM.on_setting_changed(setting_id)
    end

    local in_settings_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    if master_reset_settings[setting_id] then
        clear_kill_state()
    elseif killstreak_reset_settings[setting_id] then
        -- BF4 text feed runs independently of killstreak_enabled; toggling killstreak
        -- resets counters and streak-bound CF/Valorant icon states without wiping BF4.
        reset_all_killstreak_counters(setting_id)
        if HKS.reset_preview_killstreak_counters then
            HKS.reset_preview_killstreak_counters(setting_id)
        end
        if HKS.HitKillSoundsEvents then
            if HKS.HitKillSoundsEvents.clear_cf_icon_state then
                HKS.HitKillSoundsEvents.clear_cf_icon_state()
            end
            if HKS.HitKillSoundsEvents.clear_valorant_icon_state then
                HKS.HitKillSoundsEvents.clear_valorant_icon_state()
            end
            if HKS.HitKillSoundsEvents.clear_live_icon_states then
                HKS.HitKillSoundsEvents.clear_live_icon_states()
            end
        end
    elseif sound_counter_reset_settings[setting_id] then
        reset_killstreak_counter("cf_sound_counter", setting_id)
        reset_killstreak_counter("valorant_sound_counter", setting_id)
    elseif icon_counter_reset_settings[setting_id] then
        -- While the settings UI live preview is open, keep active icons/banners on screen
        -- during live color/size/position/opacity tweaks; only clear on style/enable switches.
        local hard_icon_change = (not in_settings_preview)
            or setting_id == "kill_icon_enabled"
            or setting_id == "kill_icon_style"
            or setting_id == "kill_icon_target"
        if hard_icon_change then
            reset_killstreak_counter("cf_icon_counter", setting_id)
            reset_killstreak_counter("valorant_icon_counter", setting_id)
            if HKS.HitKillIconManager then
                if HKS.HitKillIconManager.clear then HKS.HitKillIconManager.clear() end
                if HKS.HitKillIconManager.clear_live then HKS.HitKillIconManager.clear_live() end
            end
            if HKS.HitKillBF1Manager then
                if HKS.HitKillBF1Manager.clear then HKS.HitKillBF1Manager.clear() end
                if HKS.HitKillBF1Manager.clear_live then HKS.HitKillBF1Manager.clear_live() end
            end
            if HKS.HitKillSoundsEvents then
                if HKS.HitKillSoundsEvents.clear_cf_icon_state then
                    HKS.HitKillSoundsEvents.clear_cf_icon_state()
                end
                if HKS.HitKillSoundsEvents.clear_valorant_icon_state then
                    HKS.HitKillSoundsEvents.clear_valorant_icon_state()
                end
                if HKS.HitKillSoundsEvents.clear_live_icon_states then
                    HKS.HitKillSoundsEvents.clear_live_icon_states()
                end
            end
        end
    end

    if bf4_counter_reset_settings[setting_id] then
        reset_killstreak_counter("bf4_feed_counter", setting_id)
        clear_score_feed(true)
    elseif score_feed_reset_settings[setting_id] and not in_settings_preview then
        clear_score_feed(true)
    end

    if setting_id == "enabled" or
        setting_id == "game_hit_sound_enabled" or
        setting_id == "game_kill_sound_enabled" then
        if HKS.HitKillSoundsEvents and HKS.HitKillSoundsEvents.rebuild_silenced_patterns then
            HKS.HitKillSoundsEvents.rebuild_silenced_patterns()
        end
    end
end

HKS.on_enabled = function()
    initialize_mod_runtime()
    ensure_live_hud_elements_installed()
    if HKS.HitKillSoundsEvents and HKS.HitKillSoundsEvents.rebuild_silenced_patterns then
        HKS.HitKillSoundsEvents.rebuild_silenced_patterns()
    end
    if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.invalidate_settings then
        HKS.HitKillHitmarkerManager.invalidate_settings()
    end
    if HKS.HitKillSoundsFontBackend and HKS.HitKillSoundsFontBackend.preload_active then
        HKS.HitKillSoundsFontBackend.preload_active()
    end
    if HKS.apply_live_hud_draw_layers then
        HKS.apply_live_hud_draw_layers()
    end
    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.on_setting_changed then
        HKS.HitKillSoundsBGM.on_setting_changed("enabled")
    end
end

HKS.on_disabled = function()
    close_settings_view_if_open()
    stop_hit_kill_audio()
    clear_kill_state()
    if HKS.HitKillSoundsEvents and HKS.HitKillSoundsEvents.rebuild_silenced_patterns then
        HKS.HitKillSoundsEvents.rebuild_silenced_patterns()
    end
    if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.invalidate_settings then
        HKS.HitKillHitmarkerManager.invalidate_settings()
    end
    if HKS.HitKillSoundsBGM then
        HKS.HitKillSoundsBGM.stop(true)
    end
end

HKS.on_unload = function()
    close_settings_view_if_open()
    stop_hit_kill_audio()
    reset_all_killstreak_counters("unload")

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
        if HKS.HitKillSoundsEvents.clear_attribution_state then
            HKS.HitKillSoundsEvents.clear_attribution_state()
        end
        if HKS.HitKillSoundsEvents.rebuild_silenced_patterns then
            HKS.HitKillSoundsEvents.rebuild_silenced_patterns()
        end
    end

    if HKS.HitKillSoundsScoreFeed and HKS.HitKillSoundsScoreFeed.clear then
        HKS.HitKillSoundsScoreFeed.clear()
    end

    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.shutdown then
        HKS.HitKillSoundsBGM.shutdown()
    end

    if HKS.HitKillSoundsCustomAudio then
        HKS.HitKillSoundsCustomAudio.clear()
    end
    if HKS.HitKillSoundsFontBackend and HKS.HitKillSoundsFontBackend.clear then
        HKS.HitKillSoundsFontBackend.clear()
    end
    if HKS.HitKillSoundsAssetsBackend and HKS.HitKillSoundsAssetsBackend.unload_all then
        HKS.HitKillSoundsAssetsBackend.unload_all()
    end
    if HKS.HitKillHitmarkerManager and HKS.HitKillHitmarkerManager.clear_textures then
        HKS.HitKillHitmarkerManager.clear_textures()
    end
end
