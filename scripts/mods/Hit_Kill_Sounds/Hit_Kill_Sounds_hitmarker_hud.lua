-- luacheck: globals get_mod Managers class Mods
local HKS = get_mod("Hit_Kill_Sounds")
local Crosshair = require("scripts/ui/utilities/crosshair")
local UIWorkspaceSettings = require("scripts/settings/ui/ui_workspace_settings")
local UIWidget = require("scripts/managers/ui/ui_widget")

local CFG = {
    BASE_SIZE = 78,
    MAX_DT = 0.05,
    SPRING_SUBSTEP = 0.0125,
    -- 机械径向张合弹簧（mechanical 模式，击杀使用更高刚度加快响应）
    SPREAD_K = 640,
    SPREAD_C = 28,
    KILL_SPREAD_K = 960,
    KILL_SPREAD_C = 36,
    MIN_SPREAD = -3.2,
    -- 整体缩放弹簧（classic_scale 模式）
    SCALE_K = 620,
    SCALE_C = 24,
    KILL_SCALE_K = 900,
    KILL_SCALE_C = 30,
    -- 分层高优保护窗
    PRIORITY_LOCK_HIT = 0.08,
    PRIORITY_LOCK_KILL = 0.16,
    PRIORITY_LOCK_BOSS = 0.22,
    TEXTURE_RETRY_COOLDOWN = 2.0,
    TEXTURE_LOAD_TIMEOUT = 8.0,
    LIVE_DRAW_LAYER = 355,
    RAPID_BURST_WINDOW = 0.18,
    SETTLE_HOLD_DURATION = 0.135,
    KILL_SETTLE_HOLD_DURATION = 0.095,
    FLASH_DURATION = 0.055,
    SHAKE_DURATION = 0.052,
    BLOCKED_SHAKE_DURATION = 0.085,
    ECHO_DURATION = 0.130,
    ECHO_BOSS_DURATION = 0.165,
    KILL_DURATION_MULTIPLIER = 1.00,
    FADE_SHRINK_FACTOR = 0.88,
    MIN_DURATION = 0.15,
    MAX_DURATION = 1.00,
    MIN_SIZE_SCALE = 0.50,
    MAX_SIZE_SCALE = 3.00,
    BOSS_SCALE_MULTIPLIER = 1.12,
    BOSS_SPREAD_MULTIPLIER = 1.22,
    DARKTIDE_KILL_SPREAD_FACTOR = 0.65,
    DEFAULT_STYLE = "tactical",
    DEFAULT_ANIM_MODE = "mechanical",
    VALID_STYLES = {
        tactical = true,
        bf2042 = true,
        darktide_enhanced = true,
    },
    VALID_ANIM_MODES = {
        mechanical = true,
        classic_scale = true,
        static = true,
    },
    QUADRANTS = {
        {outline = "outline_tl", fill = "fill_tl", sx = -1, sy = -1, uvs = {{0, 0}, {0.5, 0.5}}},
        {outline = "outline_tr", fill = "fill_tr", sx = 1, sy = -1, uvs = {{0.5, 0}, {1, 0.5}}},
        {outline = "outline_bl", fill = "fill_bl", sx = -1, sy = 1, uvs = {{0, 0.5}, {0.5, 1}}},
        {outline = "outline_br", fill = "fill_br", sx = 1, sy = 1, uvs = {{0.5, 0.5}, {1, 1}}},
    },
    SHAPE_KEYS = {
        normal = {fill = "normal_fill", outline = "normal_outline"},
        weakspot = {fill = "weakspot_fill", outline = "weakspot_outline"},
        kill_normal = {fill = "kill_normal_fill", outline = "kill_normal_outline"},
        kill_headshot = {fill = "kill_headshot_fill", outline = "kill_headshot_outline"},
    },
    SHAPE_ANIM = {
        normal = {
            -- 机械径向弹射参数（px @ 1.0x）
            spread_start = -1.3,
            spread_rest = 0.0,
            spread_cold_vel = 300,
            spread_rapid_vel = 155,
            spread_rapid_cap = 3.8,
            spread_max = 6.8,
            fade_drift = 0.0,
            -- 经典整体缩放参数
            scale_start = 0.80,
            scale_rest = 1.00,
            scale_cold_vel = 16.5,
            scale_rapid_vel = 6.8,
            scale_rapid_cap = 1.15,
            scale_max = 1.30,
            -- 闪白 / 微震 / 残影
            flash = 0.18,
            shake_amp = 0.0,
            echo_end_scale = 1.0,
            echo_alpha = 0.0,
        },
        weakspot = {
            spread_start = -1.6,
            spread_rest = 0.5,
            spread_cold_vel = 380,
            spread_rapid_vel = 190,
            spread_rapid_cap = 5.0,
            spread_max = 9.0,
            fade_drift = 0.0,
            scale_start = 0.74,
            scale_rest = 1.05,
            scale_cold_vel = 20.0,
            scale_rapid_vel = 8.0,
            scale_rapid_cap = 1.22,
            scale_max = 1.44,
            flash = 0.48,
            shake_amp = 0.8,
            echo_end_scale = 1.0,
            echo_alpha = 0.0,
        },
        kill_normal = {
            spread_start = -1.8,
            spread_rest = 1.0,
            spread_cold_vel = 560,
            spread_rapid_vel = 440,
            spread_rapid_cap = 9.5,
            spread_max = 11.2,
            fade_drift = 5.8,
            scale_start = 0.70,
            scale_rest = 1.10,
            scale_cold_vel = 29.0,
            scale_rapid_vel = 21.5,
            scale_rapid_cap = 1.50,
            scale_max = 1.58,
            flash = 0.65,
            shake_amp = 1.5,
            echo_end_scale = 1.65,
            echo_alpha = 0.54,
        },
        kill_headshot = {
            spread_start = -2.0,
            spread_rest = 1.4,
            spread_cold_vel = 660,
            spread_rapid_vel = 520,
            spread_rapid_cap = 11.5,
            spread_max = 13.5,
            fade_drift = 7.5,
            scale_start = 0.66,
            scale_rest = 1.14,
            scale_cold_vel = 33.5,
            scale_rapid_vel = 25.0,
            scale_rapid_cap = 1.62,
            scale_max = 1.72,
            flash = 0.80,
            shake_amp = 2.3,
            echo_end_scale = 1.82,
            echo_alpha = 0.62,
        },
    },
    COLOR_SPECS = {
        hit_normal = {prefix = "hitmarker_color_normal", r = 255, g = 255, b = 255},
        hit_weakspot = {prefix = "hitmarker_color_weakspot", r = 255, g = 255, b = 255},
        hit_crit = {prefix = "hitmarker_color_crit", r = 255, g = 165, b = 0},
        hit_armor_reduced = {prefix = "hitmarker_color_armor_reduced", r = 163, g = 226, b = 255},
        hit_armor_blocked = {prefix = "hitmarker_color_armor_blocked", r = 96, g = 165, b = 255},
        kill_normal = {prefix = "hitmarker_color_kill_normal", r = 255, g = 48, b = 48},
        kill_elite = {prefix = "hitmarker_color_kill_elite", r = 255, g = 210, b = 55},
        kill_special = {prefix = "hitmarker_color_kill_special", r = 220, g = 70, b = 255},
        kill_boss = {prefix = "hitmarker_color_kill_boss", r = 255, g = 20, b = 125},
    },
}

local _style_caches = {
    tactical = {state = "idle", next_retry_time = 0, loading_since = 0, load_gen = 0, textures = {}},
    bf2042 = {state = "idle", next_retry_time = 0, loading_since = 0, load_gen = 0, textures = {}},
    darktide_enhanced = {state = "idle", next_retry_time = 0, loading_since = 0, load_gen = 0, textures = {}},
}
local _last_ready_style = nil

local _settings_cache = {
    dirty = true,
    enabled = true,
    hitmarker_enabled = false,
    style = CFG.DEFAULT_STYLE,
    anim_mode = CFG.DEFAULT_ANIM_MODE,
    size_scale = 1.0,
    opacity_factor = 1.0,
    duration = 0.35,
    follow_crosshair = true,
    colors = {},
}

for color_key, spec in pairs(CFG.COLOR_SPECS) do
    _settings_cache.colors[color_key] = {spec.r, spec.g, spec.b}
end

local _state = {
    active = false,
    shape = "normal",
    color_key = "hit_normal",
    priority = 0,
    lock_window = 0.08,
    is_boss_kill = false,
    is_kill = false,
    is_rapid = false,
    burst_level = 0,
    last_trigger_time = -10,
    start_time = 0,
    elapsed = 0,
    duration = 0.35,
    -- 机械径向状态
    render_spread = 0,
    displayed_spread = 0,
    target_spread = 0,
    spread_vel = 0,
    max_spread = 6.8,
    fade_drift = 0,
    -- 经典整体缩放状态
    render_scale = 1.0,
    displayed_scale = 0,
    target_scale = 1.0,
    scale_vel = 0,
    max_scale = 1.30,
    -- 闪白 / 语义微震
    flash_strength = 0,
    shake_mode = "none", -- "none" | "impact" | "blocked"
    shake_amp = 0,
    shake_duration = 0.065,
    shake_sign = 1,
    shake_x = 0,
    shake_y = 0,
    -- 击杀残影波独立状态
    echo_active = false,
    echo_elapsed = 0,
    echo_duration = 0.175,
    echo_shape = "kill_normal",
    echo_color_key = "kill_normal",
    echo_start_alpha = 0.54,
    echo_end_scale = 1.65,
    echo_base_mult = 1.0,
    snap_position = false,
}

local function clamp(value, minimum, maximum)
    if value < minimum then return minimum end
    if value > maximum then return maximum end
    return value
end

local function clamp_channel(value, fallback)
    local n = tonumber(value)
    if not n then
        return fallback
    end
    return clamp(math.floor(n + 0.5), 0, 255)
end

local function now_time()
    if Managers and Managers.time and Managers.time.time then
        return Managers.time:time("main")
    end
    local lua_os = Mods and Mods.lua and Mods.lua.os
    if lua_os and lua_os.clock then
        return lua_os.clock()
    end
    return 0
end

local function is_hub_mode()
    if HKS.is_settings_preview_active and HKS.is_settings_preview_active() then
        return false
    end
    local game_mode_name = Managers and Managers.state and Managers.state.game_mode
        and Managers.state.game_mode:game_mode_name()
    return game_mode_name == "hub"
end

local function resolve_style_id(style_id)
    if CFG.VALID_STYLES[style_id] then
        return style_id
    end
    return CFG.DEFAULT_STYLE
end

local function resolve_anim_mode(mode_id)
    if CFG.VALID_ANIM_MODES[mode_id] then
        return mode_id
    end
    return CFG.DEFAULT_ANIM_MODE
end

local function is_mod_enabled()
    return (type(HKS.is_enabled) ~= "function" or HKS:is_enabled())
        and HKS:get("enabled") ~= false
end

local function refresh_settings_cache()
    if not _settings_cache.dirty then
        return _settings_cache
    end

    _settings_cache.enabled = is_mod_enabled()
    _settings_cache.hitmarker_enabled = HKS:get("hitmarker_enabled") == true
    _settings_cache.style = resolve_style_id(HKS:get("hitmarker_style"))
    _settings_cache.anim_mode = resolve_anim_mode(HKS:get("hitmarker_animation_mode"))

    local raw_size = tonumber(HKS:get("hitmarker_size")) or 100
    _settings_cache.size_scale = clamp(raw_size / 100, CFG.MIN_SIZE_SCALE, CFG.MAX_SIZE_SCALE)

    local raw_opacity = tonumber(HKS:get("hitmarker_opacity")) or 100
    _settings_cache.opacity_factor = clamp(raw_opacity / 100, 0.10, 1.00)

    local raw_duration = tonumber(HKS:get("hitmarker_duration")) or 35
    _settings_cache.duration = clamp(raw_duration / 100, CFG.MIN_DURATION, CFG.MAX_DURATION)

    _settings_cache.follow_crosshair = HKS:get("hitmarker_follow_crosshair") ~= false

    for color_key, spec in pairs(CFG.COLOR_SPECS) do
        local rgb = _settings_cache.colors[color_key]
        rgb[1] = clamp_channel(HKS:get(spec.prefix .. "_r"), spec.r)
        rgb[2] = clamp_channel(HKS:get(spec.prefix .. "_g"), spec.g)
        rgb[3] = clamp_channel(HKS:get(spec.prefix .. "_b"), spec.b)
    end

    _settings_cache.dirty = false
    return _settings_cache
end

local function can_retry_bucket(bucket, now)
    if not bucket then
        return false
    end
    if bucket.state == "loading" then
        local started = bucket.loading_since or 0
        return now < started or (now - started) >= CFG.TEXTURE_LOAD_TIMEOUT
    end
    if bucket.state ~= "failed" then
        return false
    end
    local retry_time = bucket.next_retry_time or 0
    return now >= retry_time or (retry_time - now) > (CFG.TEXTURE_RETRY_COOLDOWN + 0.5)
end

local manager = {}

local function ensure_style_loaded(style_id)
    local resolved = resolve_style_id(style_id)
    local bucket = _style_caches[resolved]
    if not bucket or bucket.state == "ready" then
        return
    end
    local now = now_time()
    if (bucket.state == "loading" or bucket.state == "failed") and not can_retry_bucket(bucket, now) then
        return
    end

    local backend = HKS.HitKillSoundsAssetsBackend
    if not backend or not backend.load_hitmarker_icons then
        return
    end

    local gen = (bucket.load_gen or 0) + 1
    bucket.load_gen = gen
    bucket.state = "loading"
    bucket.loading_since = now
    backend.load_hitmarker_icons(resolved, bucket.textures, function(is_ok)
        if bucket.load_gen ~= gen then
            return
        end
        if is_ok then
            bucket.state = "ready"
            bucket.next_retry_time = 0
            bucket.loading_since = 0
            _last_ready_style = resolved
            local pending = manager._pending_preview_hit
            if pending and pending.style == resolved and pending.gen == gen
                and HKS.is_settings_preview_active and HKS.is_settings_preview_active() then
                manager._pending_preview_hit = nil
                local a = pending.args
                manager.push_hit(a[1], a[2], a[3], a[4], a[5], a[6])
            end
        else
            bucket.state = "failed"
            bucket.loading_since = 0
            bucket.next_retry_time = now_time() + CFG.TEXTURE_RETRY_COOLDOWN
        end
    end, function()
        return bucket.load_gen ~= gen
    end)
end

local function get_active_textures(style_id)
    local resolved = resolve_style_id(style_id)
    local bucket = _style_caches[resolved]
    if bucket and bucket.state == "ready" then
        return bucket.textures
    end

    local can_retry = can_retry_bucket(bucket, now_time())
    if bucket and (bucket.state == "idle" or can_retry) then
        ensure_style_loaded(resolved)
    end

    if _last_ready_style then
        local fallback_bucket = _style_caches[_last_ready_style]
        if fallback_bucket and fallback_bucket.state == "ready" then
            return fallback_bucket.textures
        end
    end

    return nil
end

manager.invalidate_settings = function()
    local prev_style = _settings_cache.style
    local prev_anim_mode = _settings_cache.anim_mode
    local prev_follow = _settings_cache.follow_crosshair
    _settings_cache.dirty = true
    local settings = refresh_settings_cache()
    if prev_style ~= settings.style then
        manager._pending_preview_hit = nil
    end
    if prev_anim_mode ~= settings.anim_mode then
        manager.clear()
    elseif not prev_follow and settings.follow_crosshair then
        _state.snap_position = true
    end
    local in_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    if in_preview or (settings.enabled and settings.hitmarker_enabled) then
        ensure_style_loaded(settings.style)
    end
end

manager.ensure_active_style_loaded = function()
    local settings = refresh_settings_cache()
    local in_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    if in_preview or (settings.enabled and settings.hitmarker_enabled) then
        ensure_style_loaded(settings.style)
    end
end

local _mounted_count = 0
local _visible_count = 0

local function is_live_hud_ready()
    local ui = Managers and Managers.ui
    if ui and type(ui.get_hud) == "function" then
        local ok, hud = pcall(ui.get_hud, ui)
        if ok then
            if not hud or type(hud.element) ~= "function" then
                return false
            end
            local elem = hud:element("HudHitKillHitmarker")
            if not elem then
                return false
            end
            local vis = hud._currently_visible_elements
            if vis then
                return vis.HudHitKillHitmarker == true
            end
            return true
        end
    end
    return _mounted_count > 0 and _visible_count > 0
end

manager.is_ready_for_override = function()
    if not is_live_hud_ready() or (HKS.is_enabled and not HKS:is_enabled()) then
        return false
    end
    if HKS.is_settings_preview_active and HKS.is_settings_preview_active() then
        return false
    end
    local settings = refresh_settings_cache()
    if not settings.enabled or not settings.hitmarker_enabled then
        return false
    end
    if is_hub_mode() then
        return false
    end
    return get_active_textures(settings.style) ~= nil
end

manager.set_last_report_handled = function(handled, attack_result)
    manager._last_report_handled = handled == true
    manager._last_report_result = attack_result
end

manager.is_current_report_handled = function(hit_report_array)
    if type(hit_report_array) ~= "table" or hit_report_array[1] == nil then
        return true
    end
    if manager._last_report_handled == false then
        if manager._last_report_result == nil or hit_report_array[3] == manager._last_report_result then
            return false
        end
    end
    return true
end

manager.clear = function()
    manager._pending_preview_hit = nil
    _state.active = false
    _state.elapsed = 0
    _state.start_time = 0
    _state.last_trigger_time = -10
    _state.priority = 0
    _state.lock_window = CFG.PRIORITY_LOCK_HIT
    _state.is_boss_kill = false
    _state.is_kill = false
    _state.is_rapid = false
    _state.burst_level = 0
    _state.render_spread = 0
    _state.displayed_spread = 0
    _state.target_spread = 0
    _state.spread_vel = 0
    _state.max_spread = CFG.SHAPE_ANIM.normal.spread_max
    _state.fade_drift = 0
    _state.render_scale = 1.0
    _state.displayed_scale = 0
    _state.target_scale = 1.0
    _state.scale_vel = 0
    _state.max_scale = CFG.SHAPE_ANIM.normal.scale_max
    _state.flash_strength = 0
    _state.shake_mode = "none"
    _state.shake_amp = 0
    _state.shake_duration = CFG.SHAKE_DURATION
    _state.shake_x = 0
    _state.shake_y = 0
    _state.echo_active = false
    _state.echo_elapsed = 0
    _state.snap_position = false
end

local function configure_mechanical_impulse(
    anim, was_active, is_rapid_hit, is_kill, is_boss_kill, is_blocked, weight, style_id
)
    local boss_mult = is_boss_kill and CFG.BOSS_SPREAD_MULTIPLIER or 1.0
    local style_mult = (style_id == "darktide_enhanced" and is_kill) and CFG.DARKTIDE_KILL_SPREAD_FACTOR or 1.0
    local spread_mult = boss_mult * style_mult

    if is_blocked then
        _state.render_spread = was_active and _state.displayed_spread or 0.6
        _state.target_spread = 0.0
        _state.spread_vel = -180.0
        _state.max_spread = 3.5
        _state.fade_drift = 0.0
        return
    end

    local rest_spread = anim.spread_rest * spread_mult
    if was_active then
        _state.render_spread = _state.displayed_spread
        _state.target_spread = rest_spread
        if is_rapid_hit then
            local cap = anim.spread_rapid_cap * spread_mult * clamp(weight, 0.85, 1.15)
            _state.max_spread = cap
            local damp = 1 - 0.35 * _state.burst_level
            if _state.render_spread < cap - 0.8 then
                _state.spread_vel = math.max(_state.spread_vel, anim.spread_rapid_vel * damp * weight)
            elseif _state.spread_vel > 0 then
                _state.spread_vel = 0
            end
        else
            local cap = anim.spread_max * spread_mult * clamp(weight, 0.90, 1.22)
            _state.max_spread = cap
            local kick = (is_kill and anim.spread_rapid_vel or anim.spread_cold_vel * 0.72) * spread_mult * weight
            if _state.render_spread < cap - 1.0 then
                _state.spread_vel = math.max(_state.spread_vel, kick)
            end
        end
    else
        _state.render_spread = anim.spread_start * style_mult
        _state.target_spread = rest_spread
        _state.spread_vel = anim.spread_cold_vel * spread_mult * weight
        _state.max_spread = anim.spread_max * spread_mult * clamp(weight, 0.90, 1.25)
    end

    _state.fade_drift = (anim.fade_drift or 0) * spread_mult * clamp(weight, 0.90, 1.20)
end

local function configure_scale_impulse(anim, was_active, is_rapid_hit, is_kill, is_boss_kill, weight)
    local boss_mult = is_boss_kill and CFG.BOSS_SCALE_MULTIPLIER or 1.0
    local rest_scale = anim.scale_rest * boss_mult

    if was_active then
        _state.render_scale = _state.displayed_scale
        _state.target_scale = rest_scale
        if is_rapid_hit then
            local cap = anim.scale_rapid_cap * boss_mult
            _state.max_scale = cap
            local damp = 1 - 0.35 * _state.burst_level
            if _state.render_scale < cap - 0.04 then
                _state.scale_vel = math.max(_state.scale_vel, anim.scale_rapid_vel * damp * weight)
            elseif _state.scale_vel > 0 then
                _state.scale_vel = 0
            end
        else
            local cap = anim.scale_max * boss_mult
            _state.max_scale = cap
            local kick = (is_kill and anim.scale_rapid_vel or anim.scale_cold_vel * 0.72) * boss_mult * weight
            if _state.render_scale < cap - 0.06 then
                _state.scale_vel = math.max(_state.scale_vel, kick)
            end
        end
    else
        _state.render_scale = anim.scale_start * boss_mult
        _state.target_scale = rest_scale
        _state.scale_vel = anim.scale_cold_vel * boss_mult * weight
        _state.max_scale = anim.scale_max * boss_mult
    end
end

local _preview_state_backup = nil

local function copy_hm_state(src)
    local out = {}
    for k, v in pairs(src) do
        out[k] = v
    end
    return out
end

local function restore_hm_state(dst, src)
    for k in pairs(dst) do
        dst[k] = nil
    end
    for k, v in pairs(src) do
        dst[k] = v
    end
end

manager.begin_preview = function()
    if _preview_state_backup then
        return
    end
    _preview_state_backup = copy_hm_state(_state)
    manager.clear()
end

manager.clear_live = function()
    if _preview_state_backup then
        local b = _preview_state_backup
        b.active = false
        b.elapsed = 0
        b.start_time = 0
        b.last_trigger_time = -10
        b.priority = 0
        b.lock_window = CFG.PRIORITY_LOCK_HIT
        b.is_boss_kill = false
        b.is_kill = false
        b.is_rapid = false
        b.burst_level = 0
        b.render_spread = 0
        b.displayed_spread = 0
        b.target_spread = 0
        b.spread_vel = 0
        b.fade_drift = 0
        b.render_scale = 1.0
        b.displayed_scale = 0
        b.target_scale = 1.0
        b.scale_vel = 0
        b.flash_strength = 0
        b.shake_mode = "none"
        b.shake_amp = 0
        b.shake_x = 0
        b.shake_y = 0
        b.echo_active = false
        b.echo_elapsed = 0
        b.snap_position = false
    else
        manager.clear()
    end
end

manager.end_preview = function()
    manager._pending_preview_hit = nil
    if not _preview_state_backup then
        return
    end
    restore_hm_state(_state, _preview_state_backup)
    _preview_state_backup = nil
end

manager.clear_textures = function()
    _last_ready_style = nil
    for _, bucket in pairs(_style_caches) do
        bucket.state = "idle"
        bucket.next_retry_time = 0
        bucket.loading_since = 0
        bucket.load_gen = (bucket.load_gen or 0) + 1
        for k in pairs(bucket.textures) do
            bucket.textures[k] = nil
        end
    end
end

manager.push_hit = function(shape, color_key, priority, is_boss_kill, is_kill, impact_weight)
    local in_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    local preview_force = in_preview and HKS.get_settings_preview_tab and HKS.get_settings_preview_tab() == "hitmarker"
    if (not in_preview) and not is_live_hud_ready() then
        return false
    end
    local settings = refresh_settings_cache()
    if not preview_force and (not settings.enabled or not settings.hitmarker_enabled) then
        return false
    end
    if is_hub_mode() then
        return false
    end

    ensure_style_loaded(settings.style)
    if get_active_textures(settings.style) == nil then
        if in_preview then
            local resolved = resolve_style_id(settings.style)
            local bucket = _style_caches[resolved]
            manager._pending_preview_hit = {
                style = resolved,
                gen = bucket and bucket.load_gen or 0,
                args = {shape, color_key, priority, is_boss_kill, is_kill, impact_weight},
            }
        end
        return false
    end
    if in_preview then
        manager._pending_preview_hit = nil
    end

    local now = now_time()
    local incoming_prio = tonumber(priority) or 0
    local lock_window = _state.lock_window or CFG.PRIORITY_LOCK_HIT
    local elapsed_since_start = now - _state.start_time
    if _state.active and elapsed_since_start >= 0
        and elapsed_since_start < lock_window and incoming_prio < _state.priority then
        -- 更高优先级的自定义 Hitmarker 仍在锁窗内显示，已覆盖本次较低优先级命中。
        return true
    end

    local resolved_shape = CFG.SHAPE_KEYS[shape] and shape or "normal"
    local resolved_color = CFG.COLOR_SPECS[color_key] and color_key or "hit_normal"
    local anim = CFG.SHAPE_ANIM[resolved_shape] or CFG.SHAPE_ANIM.normal
    local anim_mode = settings.anim_mode
    local is_blocked = resolved_color == "hit_armor_blocked"
    local weight = clamp(tonumber(impact_weight) or 1.0, 0.82, 1.32)
    local was_active = _state.active and _state.displayed_scale > 0
    local since_last = now - _state.last_trigger_time

    if was_active and since_last < CFG.RAPID_BURST_WINDOW then
        _state.burst_level = clamp(_state.burst_level + 0.40, 0, 1)
    else
        local decay = clamp((since_last - CFG.RAPID_BURST_WINDOW) * 2.5, 0, 1)
        _state.burst_level = clamp(_state.burst_level * (1 - decay), 0, 1)
    end

    local is_rapid_hit = was_active and not is_kill and _state.burst_level > 0.15

    if anim_mode == "mechanical" then
        configure_mechanical_impulse(
            anim, was_active, is_rapid_hit, is_kill == true, is_boss_kill == true,
            is_blocked, weight, settings.style
        )
        local base_scale = is_boss_kill and CFG.BOSS_SCALE_MULTIPLIER or 1.0
        _state.render_scale = base_scale
        _state.target_scale = base_scale
        _state.scale_vel = 0
        _state.max_scale = base_scale
    elseif anim_mode == "classic_scale" then
        configure_scale_impulse(anim, was_active, is_rapid_hit, is_kill == true, is_boss_kill == true, weight)
        _state.render_spread = 0
        _state.displayed_spread = 0
        _state.target_spread = 0
        _state.spread_vel = 0
        _state.fade_drift = 0
    else
        _state.render_spread = 0
        _state.displayed_spread = 0
        _state.target_spread = 0
        _state.spread_vel = 0
        _state.fade_drift = 0
        _state.render_scale = 1.0
        _state.target_scale = 1.0
        _state.scale_vel = 0
        _state.max_scale = 1.0
    end

    local flash_strength = anim.flash or 0
    if resolved_color == "hit_crit" and flash_strength < 0.48 then
        flash_strength = 0.48
    end
    if is_blocked or anim_mode == "static" then
        flash_strength = 0
    elseif is_rapid_hit then
        flash_strength = flash_strength * (1 - 0.55 * _state.burst_level)
    end

    _state.shake_mode = "none"
    _state.shake_amp = 0
    if anim_mode == "mechanical" then
        if is_blocked then
            _state.shake_mode = "blocked"
            _state.shake_amp = 3.0
            _state.shake_duration = CFG.BLOCKED_SHAKE_DURATION
            _state.shake_sign = -_state.shake_sign
        elseif not is_rapid_hit then
            local amp = anim.shake_amp or 0
            if resolved_color == "hit_crit" and amp < 1.5 then
                amp = 1.5
            end
            if is_boss_kill then
                amp = math.max(amp, 2.8)
            end
            if amp > 0 then
                _state.shake_mode = "impact"
                _state.shake_amp = amp * clamp(weight, 0.85, 1.25)
                _state.shake_duration = CFG.SHAKE_DURATION
                _state.shake_sign = -_state.shake_sign
            end
        end
    end

    -- 击杀残影波（仅 mechanical 模式 + 击杀触发）
    if anim_mode == "mechanical" and is_kill then
        _state.echo_active = true
        _state.echo_elapsed = 0
        _state.echo_duration = is_boss_kill and CFG.ECHO_BOSS_DURATION or CFG.ECHO_DURATION
        _state.echo_shape = resolved_shape
        _state.echo_color_key = resolved_color
        _state.echo_start_alpha = is_boss_kill and 0.70 or (anim.echo_alpha or 0.54)
        _state.echo_end_scale = is_boss_kill and 2.05 or (anim.echo_end_scale or 1.65)
        _state.echo_base_mult = is_boss_kill and CFG.BOSS_SCALE_MULTIPLIER or 1.0
    end

    local duration = settings.duration
    if is_kill then
        duration = clamp(duration * CFG.KILL_DURATION_MULTIPLIER, CFG.MIN_DURATION, 1.15)
    end

    local next_lock = CFG.PRIORITY_LOCK_HIT
    if is_boss_kill then
        next_lock = CFG.PRIORITY_LOCK_BOSS
    elseif is_kill then
        next_lock = CFG.PRIORITY_LOCK_KILL
    end

    _state.active = true
    _state.shape = resolved_shape
    _state.color_key = resolved_color
    _state.priority = incoming_prio
    _state.lock_window = next_lock
    _state.is_boss_kill = is_boss_kill == true
    _state.is_kill = is_kill == true
    _state.is_rapid = is_rapid_hit
    _state.last_trigger_time = now
    _state.start_time = now
    _state.elapsed = 0
    _state.duration = duration
    _state.flash_strength = flash_strength
    _state.snap_position = not was_active
    return true
end

HKS.HitKillHitmarkerManager = manager

local function pass_visible(_content, style)
    return style.material_values ~= nil and style.material_values.texture_map ~= nil and style.color[1] > 0
end

local function create_quad_pass(style_id, uvs, z)
    local half_base = CFG.BASE_SIZE * 0.5
    return {
        style_id = style_id,
        pass_type = "texture_uv",
        style = {
            horizontal_alignment = "center",
            vertical_alignment = "center",
            material_values = {use_placeholder_texture = 0, texture_map = nil},
            uvs = {{uvs[1][1], uvs[1][2]}, {uvs[2][1], uvs[2][2]}},
            color = {0, 255, 255, 255},
            offset = {0, 0, z},
            size = {half_base, half_base},
        },
        visibility_function = pass_visible,
    }
end

local hitmarker_passes = {
    {
        style_id = "echo_fill",
        pass_type = "texture",
        style = {
            horizontal_alignment = "center",
            vertical_alignment = "center",
            material_values = {use_placeholder_texture = 0, texture_map = nil},
            color = {0, 255, 255, 255},
            offset = {0, 0, 0},
            size = {CFG.BASE_SIZE, CFG.BASE_SIZE},
        },
        visibility_function = pass_visible,
    },
}

for i = 1, #CFG.QUADRANTS do
    local q = CFG.QUADRANTS[i]
    hitmarker_passes[#hitmarker_passes + 1] = create_quad_pass(q.outline, q.uvs, 1)
end
for i = 1, #CFG.QUADRANTS do
    local q = CFG.QUADRANTS[i]
    hitmarker_passes[#hitmarker_passes + 1] = create_quad_pass(q.fill, q.uvs, 2)
end

local scenegraph_definition = {
    screen = UIWorkspaceSettings.screen,
    pivot = {
        horizontal_alignment = "center",
        vertical_alignment = "center",
        parent = "screen",
        size = {0, 0},
        position = {0, 0, 10},
    },
}

local definitions = {
    scenegraph_definition = scenegraph_definition,
    widget_definitions = {
        hitmarker = UIWidget.create_definition(hitmarker_passes, "pivot"),
    },
}

local function clear_main_passes(widget)
    if not widget or not widget.style then
        return
    end
    local style = widget.style
    for i = 1, #CFG.QUADRANTS do
        local q = CFG.QUADRANTS[i]
        local o = style[q.outline]
        local f = style[q.fill]
        o.color[1] = 0
        o.material_values.texture_map = nil
        f.color[1] = 0
        f.material_values.texture_map = nil
    end
end

local function clear_echo_pass(widget)
    if not widget or not widget.style or not widget.style.echo_fill then
        return
    end
    local echo = widget.style.echo_fill
    echo.color[1] = 0
    echo.material_values.texture_map = nil
end

local function clear_widget(widget)
    clear_main_passes(widget)
    clear_echo_pass(widget)
end

local function step_main_motion(state, step_dt, anim_mode)
    local steps = math.max(1, math.ceil(step_dt / CFG.SPRING_SUBSTEP))
    local h = step_dt / steps

    if anim_mode == "mechanical" then
        local k = state.is_kill and CFG.KILL_SPREAD_K or CFG.SPREAD_K
        local c = state.is_kill and CFG.KILL_SPREAD_C or CFG.SPREAD_C
        local max_sp = state.max_spread
        local target_sp = state.target_spread
        for _ = 1, steps do
            local accel = -k * (state.render_spread - target_sp) - c * state.spread_vel
            state.spread_vel = state.spread_vel + accel * h
            local next_sp = state.render_spread + state.spread_vel * h
            if next_sp > max_sp then
                next_sp = max_sp
                if state.spread_vel > 0 then state.spread_vel = 0 end
            elseif next_sp < CFG.MIN_SPREAD then
                next_sp = CFG.MIN_SPREAD
                if state.spread_vel < 0 then state.spread_vel = 0 end
            end
            state.render_spread = next_sp
        end
    elseif anim_mode == "classic_scale" then
        local k = state.is_kill and CFG.KILL_SCALE_K or CFG.SCALE_K
        local c = state.is_kill and CFG.KILL_SCALE_C or CFG.SCALE_C
        local max_sc = state.max_scale
        local target_sc = state.target_scale
        for _ = 1, steps do
            local accel = -k * (state.render_scale - target_sc) - c * state.scale_vel
            state.scale_vel = state.scale_vel + accel * h
            local next_sc = state.render_scale + state.scale_vel * h
            if next_sc > max_sc then
                next_sc = max_sc
                if state.scale_vel > 0 then state.scale_vel = 0 end
            elseif next_sc < 0.50 then
                next_sc = 0.50
                if state.scale_vel < 0 then state.scale_vel = 0 end
            end
            state.render_scale = next_sc
        end
    end

    local elapsed = state.elapsed
    local duration = state.duration
    local hold_target = state.is_kill and CFG.KILL_SETTLE_HOLD_DURATION or CFG.SETTLE_HOLD_DURATION
    local settle_end = math.min(hold_target, duration * 0.50)
    local draw_spread = state.render_spread
    local draw_scale = state.render_scale
    local alpha_factor = 1.0

    if elapsed > settle_end then
        local fade_span = math.max(duration - settle_end, 0.001)
        local fade_t = clamp((elapsed - settle_end) / fade_span, 0, 1)
        local fade_start_alpha = (anim_mode == "mechanical" and state.is_rapid) and 0.88 or 1.0
        alpha_factor = fade_start_alpha * (1 - fade_t * fade_t)
        if anim_mode == "mechanical" then
            if state.fade_drift > 0 then
                draw_spread = draw_spread + state.fade_drift * fade_t
            end
        elseif anim_mode == "classic_scale" then
            draw_scale = draw_scale * (1 - (1 - CFG.FADE_SHRINK_FACTOR) * fade_t)
        end
    elseif anim_mode == "mechanical" and state.is_rapid then
        -- 高频扫射节拍 Alpha 呼吸：命中瞬间 100%，间隙微落至 88%，让每发子弹节拍清晰可感
        local cadence_t = clamp(elapsed / 0.09, 0, 1)
        alpha_factor = 1.0 - 0.12 * cadence_t
    end

    local flash_blend = 0
    if state.flash_strength > 0 and elapsed < CFG.FLASH_DURATION then
        local ft = clamp(elapsed / CFG.FLASH_DURATION, 0, 1)
        local rem = 1 - ft
        flash_blend = state.flash_strength * rem * rem
    end

    local sx, sy = 0, 0
    if state.shake_mode ~= "none" and state.shake_amp > 0 and elapsed < state.shake_duration then
        local st = clamp(elapsed / math.max(state.shake_duration, 0.001), 0, 1)
        local env = (1 - st) * (1 - st)
        if state.shake_mode == "blocked" then
            sx = math.sin(elapsed * 155) * state.shake_amp * env * state.shake_sign
        else
            local wave = math.sin(elapsed * 125) * state.shake_amp * env
            sx = wave * state.shake_sign
            sy = -math.abs(wave) * 0.65
        end
    end

    state.displayed_spread = draw_spread
    state.displayed_scale = draw_scale
    state.shake_x = sx
    state.shake_y = sy

    return draw_spread, draw_scale, alpha_factor, flash_blend
end

local function update_echo_pass(widget, textures, settings, step_dt)
    if not _state.echo_active then
        clear_echo_pass(widget)
        return false
    end

    _state.echo_elapsed = _state.echo_elapsed + step_dt
    if _state.echo_elapsed >= _state.echo_duration then
        _state.echo_active = false
        clear_echo_pass(widget)
        return false
    end

    local shape_keys = CFG.SHAPE_KEYS[_state.echo_shape]
    local fill_tex = textures and shape_keys and textures[shape_keys.fill]
    if not fill_tex then
        _state.echo_active = false
        clear_echo_pass(widget)
        return false
    end

    local t = clamp(_state.echo_elapsed / math.max(_state.echo_duration, 0.001), 0, 1)
    local inv = 1 - t
    local ease_out = 1 - inv * inv * inv
    local echo_scale = (1.0 + (_state.echo_end_scale - 1.0) * ease_out) * _state.echo_base_mult
    local echo_size = CFG.BASE_SIZE * settings.size_scale * echo_scale
    local echo_alpha = clamp(
        math.floor(255 * settings.opacity_factor * _state.echo_start_alpha * inv * inv + 0.5),
        0,
        255
    )
    local rgb = _settings_cache.colors[_state.echo_color_key] or _settings_cache.colors.kill_normal
    local echo = widget.style.echo_fill
    echo.material_values.texture_map = fill_tex
    echo.size[1] = echo_size
    echo.size[2] = echo_size
    echo.color[1] = echo_alpha
    echo.color[2] = rgb[1]
    echo.color[3] = rgb[2]
    echo.color[4] = rgb[3]
    return echo_alpha > 0
end

local HudHitKillHitmarker = class("HudHitKillHitmarker", "HudElementBase")

HudHitKillHitmarker.init = function(self, parent, draw_layer, start_scale)
    local is_preview_host = self._hks_preview_host or (parent and parent._hks_preview_host)
    local base_layer = tonumber(draw_layer) or 0
    self._hks_base_draw_layer = base_layer
    local effective_layer = is_preview_host and base_layer
        or (HKS.resolve_hud_draw_layer and HKS.resolve_hud_draw_layer("HudHitKillHitmarker", base_layer)
            or math.max(base_layer, CFG.LIVE_DRAW_LAYER))
    HudHitKillHitmarker.super.init(self, parent, effective_layer, start_scale, definitions)
    self._crosshair_position_x = 0
    self._crosshair_position_y = 0
    self._was_active = false
    self._has_active_content = false
    self._is_visible = false
    if not is_preview_host then
        _mounted_count = _mounted_count + 1
    end

    if HKS.is_enabled and not HKS:is_enabled() then
        return
    end

    local settings = refresh_settings_cache()
    local in_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    if in_preview or (settings.enabled and settings.hitmarker_enabled) then
        ensure_style_loaded(settings.style)
    end
end

HudHitKillHitmarker.set_visible = function(self, visible, ui_renderer, use_retained_mode)
    HudHitKillHitmarker.super.set_visible(self, visible, ui_renderer, use_retained_mode)
    local is_preview_host = self._hks_preview_host or (self._parent and self._parent._hks_preview_host)
    local next_visible = visible == true
    if self._is_visible ~= next_visible then
        self._is_visible = next_visible
        if not is_preview_host then
            if next_visible then
                _visible_count = _visible_count + 1
                _state.snap_position = true
            else
                _visible_count = math.max(0, _visible_count - 1)
            end
        end
    end
    if not next_visible then
        if not is_preview_host then
            manager.clear_live()
        end
        clear_widget(self._widgets_by_name and self._widgets_by_name.hitmarker)
        self._was_active = false
        self._has_active_content = false
    end
end

HudHitKillHitmarker.update = function(self, dt, t, ui_renderer, render_settings, input_service)
    if HKS.should_hud_run and not HKS.should_hud_run(self) then
        return
    end
    local is_preview_host = self._hks_preview_host or (self._parent and self._parent._hks_preview_host)
    if not is_preview_host and not self._is_visible then
        self._is_visible = true
        _visible_count = _visible_count + 1
        _state.snap_position = true
    end
    local settings = refresh_settings_cache()
    local widget = self._widgets_by_name.hitmarker
    local in_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    local preview_force = in_preview and HKS.get_settings_preview_tab and HKS.get_settings_preview_tab() == "hitmarker"

    if not preview_force and (not settings.enabled or not settings.hitmarker_enabled or is_hub_mode()) then
        if self._was_active or _state.active or _state.echo_active then
            manager.clear()
            clear_widget(widget)
            self._was_active = false
            self._has_active_content = false
        end
        return
    end

    if not _state.active and not _state.echo_active then
        if in_preview and manager._pending_preview_hit then
            local resolved = resolve_style_id(settings.style)
            local bucket = _style_caches[resolved]
            if bucket and bucket.state ~= "ready" and can_retry_bucket(bucket, now_time()) then
                ensure_style_loaded(resolved)
                if manager._pending_preview_hit and manager._pending_preview_hit.style == resolved then
                    manager._pending_preview_hit.gen = bucket.load_gen or 0
                end
            end
        end
        if self._was_active then
            clear_widget(widget)
            self._was_active = false
            self._has_active_content = false
            HudHitKillHitmarker.super.update(self, dt, t, ui_renderer, render_settings, input_service)
        end
        return
    end

    local textures = get_active_textures(settings.style)
    if not textures then
        manager.clear()
        clear_widget(widget)
        self._was_active = false
        self._has_active_content = false
        return
    end

    local step_dt = clamp(tonumber(dt) or 0, 0, CFG.MAX_DT)
    local has_main = false

    if _state.active then
        _state.elapsed = _state.elapsed + step_dt
        local shape_keys = CFG.SHAPE_KEYS[_state.shape]
        local fill_tex = shape_keys and textures[shape_keys.fill]
        local outline_tex = shape_keys and textures[shape_keys.outline]

        if _state.elapsed >= _state.duration or not fill_tex or not outline_tex then
            _state.active = false
            _state.displayed_scale = 0
            _state.displayed_spread = 0
            _state.shake_x = 0
            _state.shake_y = 0
            clear_main_passes(widget)
        else
            local spread_u, draw_scale, anim_alpha, flash_blend = step_main_motion(
                _state, step_dt, settings.anim_mode
            )
            local full_size = CFG.BASE_SIZE * settings.size_scale * draw_scale
            local quad_size = full_size * 0.5
            local quad_half = quad_size * 0.5
            local spread_px = spread_u * settings.size_scale
            local final_alpha = clamp(math.floor(255 * settings.opacity_factor * anim_alpha + 0.5), 0, 255)
            local rgb = _settings_cache.colors[_state.color_key] or _settings_cache.colors.hit_normal
            local fill_r = clamp(math.floor(rgb[1] + (255 - rgb[1]) * flash_blend + 0.5), 0, 255)
            local fill_g = clamp(math.floor(rgb[2] + (255 - rgb[2]) * flash_blend + 0.5), 0, 255)
            local fill_b = clamp(math.floor(rgb[3] + (255 - rgb[3]) * flash_blend + 0.5), 0, 255)

            local shake_mult = clamp(settings.size_scale, 0.75, 1.80)
            local shake_ox = _state.shake_x * shake_mult
            local shake_oy = _state.shake_y * shake_mult

            local style = widget.style
            for i = 1, #CFG.QUADRANTS do
                local q = CFG.QUADRANTS[i]
                local ox = q.sx * (quad_half + spread_px) + shake_ox
                local oy = q.sy * (quad_half + spread_px) + shake_oy

                local o = style[q.outline]
                o.material_values.texture_map = outline_tex
                o.size[1] = quad_size
                o.size[2] = quad_size
                o.offset[1] = ox
                o.offset[2] = oy
                o.color[1] = final_alpha
                o.color[2] = 255
                o.color[3] = 255
                o.color[4] = 255

                local f = style[q.fill]
                f.material_values.texture_map = fill_tex
                f.size[1] = quad_size
                f.size[2] = quad_size
                f.offset[1] = ox
                f.offset[2] = oy
                f.color[1] = final_alpha
                f.color[2] = fill_r
                f.color[3] = fill_g
                f.color[4] = fill_b
            end
            has_main = final_alpha > 0
        end
    else
        clear_main_passes(widget)
    end

    local has_echo = update_echo_pass(widget, textures, settings, step_dt)
    local any_active = has_main or has_echo
    self._was_active = any_active or _state.active or _state.echo_active
    self._has_active_content = any_active
    HudHitKillHitmarker.super.update(self, dt, t, ui_renderer, render_settings, input_service)
end

HudHitKillHitmarker.draw = function(self, dt, t, ui_renderer, render_settings, input_service)
    if HKS.should_hud_run and not HKS.should_hud_run(self) then
        return
    end
    if not self._has_active_content or (not _state.active and not _state.echo_active) then
        return
    end
    local settings = _settings_cache
    local in_preview = HKS.is_settings_preview_active and HKS.is_settings_preview_active()
    local preview_force = in_preview and HKS.get_settings_preview_tab and HKS.get_settings_preview_tab() == "hitmarker"
    if not preview_force and (not settings.enabled or not settings.hitmarker_enabled or is_hub_mode()) then
        return
    end
    HudHitKillHitmarker.super.draw(self, dt, t, ui_renderer, render_settings, input_service)
end

local function read_live_crosshair_offset(self)
    local parent = self._parent
    if not parent or type(parent.element) ~= "function" then
        return nil, nil
    end
    local visible_map = parent._currently_visible_elements
    if visible_map and visible_map.HudElementCrosshair == false then
        return nil, nil
    end
    local crosshair = parent:element("HudElementCrosshair")
    if not crosshair then
        return nil, nil
    end
    local wx, wy
    local cw = crosshair._widget
    if cw and cw.offset and type(cw.offset[1]) == "number" and type(cw.offset[2]) == "number" then
        wx = cw.offset[1]
        wy = cw.offset[2]
    elseif type(crosshair._crosshair_position_x) == "number" and type(crosshair._crosshair_position_y) == "number" then
        wx = crosshair._crosshair_position_x
        wy = crosshair._crosshair_position_y
    else
        return nil, nil
    end
    local dx, dy = 0, 0
    if type(crosshair.scenegraph_world_position) == "function" then
        local ok_cp, cp = pcall(crosshair.scenegraph_world_position, crosshair, "pivot")
        local ok_sp, sp = pcall(self.scenegraph_world_position, self, "pivot")
        if ok_cp and ok_sp and cp and sp then
            dx = (tonumber(cp[1]) or 0) - (tonumber(sp[1]) or 0)
            dy = (tonumber(cp[2]) or 0) - (tonumber(sp[2]) or 0)
        end
    end
    local ox, oy = dx + wx, dy + wy
    if ox ~= ox or oy ~= oy or math.abs(ox) > 10000 or math.abs(oy) > 10000 then
        return nil, nil
    end
    return ox, oy
end

HudHitKillHitmarker._draw_widgets = function(self, dt, t, input_service, ui_renderer, render_settings)
    local widget = self._widgets_by_name.hitmarker
    if widget then
        local offset = widget.offset
        local is_preview_host = self._hks_preview_host or (self._parent and self._parent._hks_preview_host)
        if _settings_cache.follow_crosshair and not is_preview_host and self._parent and ui_renderer then
            local lx, ly = read_live_crosshair_offset(self)
            if lx ~= nil and ly ~= nil then
                self._crosshair_position_x = lx
                self._crosshair_position_y = ly
            else
                local exts = self._parent.player_extensions and self._parent:player_extensions()
                local fp = exts and exts.first_person
                local in_first_person = (not fp) or (not fp.is_in_first_person_mode) or fp:is_in_first_person_mode()
                if in_first_person then
                    local pivot_position = self:scenegraph_world_position("pivot", ui_renderer.scale)
                    if pivot_position then
                        local pos_dt = _state.snap_position and 1 or clamp(tonumber(dt) or 0, 0, CFG.MAX_DT)
                        local ok, x, y = pcall(
                            Crosshair.position,
                            pos_dt, t, self._parent, ui_renderer,
                            self._crosshair_position_x, self._crosshair_position_y, pivot_position
                        )
                        if ok and type(x) == "number" and type(y) == "number" then
                            self._crosshair_position_x = x
                            self._crosshair_position_y = y
                        end
                    end
                else
                    self._crosshair_position_x = 0
                    self._crosshair_position_y = 0
                end
            end
            _state.snap_position = false
            offset[1] = self._crosshair_position_x
            offset[2] = self._crosshair_position_y
        else
            self._crosshair_position_x = 0
            self._crosshair_position_y = 0
            _state.snap_position = false
            offset[1] = 0
            offset[2] = 0
        end
    end

    HudHitKillHitmarker.super._draw_widgets(self, dt, t, input_service, ui_renderer, render_settings)
end

HudHitKillHitmarker.destroy = function(self, ui_renderer)
    local is_preview_host = self._hks_preview_host or (self._parent and self._parent._hks_preview_host)
    if not is_preview_host then
        _mounted_count = math.max(0, _mounted_count - 1)
        if self._is_visible then
            self._is_visible = false
            _visible_count = math.max(0, _visible_count - 1)
        end
        manager.clear_live()
    else
        self._is_visible = false
    end
    clear_widget(self._widgets_by_name and self._widgets_by_name.hitmarker)
    self._was_active = false
    self._has_active_content = false
    HudHitKillHitmarker.super.destroy(self, ui_renderer)
end

return HudHitKillHitmarker
