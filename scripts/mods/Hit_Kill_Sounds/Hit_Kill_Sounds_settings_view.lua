-- luacheck: globals get_mod Managers class require math pairs ipairs pcall tostring tonumber string Keyboard RESOLUTION_LOOKUP Color Vector3 Gui
local HKS = get_mod("Hit_Kill_Sounds")

require("scripts/ui/views/base_view")
local UIRenderer = require("scripts/managers/ui/ui_renderer")
local UIResolution = require("scripts/managers/ui/ui_resolution")
local UIWidget = require("scripts/managers/ui/ui_widget")
local UIScenegraph = require("scripts/managers/ui/ui_scenegraph")

local Schema = HKS.HitKillSoundsSettingsSchema
    or HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_schema")
local Preview = HKS.HitKillSoundsSettingsPreview
    or HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_preview")
local Defs = HKS.HitKillSoundsSettingsViewDefs
    or HKS:io_dofile("Hit_Kill_Sounds/scripts/mods/Hit_Kill_Sounds/Hit_Kill_Sounds_settings_view_definitions")

local COLORS = Defs.COLORS
local LAYOUT = Defs.LAYOUT
local MOD_VERSION = "v1.6.4"
local MOD_AUTHOR = "m4a1_death-Dawn"
local FONT_PREVIEW_TARGETS = {
    {id = "bf4", loc = "ui_font_prev_bf4", tab = "bf4_feed", sub = "BF5"},
    {id = "bf5", loc = "ui_font_prev_bf5", tab = "icons", sub = "BF5"},
    {id = "bf1", loc = "ui_font_prev_bf1", tab = "icons", sub = "BF1"},
}

local SIM_HIT_EVENTS = {
    {event = "hit_normal", loc = "ui_sim_hit_normal"},
    {event = "hit_headshot", loc = "ui_sim_hit_hs"},
    {event = "hit_crit", loc = "ui_sim_hit_crit"},
    {event = "hit_armor_reduced", loc = "ui_sim_hit_ar"},
    {event = "hit_armor_blocked", loc = "ui_sim_hit_ab"},
    {event = "hit_melee", loc = "ui_sim_hit_melee"},
}

local SIM_KILL_EVENTS = {
    {event = "kill_normal", loc = "ui_sim_kill_normal"},
    {event = "kill_headshot", loc = "ui_sim_kill_hs"},
    {event = "kill_elite", loc = "ui_sim_kill_elite"},
    {event = "kill_special", loc = "ui_sim_kill_special"},
    {event = "kill_boss", loc = "ui_sim_kill_boss"},
    {event = "reset_streak", loc = "ui_sim_reset_streak"},
}

local CALIB_TARGETS = {
    {id = "BF5", loc = "BF5"},
    {id = "BF1", loc = "BF1_style"},
    {id = "CF", loc = "CF"},
    {id = "Valorant", loc = "Valorant"},
    {id = "hitmarker", loc = "ui_short_hm"},
    {id = "bf4_feed", loc = "ui_short_bf4"},
}

local LOOP_CYCLE = {"kill_normal", "kill_headshot", "kill_elite", "kill_special", "kill_boss"}
local HM_LOOP_CYCLE = {"hit_normal", "hit_headshot", "hit_crit", "hit_armor_reduced", "hit_armor_blocked", "kill_normal", "kill_elite", "kill_boss"}

local function loc(key)
    if HKS and HKS.localize then
        return HKS:localize(key)
    end
    return tostring(key)
end

local function clamp(v, lo, hi)
    if v < lo then return lo end
    if v > hi then return hi end
    return v
end

local function get_setting(id)
    local v = HKS and HKS.get and HKS:get(id)
    if v == nil then
        return Schema.DEFAULTS[id]
    end
    return v
end

local HitKillSoundsSettingsView = class("HitKillSoundsSettingsView", "BaseView")

HitKillSoundsSettingsView.init = function(self, settings, context)
    -- Initialize ALL derived fields BEFORE super.init (on_enter runs synchronously when package == nil).
    self._active_tab = "icons"
    self._icon_subtab = get_setting("kill_icon_style") or "BF5"
    self._font_preview_target = "bf4"
    self._font_preview_rev = -1
    self._expanded_color_id = nil
    self._hovered_item = nil
    self._contrast_mode = "transparent" -- "transparent" | "dark" | "light"
    self._show_crosshair = true
    self._calibration_mode = false
    self._calib_target = "BF5"
    self._auto_loop = false
    self._loop_acc = 0
    self._loop_idx = 1

    self._scroll_y = 0
    self._scroll_max = 0
    self._content_height = 0
    self._list_top = LAYOUT.LIST_TOP_NORMAL
    self._list_height = LAYOUT.LIST_BOTTOM - LAYOUT.LIST_TOP_NORMAL

    self._list_rows = {}
    self._calib_sliders = {}
    self._modal_kind = nil -- nil | "audio_picker" | "presets" | "reset_confirm"
    self._modal_item = nil
    self._modal_widgets = {}
    self._modal_just_opened = false
    self._drag_state = nil
    self._sync_flash_t = 0
    self._last_draw_layer = 1
    self._preview_started = false
    self._list_resource_renderer = nil
    self._list_resource_renderer_name = nil
    self._last_screen_w = 0
    self._last_screen_h = 0

    local definitions = Defs.create_definitions()
    HitKillSoundsSettingsView.super.init(self, definitions, settings, context)
    self._pass_draw = false
    self._pass_input = false
end

HitKillSoundsSettingsView._create_list_resource_renderer = function(self)
    if self._list_resource_renderer or not self._ui_renderer or not Managers or not Managers.ui then
        return
    end
    local ui_renderer = self._ui_renderer
    local rt_name = "hks_settings_list_rt_" .. tostring(self)
    local material_name = "content/ui/materials/render_target_masks/ui_render_target_straight_blur"
    local ok, rt = pcall(
        Managers.ui.create_renderer,
        Managers.ui,
        rt_name,
        ui_renderer.world,
        true,
        ui_renderer.gui,
        ui_renderer.gui_retained,
        material_name
    )
    if ok and rt then
        self._list_resource_renderer = rt
        self._list_resource_renderer_name = rt_name
        ui_renderer.render_pass_flag = "render_pass"
        ui_renderer.base_render_pass = "to_screen"
    end
end

HitKillSoundsSettingsView._destroy_list_resource_renderer = function(self)
    if self._list_resource_renderer_name and Managers and Managers.ui and Managers.ui.destroy_renderer then
        pcall(Managers.ui.destroy_renderer, Managers.ui, self._list_resource_renderer_name)
    end
    if self._ui_renderer and self._list_resource_renderer then
        self._ui_renderer.render_pass_flag = nil
        self._ui_renderer.base_render_pass = nil
    end
    self._list_resource_renderer = nil
    self._list_resource_renderer_name = nil
end

HitKillSoundsSettingsView._sync_screen_layout = function(self)
    local sg = self._ui_scenegraph
    if not sg or not sg.screen then
        return
    end
    local sw_raw, sh_raw = UIScenegraph.get_size(sg, "screen", self._render_scale)
    local sw = math.max(1920, math.ceil(tonumber(sw_raw) or 1920))
    local sh = math.max(1080, math.ceil(tonumber(sh_raw) or 1080))
    if sw == self._last_screen_w and sh == self._last_screen_h then
        return
    end
    self._last_screen_w = sw
    self._last_screen_h = sh

    local w = self._widgets_by_name
    self:_set_scenegraph_size("modal_backdrop", sw, sh)
    if w.modal_backdrop and w.modal_backdrop.style then
        if w.modal_backdrop.style.bg then
            w.modal_backdrop.style.bg.size[1] = sw
            w.modal_backdrop.style.bg.size[2] = sh
        end
        if w.modal_backdrop.style.hotspot then
            w.modal_backdrop.style.hotspot.size[1] = sw
            w.modal_backdrop.style.hotspot.size[2] = sh
        end
    end

    self:_set_scenegraph_size("top_bar", sw, 58)
    if w.top_bar and w.top_bar.style then
        if w.top_bar.style.bg then w.top_bar.style.bg.size[1] = sw end
        if w.top_bar.style.border then w.top_bar.style.border.size[1] = sw end
    end

    self:_set_scenegraph_size("bottom_bar", sw, 50)
    if w.bottom_bar and w.bottom_bar.style then
        if w.bottom_bar.style.bg then w.bottom_bar.style.bg.size[1] = sw end
        if w.bottom_bar.style.border then w.bottom_bar.style.border.size[1] = sw end
        if w.bottom_bar.style.sync_text then w.bottom_bar.style.sync_text.offset[1] = math.max(1360, sw - 560) end
    end

    local stage_w = math.max(400, sw - 754 - 456)
    local stage_h = math.max(600, sh - 112)
    self:_set_scenegraph_size("stage_backdrop", stage_w, stage_h)
    if w.stage_backdrop and w.stage_backdrop.style then
        if w.stage_backdrop.style.bg then
            w.stage_backdrop.style.bg.size[1] = stage_w
            w.stage_backdrop.style.bg.size[2] = stage_h
        end
        if w.stage_backdrop.style.stage_hint then
            w.stage_backdrop.style.stage_hint.size[1] = stage_w
        end
    end

    UIScenegraph.update_scenegraph(sg, self._render_scale)
    self._update_scenegraph = nil
end

HitKillSoundsSettingsView.on_enter = function(self)
    HitKillSoundsSettingsView.super.on_enter(self)

    self:_bind_static_callbacks()
    self:_create_calib_sliders()
    self:_refresh_static_labels()
    self:_refresh_font_preview_card()
    self:_rebuild_settings_list(true)
    self:_refresh_inspector(nil)
    self:_refresh_summary()
    self:_create_list_resource_renderer()

    Preview.start(self._render_scale)
    self._preview_started = true
    Preview.set_context(self._active_tab, self._icon_subtab)

    -- Seed a clean initial visual preview without touching audio
    Preview.trigger_event("kill_headshot", false, {keep_streak = true, bypass_filter = true})
end

HitKillSoundsSettingsView.on_exit = function(self)
    if self._preview_started then
        self._preview_started = false
        pcall(Preview.stop, self._ui_renderer)
    end
    pcall(self._destroy_dynamic_widgets, self, self._list_rows)
    pcall(self._destroy_dynamic_widgets, self, self._modal_widgets)
    pcall(self._destroy_dynamic_widgets, self, self._calib_sliders)
    self._list_rows = {}
    self._modal_widgets = {}
    self._calib_sliders = {}
    pcall(self._destroy_list_resource_renderer, self)
    HitKillSoundsSettingsView.super.on_exit(self)
end

HitKillSoundsSettingsView.destroy = function(self)
    if self._preview_started then
        self._preview_started = false
        pcall(Preview.stop, self._ui_renderer)
    end
    pcall(self._destroy_list_resource_renderer, self)
    HitKillSoundsSettingsView.super.destroy(self)
end

HitKillSoundsSettingsView.on_resolution_modified = function(self, scale)
    HitKillSoundsSettingsView.super.on_resolution_modified(self, scale)
    self._last_screen_w = 0
    self._last_screen_h = 0
    Preview.on_resolution_modified()
end

HitKillSoundsSettingsView._destroy_dynamic_widgets = function(self, list)
    if not list or not self._ui_renderer then
        return
    end
    for i = 1, #list do
        local entry = list[i]
        local w = entry.widget or entry
        if w then
            UIWidget.destroy(self._ui_renderer, w)
        end
    end
end

HitKillSoundsSettingsView._sync_preview_context = function(self)
    if self._calibration_mode and self._calib_target then
        if self._calib_target == "bf4_feed" then
            Preview.set_context("bf4_feed", self._icon_subtab)
        elseif self._calib_target == "hitmarker" then
            Preview.set_context("hitmarker", self._icon_subtab)
        else
            Preview.set_context("icons", self._calib_target)
        end
        return
    end
    if self._active_tab == "fonts" then
        self:_sync_font_tab_context()
        return
    end
    Preview.set_context(self._active_tab, self._icon_subtab)
end

HitKillSoundsSettingsView._set_setting = function(self, id, val, silent_sync)
    if HKS and HKS.set then
        HKS:set(id, val, true)
    end
    if id == "kill_icon_style" and Schema.get_category("icons").subtabs[val] then
        self._icon_subtab = val
    end
    if (id == "enabled" or id == "lobby_bgm_enabled") and not val then
        Preview.stop_bgm_preview()
    elseif id == "lobby_bgm_volume" then
        Preview.update_bgm_preview_volume()
    end
    if not silent_sync then
        self._sync_flash_t = 0.8
    end
    self:_sync_preview_context()
    self:_refresh_static_labels()
    self:_refresh_summary()
    self:_refresh_list_values()
    if self._hovered_item then
        self:_refresh_inspector(self._hovered_item)
    end
end

HitKillSoundsSettingsView._pick_smart_event = function(self)
    if self._active_tab == "hitmarker" then
        return "hit_crit"
    end
    local target = self._active_tab == "bf4_feed" and get_setting("bf4_feed_target")
        or (self._active_tab == "icons" and get_setting("kill_icon_target") or get_setting("kill_target"))
    if target == "elite" then return "kill_elite" end
    if target == "special" then return "kill_special" end
    if target == "elite_special_boss" then return "kill_elite" end
    return "kill_headshot"
end

HitKillSoundsSettingsView._bind_static_callbacks = function(self)
    local w = self._widgets_by_name

    w.top_master_btn.content.hotspot.pressed_callback = function()
        self:_set_setting("enabled", get_setting("enabled") == false)
    end
    w.top_presets_btn.content.hotspot.pressed_callback = function()
        self:_open_presets_modal()
    end
    w.top_reset_btn.content.hotspot.pressed_callback = function()
        self:_open_reset_modal()
    end
    w.top_close_btn.content.hotspot.pressed_callback = function()
        Managers.ui:close_view(self.view_name)
    end

    for i = 1, #Schema.CATEGORIES do
        local cat = Schema.CATEGORIES[i]
        local btn = w["nav_btn_" .. i]
        if btn then
            btn.content.num_text = cat.num
            btn.content.hotspot.pressed_callback = function()
                self._active_tab = cat.id
                self._expanded_color_id = nil
                if cat.id == "icons" then
                    self._icon_subtab = get_setting("kill_icon_style") or "BF5"
                end
                if cat.id == "fonts" then
                    Preview.clear_visuals()
                    self:_sync_font_tab_context()
                    self:_refresh_font_preview_card()
                else
                    Preview.set_context(self._active_tab, self._icon_subtab)
                end
                self:_refresh_static_labels()
                self:_rebuild_settings_list(true)
                if cat.id ~= "fonts" then
                    Preview.trigger_event(self:_pick_smart_event(), false, {keep_streak = true, bypass_filter = true})
                end
            end
        end
    end

    local icon_cat = Schema.get_category("icons")
    for i = 1, #icon_cat.subtab_order do
        local style_key = icon_cat.subtab_order[i]
        local btn = w["subtab_btn_" .. i]
        if btn then
            btn.content.hotspot.pressed_callback = function()
                self._icon_subtab = style_key
                self._expanded_color_id = nil
                Preview.set_context(self._active_tab, self._icon_subtab)
                self:_refresh_static_labels()
                self:_rebuild_settings_list(true)
                Preview.trigger_event("kill_headshot", false, {keep_streak = true, bypass_filter = true})
            end
        end
    end

    for i = 1, #FONT_PREVIEW_TARGETS do
        local ft = FONT_PREVIEW_TARGETS[i]
        local btn = w["font_prev_btn_" .. i]
        if btn then
            btn.content.hotspot.pressed_callback = function()
                self._font_preview_target = ft.id
                self:_sync_font_tab_context()
                self:_refresh_font_preview_card()
            end
        end
    end

    w.rt_btn_contrast.content.hotspot.pressed_callback = function()
        if self._contrast_mode == "transparent" then
            self._contrast_mode = "dark"
        elseif self._contrast_mode == "dark" then
            self._contrast_mode = "light"
        else
            self._contrast_mode = "transparent"
        end
        self:_refresh_static_labels()
    end

    w.rt_btn_crosshair.content.hotspot.pressed_callback = function()
        self._show_crosshair = not self._show_crosshair
        self:_refresh_static_labels()
    end

    w.rt_btn_calib.content.hotspot.pressed_callback = function()
        self:_toggle_calibration(true)
    end

    for i = 1, #SIM_HIT_EVENTS do
        local ev = SIM_HIT_EVENTS[i].event
        w["sim_hit_" .. i].content.hotspot.pressed_callback = function()
            Preview.trigger_event(ev, true, {})
        end
    end

    for i = 1, #SIM_KILL_EVENTS do
        local ev = SIM_KILL_EVENTS[i].event
        w["sim_kill_" .. i].content.hotspot.pressed_callback = function()
            if ev == "reset_streak" then
                Preview.reset_streaks()
            else
                Preview.trigger_event(ev, true, {})
            end
        end
    end

    w.sim_smart_next.content.hotspot.pressed_callback = function()
        Preview.trigger_event(self:_pick_smart_event(), true, {})
    end

    w.sim_auto_loop.content.hotspot.pressed_callback = function()
        self._auto_loop = not self._auto_loop
        self._loop_acc = 0
        self:_refresh_static_labels()
    end

    w.sim_clear_vis.content.hotspot.pressed_callback = function()
        Preview.clear_visuals()
    end

    -- Calibration dock bindings
    for i = 1, #CALIB_TARGETS do
        local tid = CALIB_TARGETS[i].id
        w["calib_target_" .. i].content.hotspot.pressed_callback = function()
            self._calib_target = tid
            if tid ~= "bf4_feed" and tid ~= "hitmarker" then
                self._icon_subtab = tid
            end
            self:_sync_preview_context()
            self:_refresh_calib_dock()
            Preview.trigger_event(tid == "hitmarker" and "hit_crit" or "kill_headshot", false, {keep_streak = true, bypass_filter = true})
        end
    end
    w.calib_trig_hit.content.hotspot.pressed_callback = function()
        Preview.trigger_event("hit_crit", true, {bypass_filter = true})
    end
    w.calib_trig_kill.content.hotspot.pressed_callback = function()
        Preview.trigger_event("kill_headshot", true, {bypass_filter = true})
    end
    w.calib_trig_boss.content.hotspot.pressed_callback = function()
        Preview.trigger_event("kill_boss", true, {bypass_filter = true})
    end
    w.calib_exit_btn.content.hotspot.pressed_callback = function()
        self:_toggle_calibration(false)
    end

    -- Modal close bindings (backdrop only closes when clicking strictly OUTSIDE modal window)
    w.modal_backdrop.content.hotspot.pressed_callback = function()
        local modal_id = self._modal_kind == "reset_confirm" and "modal_confirm" or "modal_window"
        local pos = UIScenegraph.world_position(self._ui_scenegraph, modal_id)
        local sg_node = self._ui_scenegraph[modal_id]
        local sz = sg_node and sg_node.size
        if pos and sz and self._last_cursor_x and self._last_cursor_y then
            local inside = self._last_cursor_x >= pos[1] and self._last_cursor_x <= (pos[1] + sz[1])
                and self._last_cursor_y >= pos[2] and self._last_cursor_y <= (pos[2] + sz[2])
            if inside then
                return
            end
        end
        self:_close_modal()
    end
    w.modal_window.content.close_hotspot.pressed_callback = function()
        self:_close_modal()
    end
    w.modal_confirm.content.cancel_hotspot.pressed_callback = function()
        self:_close_modal()
    end
    w.modal_confirm.content.ok_hotspot.pressed_callback = function()
        self:_execute_reset_category()
    end
end

HitKillSoundsSettingsView._create_calib_sliders = function(self)
    self:_destroy_dynamic_widgets(self._calib_sliders)
    self._calib_sliders = {}
    for i = 1, 4 do
        local def = Defs.create_calib_slider_def("calib_slider_" .. i, 326, 88)
        local widget = UIWidget.init("calib_slider_w_" .. i, def)
        self._calib_sliders[i] = {widget = widget, spec = nil}
    end
end

HitKillSoundsSettingsView._sync_font_tab_context = function(self)
    local target_id = self._font_preview_target or "bf4"
    local ft = FONT_PREVIEW_TARGETS[1]
    for i = 1, #FONT_PREVIEW_TARGETS do
        if FONT_PREVIEW_TARGETS[i].id == target_id then
            ft = FONT_PREVIEW_TARGETS[i]
            break
        end
    end
    if ft then
        Preview.set_context(ft.tab, ft.sub)
    end
end

HitKillSoundsSettingsView._resolve_default_calib_target = function(self)
    if self._active_tab == "fonts" then
        if self._font_preview_target == "bf4" then return "bf4_feed" end
        if self._font_preview_target == "bf1" then return "BF1" end
        return "BF5"
    end
    if self._active_tab == "bf4_feed" then return "bf4_feed" end
    if self._active_tab == "hitmarker" then return "hitmarker" end
    if self._active_tab == "icons" then return self._icon_subtab or "BF5" end
    return get_setting("kill_icon_style") or "BF5"
end

HitKillSoundsSettingsView._toggle_calibration = function(self, enable)
    local next_val = enable
    if next_val == nil then
        next_val = not self._calibration_mode
    end
    self._calibration_mode = next_val
    if next_val then
        self:_close_modal()
        self._calib_target = self:_resolve_default_calib_target()
        self:_sync_preview_context()
        self:_refresh_calib_dock()
        Preview.trigger_event(self._calib_target == "hitmarker" and "hit_crit" or "kill_headshot", false, {keep_streak = true, bypass_filter = true})
    else
        if self._active_tab == "fonts" then
            Preview.clear_visuals()
        end
        self:_sync_preview_context()
        self:_refresh_static_labels()
        self:_refresh_list_values()
    end
end

HitKillSoundsSettingsView._refresh_calib_dock = function(self)
    local w = self._widgets_by_name
    for i = 1, #CALIB_TARGETS do
        local btn = w["calib_target_" .. i]
        btn.content.text = loc(CALIB_TARGETS[i].loc)
        btn.content.is_selected = (self._calib_target == CALIB_TARGETS[i].id)
    end
    w.calib_trig_hit.content.text = loc("ui_calib_hit")
    w.calib_trig_kill.content.text = loc("ui_calib_kill")
    w.calib_trig_boss.content.text = loc("ui_calib_boss")
    w.calib_exit_btn.content.text = loc("ui_calib_exit")

    local spec = Schema.CALIBRATION_SPECS[self._calib_target] or Schema.CALIBRATION_SPECS.BF5
    for i = 1, 4 do
        local entry = self._calib_sliders[i]
        local sl = spec.sliders[i]
        entry.spec = sl
        if sl then
            local val = tonumber(get_setting(sl.id)) or sl.min
            entry.widget.content.label = loc(sl.label_loc)
            entry.widget.content.val_text = sl.format and sl.format(val) or tostring(val)
            entry.widget.content.ratio = clamp((val - sl.min) / math.max(sl.max - sl.min, 1), 0, 1)
        end
    end
end

HitKillSoundsSettingsView._refresh_static_labels = function(self)
    local w = self._widgets_by_name
    local master_on = get_setting("enabled") ~= false

    w.top_bar.content.title_text = "HIT / KILL SOUNDS"
    w.top_bar.content.meta_text = HKS:localize("ui_top_meta", MOD_VERSION, MOD_AUTHOR)
    w.top_bar.content.subtitle_text = loc("ui_top_subtitle")
    w.top_master_btn.content.text = loc(master_on and "ui_master_on" or "ui_master_off")
    w.top_master_btn.content.is_selected = master_on
    w.top_presets_btn.content.text = loc("ui_btn_presets")
    w.top_reset_btn.content.text = loc("ui_btn_reset_cat")
    w.top_close_btn.content.text = loc("ui_btn_close")

    w.nav_panel.content.nav_title = loc("ui_nav_header")
    for i = 1, #Schema.CATEGORIES do
        local cat = Schema.CATEGORIES[i]
        local btn = w["nav_btn_" .. i]
        btn.content.label_text = loc(cat.title_loc)
        btn.content.is_selected = (self._active_tab == cat.id)
        btn.content.is_on = master_on and (not cat.status_key or get_setting(cat.status_key) ~= false)
    end

    local active_cat = Schema.get_category(self._active_tab)
    w.settings_header.content.cat_title = active_cat.num .. "  " .. loc(active_cat.title_loc)
    w.settings_header.content.cat_sub = loc(active_cat.sub_loc)

    local show_subtabs = active_cat.has_subtabs == true
    local active_style = get_setting("kill_icon_style") or "BF5"
    if show_subtabs then
        for i = 1, #active_cat.subtab_order do
            local key = active_cat.subtab_order[i]
            local btn = w["subtab_btn_" .. i]
            local suffix = (active_style == key) and " *" or ""
            btn.content.text = loc(active_cat.subtabs[key].label_loc) .. suffix
            btn.content.is_selected = (self._icon_subtab == key)
        end
    end

    -- Stage backdrop tint
    local bg_col = w.stage_backdrop.style.bg.color
    if self._contrast_mode == "dark" then
        bg_col[1], bg_col[2], bg_col[3], bg_col[4] = COLORS.bg_stage_dark[1], COLORS.bg_stage_dark[2], COLORS.bg_stage_dark[3], COLORS.bg_stage_dark[4]
    elseif self._contrast_mode == "light" then
        bg_col[1], bg_col[2], bg_col[3], bg_col[4] = COLORS.bg_stage_light[1], COLORS.bg_stage_light[2], COLORS.bg_stage_light[3], COLORS.bg_stage_light[4]
    else
        bg_col[1] = 0
    end
    w.stage_backdrop.content.stage_hint = loc("ui_stage_live_hint")

    -- Right toolbar & simulator
    w.right_toolbar_bg.content.stage_label = loc("ui_right_stage_title")
    local contrast_loc = self._contrast_mode == "dark" and "ui_contrast_dark"
        or (self._contrast_mode == "light" and "ui_contrast_light" or "ui_contrast_trans")
    w.rt_btn_contrast.content.text = loc(contrast_loc)
    w.rt_btn_crosshair.content.text = loc(self._show_crosshair and "ui_crosshair_on" or "ui_crosshair_off")
    w.rt_btn_crosshair.content.is_selected = self._show_crosshair
    w.rt_btn_calib.content.text = loc("ui_btn_calib")

    w.right_sim_box.content.hit_group_label = loc("ui_sim_hit_header")
    w.right_sim_box.content.kill_group_label = loc("ui_sim_kill_header")
    for i = 1, #SIM_HIT_EVENTS do
        w["sim_hit_" .. i].content.text = loc(SIM_HIT_EVENTS[i].loc)
    end
    for i = 1, #SIM_KILL_EVENTS do
        w["sim_kill_" .. i].content.text = loc(SIM_KILL_EVENTS[i].loc)
    end
    w.sim_smart_next.content.text = loc("ui_sim_smart_next")
    w.sim_auto_loop.content.text = loc(self._auto_loop and "ui_sim_loop_stop" or "ui_sim_loop_start")
    w.sim_auto_loop.content.is_selected = self._auto_loop
    w.sim_clear_vis.content.text = loc("ui_sim_clear")

    w.bottom_bar.content.legend_text = loc("ui_bottom_legend")
    w.bottom_bar.content.sync_text = loc("ui_sync_status")
    w.modal_window.content.close_text = loc("ui_btn_close_short")
    self:_refresh_font_preview_card()
end

HitKillSoundsSettingsView._refresh_font_preview_card = function(self)
    local w = self._widgets_by_name
    local card = w and w.font_preview_card
    if not card then
        return
    end
    local target_id = self._font_preview_target or "bf4"
    local fb = HKS.HitKillSoundsFontBackend
    local main_font = "proxima_nova_bold"
    local num_font = "proxima_nova_bold"
    local main_prof = nil
    local num_prof = nil
    local info = nil
    if fb and fb.resolve_font then
        main_font, main_prof = fb.resolve_font(target_id, "main")
        local num_role = target_id == "bf4" and "tally" or (target_id == "bf5" and "total" or "main")
        num_font, num_prof = fb.resolve_font(target_id, num_role)
        info = fb.get_active_label_info and fb.get_active_label_info(target_id) or nil
        self._font_preview_rev = fb.get_revision and fb.get_revision() or self._font_preview_rev
    end

    card.content.card_title = loc("ui_font_preview_title")
    card.content.sample_body = HKS:localize("ui_font_preview_sample", MOD_VERSION)
    card.content.sample_numbers = "+100   +250   1,250"
    card.content.card_footer = loc("ui_font_preview_footer")

    local overall = info and info.overall_status or (main_font == "proxima_nova_bold" and "native" or "custom")
    local status_loc = "ui_font_state_native"
    if overall == "custom" then
        status_loc = "ui_font_state_custom"
    elseif overall == "loading" then
        status_loc = "ui_font_state_loading"
    elseif overall == "failed" then
        status_loc = "ui_font_state_failed"
    elseif overall == "custom_missing" then
        status_loc = "ui_font_state_missing"
    end
    local status_str = loc(status_loc)
    local target_loc = target_id == "bf4" and "ui_font_prev_bf4"
        or (target_id == "bf5" and "ui_font_prev_bf5" or "ui_font_prev_bf1")
    card.content.active_meta = HKS:localize("ui_font_preview_meta", loc(target_loc), status_str)

    local body_st = card.style.sample_body
    body_st.font_type = main_font
    body_st.font_size = math.max(16, math.floor(24 * (main_prof and main_prof.size_scale or 1) + 0.5))
    body_st.character_spacing = main_prof and main_prof.character_spacing or 0

    local num_st = card.style.sample_numbers
    num_st.font_type = num_font
    num_st.font_size = math.max(24, math.floor(38 * (num_prof and num_prof.size_scale or 1) + 0.5))
    num_st.character_spacing = num_prof and num_prof.character_spacing or 0

    for i = 1, #FONT_PREVIEW_TARGETS do
        local ft = FONT_PREVIEW_TARGETS[i]
        local btn = w["font_prev_btn_" .. i]
        if btn then
            btn.content.text = loc(ft.loc)
            btn.content.is_selected = (target_id == ft.id)
        end
    end
end

HitKillSoundsSettingsView._refresh_summary = function(self)
    local w = self._widgets_by_name.nav_summary
    w.content.sum_title = loc("ui_summary_title")
    local hit_txt = get_setting("hit_sound_enabled") ~= false and tostring(get_setting("hit_game_normal")) or "OFF"
    local ks_style = get_setting("killstreak_sound_style") or "off"
    local kill_txt = "OFF"
    if get_setting("kill_sound_enabled") ~= false then
        if get_setting("killstreak_enabled") ~= false and ks_style ~= "off" then
            kill_txt = ks_style
        else
            kill_txt = tostring(get_setting("kill_game_normal"))
        end
    end
    local icon_txt = get_setting("kill_icon_enabled") ~= false and tostring(get_setting("kill_icon_style")) or "OFF"
    local hm_txt = get_setting("hitmarker_enabled") == true and tostring(get_setting("hitmarker_style")) or "OFF"
    local bf4_txt = get_setting("bf4_feed_enabled") == true and "ON" or "OFF"
    w.content.sum_body = string.format(
        "%s: %s\n%s: %s\n%s: %s\n%s: %s\n%s: %s",
        loc("ui_sum_hit"), hit_txt,
        loc("ui_sum_kill"), kill_txt,
        loc("ui_sum_icon"), icon_txt,
        loc("ui_sum_hm"), hm_txt,
        loc("ui_sum_bf4"), bf4_txt
    )
end

HitKillSoundsSettingsView._refresh_inspector = function(self, item)
    self._hovered_item = item
    local w = self._widgets_by_name.right_inspector
    if not item then
        w.content.insp_title = loc("ui_insp_default_title")
        w.content.insp_id = "DMF Live Sync"
        w.content.insp_desc = loc("ui_insp_default_desc")
        w.content.insp_meta = loc("ui_insp_entry_hint")
        return
    end
    w.content.insp_title = loc(item.label_loc)
    if item.type == "color" then
        local r = tonumber(get_setting(item.r)) or 255
        local g = tonumber(get_setting(item.g)) or 255
        local b = tonumber(get_setting(item.b)) or 255
        w.content.insp_id = item.r .. " / g / b"
        w.content.insp_desc = item.desc_loc and loc(item.desc_loc) or ""
        w.content.insp_meta = string.format("RGB: %d, %d, %d", r, g, b)
    elseif item.id and Schema.DEFAULTS[item.id] ~= nil then
        w.content.insp_id = item.id
        w.content.insp_desc = item.desc_loc and loc(item.desc_loc) or ""
        local cur_str = Schema.format_item_value(item, get_setting(item.id))
        local def_str = Schema.format_item_value(item, Schema.DEFAULTS[item.id])
        w.content.insp_meta = string.format("%s: %s  |  %s: %s", loc("ui_insp_cur"), cur_str, loc("ui_insp_def"), def_str)
    else
        w.content.insp_id = item.id or ""
        w.content.insp_desc = item.desc_loc and loc(item.desc_loc) or ""
        w.content.insp_meta = ""
    end
end

HitKillSoundsSettingsView._append_row_widget = function(self, def, h, item, row_kind, y_cursor)
    local idx = #self._list_rows + 1
    local widget = UIWidget.init("hks_row_" .. idx, def)
    widget.offset[1] = 0
    widget.offset[2] = y_cursor
    local entry = {
        widget = widget,
        item = item,
        kind = row_kind,
        y = y_cursor,
        h = h,
    }
    self._list_rows[idx] = entry
    return entry, y_cursor + h + LAYOUT.ROW_GAP
end

HitKillSoundsSettingsView._bind_row_item = function(self, entry)
    local item = entry.item
    local w = entry.widget
    if not item or not w then
        return
    end
    local c = w.content
    c.label = loc(item.label_loc)

    if item.type == "toggle" then
        c.on_text = loc("ui_toggle_on")
        c.off_text = loc("ui_toggle_off")
        c.on_hotspot.pressed_callback = function()
            self:_set_setting(item.id, true)
            if item.id == "hitmarker_enabled" then
                Preview.trigger_event("hit_crit", false, {keep_streak = true, bypass_filter = true})
            end
        end
        c.off_hotspot.pressed_callback = function()
            self:_set_setting(item.id, false)
        end
    elseif item.type == "slider" then
        c.dec_hotspot.pressed_callback = function()
            local cur = tonumber(get_setting(item.id)) or item.min
            self:_set_setting(item.id, clamp(cur - item.step, item.min, item.max))
        end
        c.inc_hotspot.pressed_callback = function()
            local cur = tonumber(get_setting(item.id)) or item.min
            self:_set_setting(item.id, clamp(cur + item.step, item.min, item.max))
        end
    elseif item.type == "segment" or item.type == "cycle" then
        local function step_opt(delta)
            local cur = get_setting(item.id)
            local opts = item.options
            local cur_i = 1
            for i = 1, #opts do
                if opts[i].value == cur then
                    cur_i = i
                    break
                end
            end
            local next_i = ((cur_i - 1 + delta) % #opts) + 1
            self:_set_setting(item.id, opts[next_i].value)
            if item.id == "kill_icon_style" or item.id == "killstreak_sound_style" then
                self:_rebuild_settings_list(false)
            end
            if item.id == "kill_icon_style" or item.id == "bf5_icon_color_mode" or item.id == "bf5_icon_flow_direction"
                or item.id == "bf1_icon_color_mode"
                or item.id == "bf1_display_mode" or item.id == "bf1_value_mode" or item.id == "bf1_victim_color_mode"
                or item.id == "valorant_emblem_style" or item.id == "hitmarker_style" or item.id == "hitmarker_animation_mode"
                or item.id == "bf4_feed_direction" or item.id == "bf4_feed_kill_line_mode" then
                Preview.trigger_event(self:_pick_smart_event(), false, {keep_streak = true, bypass_filter = true})
            elseif item.id == "kill_elite_sound_variant" or item.id == "kill_special_sound_variant" then
                local src_key = item.id == "kill_elite_sound_variant" and "kill_elite_game" or "kill_special_game"
                local src = get_setting(src_key)
                if type(src) == "string" and src ~= "" and src ~= "INHERIT" then
                    local next_mode = opts[next_i].value
                    local is_hs_mode = next_mode == "headshot"
                    local preview_variant = is_hs_mode and "headshot_forced" or "normal"
                    local vol = is_hs_mode and get_setting("kill_headshot_volume") or get_setting("kill_volume")
                    Preview.preview_source_sample("kill", src, preview_variant, vol)
                end
            elseif item.id == "font_bf4_style" then
                self._font_preview_target = "bf4"
                self:_sync_font_tab_context()
                self:_refresh_font_preview_card()
            elseif item.id == "font_bf5_style" then
                self._font_preview_target = "bf5"
                self:_sync_font_tab_context()
                self:_refresh_font_preview_card()
            elseif item.id == "font_bf1_style" then
                self._font_preview_target = "bf1"
                self:_sync_font_tab_context()
                self:_refresh_font_preview_card()
            elseif item.id == "font_cjk_fallback" then
                self:_refresh_font_preview_card()
            end
        end
        c.prev_hotspot.pressed_callback = function() step_opt(-1) end
        c.next_hotspot.pressed_callback = function() step_opt(1) end
    elseif item.type == "audio_source" then
        c.pick_hotspot.pressed_callback = function()
            self:_open_audio_picker_modal(item)
        end
        c.play_hotspot.pressed_callback = function()
            local src = get_setting(item.id)
            local variant = item.variant or "normal"
            local use_hs_vol = variant == "headshot"
            if item.variant_setting_id and type(src) == "string" and src ~= "" and src ~= "INHERIT" then
                local mode = get_setting(item.variant_setting_id)
                if mode == "headshot" then
                    variant = "headshot_forced"
                    use_hs_vol = true
                elseif mode == "normal" then
                    variant = "normal"
                    use_hs_vol = false
                end
            end
            local vol = item.pool == "hit" and get_setting("hit_volume")
                or (use_hs_vol and get_setting("kill_headshot_volume") or get_setting("kill_volume"))
            Preview.preview_source_sample(item.pool, src, variant, vol)
        end
    elseif item.type == "color" then
        local expanded = (self._expanded_color_id == item.id)
        c.expand_text = loc(expanded and "ui_color_collapse" or "ui_color_expand")
        c.expand_hotspot.pressed_callback = function()
            local opening = self._expanded_color_id ~= item.id
            if opening then
                self._expanded_color_id = item.id
                if item.preview_event then
                    Preview.trigger_event(item.preview_event, false, {keep_streak = true, bypass_filter = true})
                end
            else
                self._expanded_color_id = nil
            end
            self:_rebuild_settings_list(false)
            if opening then
                for ri = 1, #self._list_rows do
                    local row = self._list_rows[ri]
                    if row.item and row.item.id == item.id then
                        if row.y < self._scroll_y then
                            self._scroll_y = clamp(row.y, 0, self._scroll_max)
                        elseif row.y + row.h > self._scroll_y + self._list_height then
                            self._scroll_y = clamp(row.y + row.h - self._list_height, 0, self._scroll_max)
                        end
                        break
                    end
                end
            end
        end
        if expanded then
            for i = 1, #Schema.TACTICAL_COLOR_PRESETS do
                local preset = Schema.TACTICAL_COLOR_PRESETS[i]
                local bg = w.style["preset_bg_" .. i]
                if bg then
                    bg.color[1] = 255
                    bg.color[2] = preset.rgb[1]
                    bg.color[3] = preset.rgb[2]
                    bg.color[4] = preset.rgb[3]
                end
                c["preset_" .. i].pressed_callback = function()
                    self:_set_setting(item.r, preset.rgb[1], true)
                    self:_set_setting(item.g, preset.rgb[2], true)
                    self:_set_setting(item.b, preset.rgb[3], false)
                    if item.preview_event then
                        Preview.trigger_event(item.preview_event, false, {keep_streak = true, bypass_filter = true})
                    end
                end
            end
        end
    elseif item.type == "action" then
        c.btn_text = loc(item.label_loc)
        c.act_hotspot.pressed_callback = function()
            self:_run_action(item.action)
        end
    end
end

HitKillSoundsSettingsView._run_action = function(self, action)
    if action == "toggle_bgm" then
        Preview.toggle_bgm_preview()
        self:_refresh_list_values()
    elseif action == "rescan_user_audio" then
        Preview.rescan_user_audio()
        self:_refresh_list_values()
    elseif action == "rescan_user_fonts" then
        Preview.rescan_user_fonts()
        self:_refresh_font_preview_card()
        self:_refresh_list_values()
    elseif action == "test_custom_hit" then
        Preview.preview_source_sample("hit", "CUSTOM", "normal", get_setting("hit_volume"))
    elseif action == "test_custom_kill" then
        Preview.preview_source_sample("kill", "CUSTOM", "headshot", get_setting("kill_headshot_volume"))
    end
end

HitKillSoundsSettingsView._rebuild_settings_list = function(self, reset_scroll)
    self:_destroy_dynamic_widgets(self._list_rows)
    self._list_rows = {}

    local cat = Schema.get_category(self._active_tab)
    local has_sub = cat.has_subtabs == true
    self._list_top = has_sub and LAYOUT.LIST_TOP_SUBTAB or LAYOUT.LIST_TOP_NORMAL
    self._list_height = LAYOUT.LIST_BOTTOM - self._list_top
    self:_set_scenegraph_position("settings_list_pivot", LAYOUT.LIST_X, self._list_top, 18)
    self:_set_scenegraph_size("settings_list_pivot", LAYOUT.LIST_W, self._list_height)
    self:_set_scenegraph_position("settings_scrollbar", -6, self._list_top - 66, 20)
    self:_set_scenegraph_size("settings_scrollbar", LAYOUT.SCROLLBAR_W, self._list_height)
    self._widgets_by_name.settings_scrollbar.style.track.size[2] = self._list_height
    self._widgets_by_name.settings_scrollbar.style.hotspot.size[2] = self._list_height

    local y = 0
    local w = LAYOUT.LIST_W

    -- Optional dependency warning banner (CF/Valorant need killstreak, or streak sound needs killstreak)
    local need_ks_banner = false
    if cat.id == "kill_sound" and (get_setting("killstreak_sound_style") or "off") ~= "off" and get_setting("killstreak_enabled") == false then
        need_ks_banner = true
    elseif cat.id == "icons" and cat.subtabs[self._icon_subtab] and cat.subtabs[self._icon_subtab].requires_killstreak and get_setting("killstreak_enabled") == false then
        need_ks_banner = true
    end
    if need_ks_banner then
        local entry
        entry, y = self:_append_row_widget(Defs.create_dep_banner_def(w, 42), 42, nil, "dep_banner", y)
        entry.widget.content.text = loc("ui_warn_need_killstreak")
        entry.widget.content.btn_text = loc("ui_btn_enable_now")
        entry.widget.content.btn_hotspot.pressed_callback = function()
            self:_set_setting("killstreak_enabled", true)
            self:_rebuild_settings_list(false)
        end
    end

    -- Collect active sections
    local sections = {}
    if cat.shared_section then
        sections[#sections + 1] = cat.shared_section
    end
    if cat.sections then
        for i = 1, #cat.sections do
            sections[#sections + 1] = cat.sections[i]
        end
    end
    if has_sub and cat.subtabs[self._icon_subtab] then
        local sub_secs = cat.subtabs[self._icon_subtab].sections
        for i = 1, #sub_secs do
            sections[#sections + 1] = sub_secs[i]
        end
    end

    for s = 1, #sections do
        local sec = sections[s]
        local h_entry
        h_entry, y = self:_append_row_widget(Defs.create_section_header_def(w, LAYOUT.ROW_H_HEADER), LAYOUT.ROW_H_HEADER, nil, "header", y)
        h_entry.widget.content.title = loc(sec.title_loc)

        for j = 1, #sec.items do
            local item = sec.items[j]
            local def, row_h
            if item.type == "toggle" then
                row_h = LAYOUT.ROW_H_STANDARD
                def = Defs.create_toggle_row_def(w, row_h)
            elseif item.type == "slider" then
                row_h = LAYOUT.ROW_H_STANDARD
                def = Defs.create_slider_row_def(w, row_h)
            elseif item.type == "segment" or item.type == "cycle" then
                row_h = LAYOUT.ROW_H_STANDARD
                def = Defs.create_cycle_row_def(w, row_h)
            elseif item.type == "audio_source" then
                row_h = LAYOUT.ROW_H_STANDARD
                def = Defs.create_audio_row_def(w, row_h)
            elseif item.type == "color" then
                local expanded = (self._expanded_color_id == item.id)
                row_h = expanded and LAYOUT.ROW_H_COLOR_OPEN or LAYOUT.ROW_H_STANDARD
                def = Defs.create_color_row_def(w, row_h, expanded)
            elseif item.type == "action" then
                row_h = LAYOUT.ROW_H_STANDARD
                def = Defs.create_action_row_def(w, row_h)
            elseif item.type == "info" then
                row_h = LAYOUT.ROW_H_INFO
                def = Defs.create_info_row_def(w, row_h)
            end
            if def then
                local row_entry
                row_entry, y = self:_append_row_widget(def, row_h, item, item.type, y)
                self:_bind_row_item(row_entry)
            end
        end
    end

    self._content_height = y
    self._scroll_max = math.max(0, self._content_height - self._list_height)
    if reset_scroll then
        self._scroll_y = 0
    else
        self._scroll_y = clamp(self._scroll_y, 0, self._scroll_max)
    end
    self:_refresh_list_values()
end

HitKillSoundsSettingsView._refresh_list_values = function(self)
    local diag = nil
    for i = 1, #self._list_rows do
        local entry = self._list_rows[i]
        local item = entry.item
        if item then
            local c = entry.widget.content
            c.dimmed = item.dim_if and item.dim_if() == true or false
            if item.type == "toggle" then
                c.val = get_setting(item.id) == true
            elseif item.type == "slider" then
                local v = tonumber(get_setting(item.id)) or item.min
                c.ratio = clamp((v - item.min) / math.max(item.max - item.min, 1), 0, 1)
                c.val_text = item.format and item.format(v) or tostring(v)
            elseif item.type == "segment" or item.type == "cycle" then
                c.val_text = Schema.format_item_value(item, get_setting(item.id))
            elseif item.type == "audio_source" then
                c.val_text = Schema.get_source_label(get_setting(item.id))
            elseif item.type == "color" then
                local r = clamp(tonumber(get_setting(item.r)) or 255, 0, 255)
                local g = clamp(tonumber(get_setting(item.g)) or 255, 0, 255)
                local b = clamp(tonumber(get_setting(item.b)) or 255, 0, 255)
                local sw = entry.widget.style.swatch
                sw.color[1], sw.color[2], sw.color[3], sw.color[4] = 255, r, g, b
                c.rgb_text = string.format("%d, %d, %d", r, g, b)
                if self._expanded_color_id == item.id then
                    local vals = {r, g, b}
                    local tw = c.rgb_track_w or 380
                    for ch = 1, 3 do
                        c["rgb_val_" .. ch] = tostring(vals[ch])
                        local fill = entry.widget.style["rgb_fill_" .. ch]
                        if fill then
                            fill.size[1] = math.floor((vals[ch] / 255) * tw + 0.5)
                        end
                    end
                end
            elseif item.type == "action" and item.action == "toggle_bgm" then
                c.btn_text = loc(Preview.is_bgm_preview_playing() and "ui_action_bgm_stop" or "ui_action_bgm_play")
            elseif item.type == "info" then
                diag = diag or Preview.get_diagnostics()
                if item.info_kind == "backends" then
                    c.info_text = string.format(
                        "SimpleAudio: %s   |   SimpleAssets: %s",
                        diag.simple_audio and "OK" or "Fallback",
                        diag.simple_assets and "OK" or "Fallback"
                    )
                elseif item.info_kind == "fonts" then
                    local fd = diag.fonts
                    if fd and fd.backend_ok then
                        if (fd.failed_builtin or 0) > 0 then
                            c.info_text = HKS:localize(
                                "ui_diag_fonts_val_warn",
                                tostring(fd.ready_builtin or 0),
                                tostring(fd.total_builtin or 6),
                                tostring(fd.failed_builtin or 0)
                            )
                        else
                            c.info_text = HKS:localize(
                                "ui_diag_fonts_val_ok",
                                tostring(fd.ready_builtin or 0),
                                tostring(fd.total_builtin or 6)
                            )
                        end
                    else
                        c.info_text = loc("ui_diag_fonts_val_unavail")
                    end
                elseif item.info_kind == "user_fonts" then
                    local fd = diag.fonts
                    local latin_name = (fd and fd.user_latin) or "-"
                    local cjk_name = (fd and fd.user_cjk) or "-"
                    if fd and fd.user_security_blocked then
                        c.info_text = loc("ui_diag_user_fonts_blocked")
                    elseif fd and (fd.user_warnings or 0) > 0 then
                        c.info_text = HKS:localize(
                            "ui_diag_user_fonts_val_warn",
                            latin_name, cjk_name, tostring(fd.user_warnings)
                        )
                    else
                        c.info_text = HKS:localize("ui_diag_user_fonts_val", latin_name, cjk_name)
                    end
                else
                    local s = diag.summary
                    c.info_text = string.format(
                        "Hit: %d/%d   |   Kill: %d/%d   |   BGM: %d",
                        s.hit_normal or 0, s.hit_headshot or 0,
                        s.kill_normal or 0, s.kill_headshot or 0,
                        s.bgm or 0
                    )
                end
            end
        end
    end
end

HitKillSoundsSettingsView._close_modal = function(self)
    self:_destroy_dynamic_widgets(self._modal_widgets)
    self._modal_widgets = {}
    self._modal_kind = nil
    self._modal_item = nil
    self._modal_just_opened = false
end

HitKillSoundsSettingsView._open_audio_picker_modal = function(self, item)
    self:_close_modal()
    self._modal_kind = "audio_picker"
    self._modal_item = item
    self._modal_just_opened = true
    local mw = self._widgets_by_name.modal_window
    mw.content.modal_title = loc("ui_modal_audio_title") .. " - " .. loc(item.label_loc)
    mw.content.modal_tip = loc("ui_modal_audio_tip")

    local sources = item.sources or Schema.HIT_SOURCES
    local cur_val = get_setting(item.id)
    local card_w, card_h = 446, 46
    for i = 1, #sources do
        local src = sources[i]
        local col = (i - 1) % 2
        local row = math.floor((i - 1) / 2)
        local def = Defs.create_modal_audio_card_def(card_w, card_h)
        local widget = UIWidget.init("hks_modal_aud_" .. i, def)
        widget.offset[1] = 24 + col * (card_w + 20)
        widget.offset[2] = 92 + row * (card_h + 10)
        widget.content.label = Schema.get_source_label(src)
        widget.content.is_selected = (src == cur_val)
        local variant = item.variant or "normal"
        local use_hs_vol = variant == "headshot"
        if item.variant_setting_id and src ~= "INHERIT" then
            local mode = get_setting(item.variant_setting_id)
            if mode == "headshot" then
                variant = "headshot_forced"
                use_hs_vol = true
            elseif mode == "normal" then
                variant = "normal"
                use_hs_vol = false
            end
        end
        local vol = item.pool == "hit" and get_setting("hit_volume")
            or (use_hs_vol and get_setting("kill_headshot_volume") or get_setting("kill_volume"))
        widget.content.select_hotspot.pressed_callback = function()
            self:_set_setting(item.id, src)
            Preview.preview_source_sample(item.pool, src, variant, vol)
            self:_close_modal()
        end
        widget.content.play_hotspot.pressed_callback = function()
            Preview.preview_source_sample(item.pool, src, variant, vol)
        end
        self._modal_widgets[#self._modal_widgets + 1] = widget
    end
end

HitKillSoundsSettingsView._open_presets_modal = function(self)
    self:_close_modal()
    self._modal_kind = "presets"
    self._modal_just_opened = true
    local mw = self._widgets_by_name.modal_window
    mw.content.modal_title = loc("ui_modal_presets_title")
    mw.content.modal_tip = loc("ui_modal_presets_tip")

    local card_w, card_h = 912, 108
    for i = 1, #Schema.STYLE_PRESETS do
        local p = Schema.STYLE_PRESETS[i]
        local def = Defs.create_modal_preset_card_def(card_w, card_h)
        local widget = UIWidget.init("hks_modal_pre_" .. i, def)
        widget.offset[1] = 24
        widget.offset[2] = 94 + (i - 1) * (card_h + 14)
        widget.content.title = loc(p.title_loc)
        widget.content.desc = loc(p.desc_loc)
        widget.content.apply_text = loc("ui_btn_apply_preset")
        widget.content.hotspot.pressed_callback = function()
            for k, v in pairs(p.values) do
                if HKS and HKS.set then
                    HKS:set(k, v, true)
                end
            end
            if p.preview_style == "bf4_feed" then
                self._active_tab = "bf4_feed"
            else
                self._active_tab = "icons"
                self._icon_subtab = p.preview_style
            end
            Preview.reset_streaks()
            Preview.set_context(self._active_tab, self._icon_subtab)
            self:_close_modal()
            self:_refresh_static_labels()
            self:_refresh_summary()
            self:_rebuild_settings_list(true)
            Preview.trigger_event("kill_headshot", true, {bypass_filter = true})
        end
        self._modal_widgets[#self._modal_widgets + 1] = widget
    end
end

HitKillSoundsSettingsView._open_reset_modal = function(self)
    self:_close_modal()
    self._modal_kind = "reset_confirm"
    self._modal_just_opened = true
    local cat = Schema.get_category(self._active_tab)
    local mc = self._widgets_by_name.modal_confirm
    mc.content.title = loc("ui_modal_reset_title")
    mc.content.desc = HKS:localize("ui_modal_reset_desc", loc(cat.title_loc))
    mc.content.cancel_text = loc("ui_btn_cancel")
    mc.content.ok_text = loc("ui_btn_confirm_reset")
end

HitKillSoundsSettingsView._execute_reset_category = function(self)
    local keys = Schema.get_category_keys(self._active_tab, nil)
    for i = 1, #keys do
        local k = keys[i]
        if Schema.DEFAULTS[k] ~= nil and HKS and HKS.set then
            HKS:set(k, Schema.DEFAULTS[k], true)
        end
    end
    if self._active_tab == "icons" then
        self._icon_subtab = get_setting("kill_icon_style") or "BF5"
    end
    self:_close_modal()
    if self._active_tab == "fonts" then
        Preview.clear_visuals()
    end
    self:_sync_preview_context()
    self:_refresh_static_labels()
    self:_refresh_summary()
    self:_rebuild_settings_list(false)
end

HitKillSoundsSettingsView._cursor_1080 = function(self, input_service)
    if not input_service then
        return nil, nil
    end
    local raw = input_service:get("cursor")
    if not raw then
        return nil, nil
    end
    local scale = tonumber(self._render_scale) or (RESOLUTION_LOOKUP and tonumber(RESOLUTION_LOOKUP.scale)) or 1
    local inv_scale = 1 / math.max(scale, 0.001)
    local pos = UIResolution.inverse_scale_vector(raw, inv_scale)
    if not pos then
        return nil, nil
    end
    return pos[1], pos[2]
end

HitKillSoundsSettingsView._apply_slider_from_cursor = function(self, cx, track_screen_x, track_w, id, min_v, max_v, step_v)
    local ratio = clamp((cx - track_screen_x) / math.max(track_w, 1), 0, 1)
    local raw_val = min_v + ratio * (max_v - min_v)
    local snapped = math.floor(raw_val / step_v + 0.5) * step_v
    snapped = clamp(snapped, min_v, max_v)
    if snapped ~= get_setting(id) then
        self:_set_setting(id, snapped, true)
        return true
    end
    return false
end

HitKillSoundsSettingsView._handle_dragging_and_scroll = function(self, input_service)
    local cx, cy = self:_cursor_1080(input_service)
    if cx and cy then
        self._last_cursor_x = cx
        self._last_cursor_y = cy
    end
    if self._modal_kind or not input_service then
        self._drag_state = nil
        return
    end
    local left_hold = input_service:get("left_hold")
    local left_pressed = input_service:get("left_pressed")

    if self._drag_state then
        if not left_hold then
            self._drag_state = nil
            self._sync_flash_t = 0.8
        elseif cx and cy then
            local d = self._drag_state
            if d.kind == "slider" then
                self:_apply_slider_from_cursor(cx, d.tx, d.tw, d.id, d.min, d.max, d.step)
                if self._calibration_mode then
                    self:_refresh_calib_dock()
                end
            elseif d.kind == "rgb" then
                if self:_apply_slider_from_cursor(cx, d.tx, d.tw, d.id, 0, 255, 1) and d.preview_event then
                    Preview.trigger_event(d.preview_event, false, {keep_streak = true, bypass_filter = true})
                end
            elseif d.kind == "scrollbar" and self._scroll_max > 0 then
                local lp = UIScenegraph.world_position(self._ui_scenegraph, "settings_list_pivot")
                local top_y = lp and lp[2] or self._list_top
                local thumb_h = math.max(36, math.floor(self._list_height * (self._list_height / math.max(self._content_height, 1))))
                local travel = math.max(1, self._list_height - thumb_h)
                local ratio = clamp((cy - top_y - (d.grab_offset or (thumb_h * 0.5))) / travel, 0, 1)
                self._scroll_y = ratio * self._scroll_max
            end
        end
        return
    end

    if self._calibration_mode then
        if left_pressed and cx and cy then
            for i = 1, 4 do
                local entry = self._calib_sliders[i]
                if entry.spec then
                    local sl = entry.spec
                    local sp = UIScenegraph.world_position(self._ui_scenegraph, "calib_slider_" .. i)
                    if sp then
                        local sx = sp[1] + 12
                        local sy = sp[2] + 42
                        local tw = entry.widget.content.track_w or 302
                        if cx >= sx and cx <= (sx + tw) and cy >= sy and cy <= (sy + 30) then
                            self._drag_state = {kind = "slider", tx = sx, tw = tw, id = sl.id, min = sl.min, max = sl.max, step = sl.step}
                            self:_apply_slider_from_cursor(cx, sx, tw, sl.id, sl.min, sl.max, sl.step)
                            self:_refresh_calib_dock()
                            return
                        end
                    end
                end
            end
        end
        return
    end

    local list_pos = UIScenegraph.world_position(self._ui_scenegraph, "settings_list_pivot")
    local list_x = list_pos and list_pos[1] or LAYOUT.LIST_X
    local list_y = list_pos and list_pos[2] or self._list_top
    local cursor_in_list = cx ~= nil and cy ~= nil
        and cx >= list_x and cx <= (list_x + LAYOUT.LIST_W)
        and cy >= list_y and cy <= (list_y + self._list_height)

    -- Mouse wheel scrolling inside settings panel
    if cx and cy and cx >= (list_x - 10) and cx <= (list_x + LAYOUT.LIST_W + 20) and cy >= list_y and cy <= (list_y + self._list_height) then
        local scroll_axis = input_service:get("scroll_axis")
        if scroll_axis and scroll_axis[2] ~= 0 and self._scroll_max > 0 then
            self._scroll_y = clamp(self._scroll_y - scroll_axis[2] * 56, 0, self._scroll_max)
        end
    end

    -- Start dragging scrollbar or row slider / RGB track (direct geometric hit-test on current cursor)
    if left_pressed and cx and cy then
        if self._scroll_max > 0 then
            local sb_pos = UIScenegraph.world_position(self._ui_scenegraph, "settings_scrollbar")
            local sb_x = sb_pos and sb_pos[1] or (list_x + LAYOUT.LIST_W + 6)
            local sb_y = sb_pos and sb_pos[2] or list_y
            if cx >= (sb_x - 4) and cx <= (sb_x + LAYOUT.SCROLLBAR_W + 4) and cy >= sb_y and cy <= (sb_y + self._list_height) then
                local thumb_h = math.max(36, math.floor(self._list_height * (self._list_height / math.max(self._content_height, 1))))
                local travel = math.max(1, self._list_height - thumb_h)
                local thumb_y = sb_y + (self._scroll_y / self._scroll_max) * travel
                local grab_offset
                if cy >= thumb_y and cy <= (thumb_y + thumb_h) then
                    grab_offset = cy - thumb_y
                else
                    grab_offset = thumb_h * 0.5
                    local ratio = clamp((cy - sb_y - grab_offset) / travel, 0, 1)
                    self._scroll_y = ratio * self._scroll_max
                end
                self._drag_state = {kind = "scrollbar", grab_offset = grab_offset}
                return
            end
        end
        if not cursor_in_list then
            return
        end
        for i = 1, #self._list_rows do
            local entry = self._list_rows[i]
            local item = entry.item
            if item then
                local rel_y = entry.y - self._scroll_y
                if (rel_y + entry.h > 0) and (rel_y < self._list_height) then
                    local row_top = list_y + rel_y
                    local c = entry.widget.content
                    if item.type == "slider" then
                        local tx = list_x + (c.track_x or 278)
                        local tw = c.track_w or 152
                        local ty = row_top + math.floor((entry.h - 28) * 0.5)
                        if cx >= tx and cx <= (tx + tw) and cy >= ty and cy <= (ty + 28) then
                            self._drag_state = {kind = "slider", tx = tx, tw = tw, id = item.id, min = item.min, max = item.max, step = item.step}
                            self:_apply_slider_from_cursor(cx, tx, tw, item.id, item.min, item.max, item.step)
                            return
                        end
                    elseif item.type == "color" and self._expanded_color_id == item.id then
                        local keys = {item.r, item.g, item.b}
                        local tx = list_x + (c.rgb_track_x or 52)
                        local tw = c.rgb_track_w or 382
                        if cx >= tx and cx <= (tx + tw) then
                            for ch = 1, 3 do
                                local ry = row_top + 82 + (ch - 1) * 28
                                if cy >= ry and cy <= (ry + 24) then
                                    self._drag_state = {kind = "rgb", tx = tx, tw = tw, id = keys[ch], preview_event = item.preview_event}
                                    if self:_apply_slider_from_cursor(cx, tx, tw, keys[ch], 0, 255, 1) and item.preview_event then
                                        Preview.trigger_event(item.preview_event, false, {keep_streak = true, bypass_filter = true})
                                    end
                                    return
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

HitKillSoundsSettingsView._handle_input = function(self, input_service)
    if not input_service then
        return
    end
    if input_service:get("back") then
        if self._modal_kind then
            self:_close_modal()
        elseif self._calibration_mode then
            self:_toggle_calibration(false)
        else
            Managers.ui:close_view(self.view_name)
        end
        return
    end

    if not self._modal_kind and Keyboard and Keyboard.pressed and Keyboard.button_index then
        local r_idx = Keyboard.button_index("r")
        local f_idx = Keyboard.button_index("f")
        if r_idx and Keyboard.pressed(r_idx) then
            Preview.trigger_event(self:_pick_smart_event(), true, {})
        elseif f_idx and Keyboard.pressed(f_idx) then
            self:_toggle_calibration(nil)
        end
    end
end

HitKillSoundsSettingsView.update = function(self, dt, t, input_service)
    local step_dt = math.min(math.max(tonumber(dt) or 0, 0), 0.05)

    if self._modal_just_opened and not (input_service and input_service:get("left_pressed")) then
        self._modal_just_opened = false
    end

    -- Note: BaseView.update invokes self:_handle_input(input_service, dt, t) once per frame.
    self:_handle_dragging_and_scroll(input_service)

    -- Update hovered inspector
    if not self._calibration_mode and not self._modal_kind then
        local hovered = nil
        for i = 1, #self._list_rows do
            local entry = self._list_rows[i]
            if entry.visible and entry.item and entry.widget.content.row_hotspot and entry.widget.content.row_hotspot.is_hover then
                hovered = entry.item
                break
            end
        end
        if hovered and hovered ~= self._hovered_item then
            self:_refresh_inspector(hovered)
        end
    end

    -- Auto-loop demo (paused on "fonts" tab so HUD icons never cover the font preview card)
    if self._auto_loop and not self._modal_kind and self._active_tab ~= "fonts" then
        self._loop_acc = self._loop_acc + step_dt
        if self._loop_acc >= 1.45 then
            self._loop_acc = 0
            local cycle = (self._active_tab == "hitmarker") and HM_LOOP_CYCLE or LOOP_CYCLE
            local ev = cycle[((self._loop_idx - 1) % #cycle) + 1]
            self._loop_idx = self._loop_idx + 1
            Preview.trigger_event(ev, false, {bypass_filter = true})
        end
    end

    -- Update streak label
    local streak = Preview.get_display_streak(self._active_tab, self._icon_subtab)
    if get_setting("killstreak_enabled") == false then
        self._widgets_by_name.right_toolbar_bg.content.streak_label = loc("ui_streak_off")
    else
        self._widgets_by_name.right_toolbar_bg.content.streak_label = HKS:localize("ui_streak_active", tostring(streak))
    end

    -- Sync scrollbar thumb
    local sb = self._widgets_by_name.settings_scrollbar
    if self._scroll_max > 0 then
        local thumb_h = math.max(36, math.floor(self._list_height * (self._list_height / math.max(self._content_height, 1))))
        local travel = math.max(0, self._list_height - thumb_h)
        sb.style.thumb.size[2] = thumb_h
        sb.style.thumb.offset[2] = math.floor((self._scroll_y / self._scroll_max) * travel + 0.5)
    else
        sb.style.thumb.size[2] = self._list_height
        sb.style.thumb.offset[2] = 0
    end

    -- Hot-refresh custom font preview card when async .slug font finishes loading
    local fb = HKS.HitKillSoundsFontBackend
    if fb and fb.get_revision and fb.get_revision() ~= self._font_preview_rev then
        self:_refresh_font_preview_card()
        if self._active_tab == "fonts" then
            self:_refresh_list_values()
        end
    end

    -- Update the 6 REAL HUD preview instances
    local null_input = input_service and input_service:null_service()
    if Preview.update(step_dt, t, self._ui_renderer, self._render_settings, null_input, self._last_draw_layer) then
        self:_refresh_list_values()
    end

    return HitKillSoundsSettingsView.super.update(self, dt, t, input_service)
end

HitKillSoundsSettingsView._draw_panel_widgets = function(self, ui_renderer)
    local w = self._widgets_by_name
    if self._calibration_mode then
        if self._show_crosshair then
            UIWidget.draw(w.stage_crosshair, ui_renderer)
        end
        UIWidget.draw(w.calib_dock, ui_renderer)
        for i = 1, 6 do
            UIWidget.draw(w["calib_target_" .. i], ui_renderer)
        end
        UIWidget.draw(w.calib_trig_hit, ui_renderer)
        UIWidget.draw(w.calib_trig_kill, ui_renderer)
        UIWidget.draw(w.calib_trig_boss, ui_renderer)
        UIWidget.draw(w.calib_exit_btn, ui_renderer)
        for i = 1, 4 do
            if self._calib_sliders[i] and self._calib_sliders[i].spec then
                UIWidget.draw(self._calib_sliders[i].widget, ui_renderer)
            end
        end
        return
    end

    -- 1. Center stage backdrop & crosshair (or Custom Font Preview Card on tab 08)
    UIWidget.draw(w.stage_backdrop, ui_renderer)
    if self._active_tab == "fonts" then
        UIWidget.draw(w.font_preview_card, ui_renderer)
        for i = 1, 3 do
            UIWidget.draw(w["font_prev_btn_" .. i], ui_renderer)
        end
    elseif self._show_crosshair then
        UIWidget.draw(w.stage_crosshair, ui_renderer)
    end

    -- 2. Top & bottom bars
    UIWidget.draw(w.top_bar, ui_renderer)
    UIWidget.draw(w.top_master_btn, ui_renderer)
    UIWidget.draw(w.top_presets_btn, ui_renderer)
    UIWidget.draw(w.top_reset_btn, ui_renderer)
    UIWidget.draw(w.top_close_btn, ui_renderer)
    UIWidget.draw(w.bottom_bar, ui_renderer)

    -- 3. Left nav
    UIWidget.draw(w.nav_panel, ui_renderer)
    for i = 1, #Schema.CATEGORIES do
        UIWidget.draw(w["nav_btn_" .. i], ui_renderer)
    end
    UIWidget.draw(w.nav_summary, ui_renderer)

    -- 4. Middle settings panel + header + subtabs + scrollbar (rows rendered in clipped viewport pass)
    UIWidget.draw(w.settings_panel, ui_renderer)
    UIWidget.draw(w.settings_header, ui_renderer)
    if Schema.get_category(self._active_tab).has_subtabs then
        UIWidget.draw(w.settings_subtab_bar, ui_renderer)
        for i = 1, 4 do
            UIWidget.draw(w["subtab_btn_" .. i], ui_renderer)
        end
    end
    if self._scroll_max > 0 then
        UIWidget.draw(w.settings_scrollbar, ui_renderer)
    end

    -- 5. Right simulator & inspector dock
    UIWidget.draw(w.right_panel, ui_renderer)
    UIWidget.draw(w.right_toolbar_bg, ui_renderer)
    UIWidget.draw(w.rt_btn_contrast, ui_renderer)
    UIWidget.draw(w.rt_btn_crosshair, ui_renderer)
    UIWidget.draw(w.rt_btn_calib, ui_renderer)
    UIWidget.draw(w.right_sim_box, ui_renderer)
    for i = 1, 6 do
        UIWidget.draw(w["sim_hit_" .. i], ui_renderer)
        UIWidget.draw(w["sim_kill_" .. i], ui_renderer)
    end
    UIWidget.draw(w.sim_smart_next, ui_renderer)
    UIWidget.draw(w.sim_auto_loop, ui_renderer)
    UIWidget.draw(w.sim_clear_vis, ui_renderer)
    UIWidget.draw(w.right_inspector, ui_renderer)
end

HitKillSoundsSettingsView._draw_list_rows = function(self, target_renderer, require_fully_inside)
    local vis_h = self._list_height
    local rows = self._list_rows
    for i = 1, #rows do
        if self._list_rows ~= rows then
            break
        end
        local entry = rows[i]
        local rel_y = entry.y - self._scroll_y
        local in_view
        if require_fully_inside then
            in_view = (rel_y >= -2) and (rel_y + entry.h <= vis_h + 2)
        else
            in_view = (rel_y + entry.h > 0) and (rel_y < vis_h)
        end
        entry.visible = in_view
        if in_view then
            entry.widget.offset[2] = rel_y
            UIWidget.draw(entry.widget, target_renderer)
        end
    end
end

HitKillSoundsSettingsView.draw = function(self, dt, t, input_service, layer)
    local ui_renderer = self._ui_renderer
    local ui_scenegraph = self._ui_scenegraph
    local render_settings = self._render_settings
    local null_input = input_service and input_service:null_service()

    if self._update_scenegraph then
        UIScenegraph.update_scenegraph(ui_scenegraph, self._render_scale)
        self._update_scenegraph = nil
    end
    self:_sync_screen_layout()

    render_settings.scale = self._render_scale
    render_settings.inverse_scale = 1 / math.max(self._render_scale, 0.001)
    local base_layer = layer or 1
    self._last_draw_layer = base_layer
    render_settings.start_layer = base_layer

    local rt = (not self._calibration_mode) and self._list_resource_renderer or nil
    if self._list_resource_renderer then
        UIRenderer.clear_render_pass_queue(ui_renderer)
        if rt then
            UIRenderer.add_render_pass(ui_renderer, 0, rt.base_render_pass, true, rt.render_target)
        end
        UIRenderer.add_render_pass(ui_renderer, 1, "to_screen", false)
    end

    -- Pass 1: Base panels & controls (block clicks when modal is open)
    local base_input = self._modal_kind and null_input or input_service
    UIRenderer.begin_pass(ui_renderer, ui_scenegraph, base_input, dt, render_settings)
    self:_draw_panel_widgets(ui_renderer)
    UIRenderer.end_pass(ui_renderer)

    -- Pass 1b: Clipped scrollable settings list viewport
    if not self._calibration_mode then
        local list_pos = UIScenegraph.world_position(ui_scenegraph, "settings_list_pivot")
        local list_x = list_pos and list_pos[1] or LAYOUT.LIST_X
        local list_y = list_pos and list_pos[2] or self._list_top
        local cx, cy = self._last_cursor_x, self._last_cursor_y
        local cursor_in_list = cx ~= nil and cy ~= nil
            and cx >= list_x and cx <= (list_x + LAYOUT.LIST_W)
            and cy >= list_y and cy <= (list_y + self._list_height)
        local list_input = (not self._modal_kind and cursor_in_list) and input_service or null_input

        if rt then
            UIRenderer.begin_pass(rt, ui_scenegraph, list_input, dt, render_settings)
            self:_draw_list_rows(rt, false)
            UIRenderer.end_pass(rt)

            if list_pos and Gui and Gui.bitmap and Vector3 and Color then
                local scale = self._render_scale or 1
                local gui_pos = Vector3(list_pos[1] * scale, list_pos[2] * scale, (list_pos[3] or 18) + base_layer)
                local gui_size = Vector3(LAYOUT.LIST_W * scale, self._list_height * scale, 0)
                Gui.bitmap(ui_renderer.gui, rt.render_target_material, "render_pass", "to_screen", gui_pos, gui_size, Color(255, 255, 255, 255))
            end
        else
            UIRenderer.begin_pass(ui_renderer, ui_scenegraph, list_input, dt, render_settings)
            self:_draw_list_rows(ui_renderer, true)
            UIRenderer.end_pass(ui_renderer)
        end
    end

    -- Pass 2: 6 REAL 1:1 Darktide HUD elements (skipped on Tab 08 normal view so HUD never obscures font card)
    if self._calibration_mode or self._active_tab ~= "fonts" then
        Preview.draw(dt, t, ui_renderer, render_settings, null_input, base_layer)
    end

    -- Pass 3: Active Modal Dialog (base_layer + 82..90, top-most)
    if self._modal_kind then
        local modal_input = self._modal_just_opened and null_input or input_service
        render_settings.start_layer = base_layer + 80
        UIRenderer.begin_pass(ui_renderer, ui_scenegraph, modal_input, dt, render_settings)
        UIWidget.draw(self._widgets_by_name.modal_backdrop, ui_renderer)
        if self._modal_kind == "reset_confirm" then
            UIWidget.draw(self._widgets_by_name.modal_confirm, ui_renderer)
        else
            UIWidget.draw(self._widgets_by_name.modal_window, ui_renderer)
            local mwidgets = self._modal_widgets
            for i = 1, #mwidgets do
                if not self._modal_kind or self._modal_widgets ~= mwidgets then
                    break
                end
                local mw = mwidgets[i]
                if mw then
                    UIWidget.draw(mw, ui_renderer)
                end
            end
        end
        UIRenderer.end_pass(ui_renderer)
    end
end

return HitKillSoundsSettingsView
