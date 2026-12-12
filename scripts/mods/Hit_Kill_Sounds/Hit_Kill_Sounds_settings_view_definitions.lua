-- luacheck: globals get_mod Managers require math tostring pcall type
local HKS = get_mod("Hit_Kill_Sounds")
local UIWorkspaceSettings = require("scripts/settings/ui/ui_workspace_settings")
local UIWidget = require("scripts/managers/ui/ui_widget")
local UISoundEvents = require("scripts/settings/ui/ui_sound_events")

local Defs = {}
local SPEAKER_ICON_MATERIAL = "content/ui/materials/hud/icons/speaker"
local SPEAKER_ICON_PACKAGE = "packages/ui/constant_elements/voice_chat/voice_chat"

local COLORS = {
    bg_shell = {232, 16, 20, 15},
    bg_panel = {225, 20, 25, 19},
    bg_bar = {240, 14, 18, 13},
    bg_row = {215, 26, 32, 25},
    bg_row_hover = {235, 44, 54, 41},
    bg_btn = {220, 28, 35, 27},
    bg_btn_hover = {240, 52, 64, 48},
    bg_selected = {215, 138, 104, 46},
    bg_selected_soft = {140, 167, 129, 64},
    bg_modal_dim = {185, 6, 8, 6},
    bg_modal = {248, 18, 22, 17},
    bg_stage_dark = {175, 10, 13, 10},
    bg_stage_light = {165, 92, 100, 90},
    bg_warn = {175, 78, 52, 14},

    frame = {255, 60, 78, 57},
    frame_hover = {255, 113, 126, 103},
    corner = {255, 121, 136, 109},
    corner_hover = {255, 169, 191, 153},
    gold = {255, 250, 189, 73},
    gold_dim = {255, 167, 129, 64},

    text_header = {255, 216, 229, 207},
    text_selected = {255, 255, 242, 230},
    text_body = {255, 169, 191, 153},
    text_sub = {255, 121, 136, 109},
    text_dim = {255, 98, 110, 92},
    text_gold = {255, 239, 193, 82},
    text_warn = {255, 255, 178, 48},
    dot_on = {255, 118, 201, 110},
    dot_off = {255, 86, 96, 80},
    track_bg = {230, 14, 18, 13},
    crosshair = {150, 216, 229, 207},
}

local LAYOUT = {
    LIST_W = 516,
    LIST_X = 224,
    LIST_TOP_NORMAL = 132,
    LIST_TOP_SUBTAB = 176,
    LIST_BOTTOM = 1002,
    SCROLLBAR_W = 10,
    ROW_GAP = 6,
    ROW_H_HEADER = 30,
    ROW_H_STANDARD = 46,
    ROW_H_COLOR_OPEN = 172,
    ROW_H_INFO = 56,
}

Defs.COLORS = COLORS
Defs.LAYOUT = LAYOUT

local speaker_icon_cached = false

local function is_speaker_icon_ready()
    if speaker_icon_cached then
        return true
    end
    local pm = Managers and Managers.package
    if pm and type(pm.has_loaded) == "function" then
        local ok, loaded = pcall(pm.has_loaded, pm, SPEAKER_ICON_PACKAGE)
        if ok and loaded == true then
            speaker_icon_cached = true
            return true
        end
    end
    return false
end

local function play_btn_bg_change(content, style)
    local hs = content.play_hotspot
    local target = (hs and hs.is_hover) and COLORS.bg_selected or COLORS.bg_selected_soft
    style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
end

local function play_icon_color_change(content, style)
    local hs = content.play_hotspot
    local target = (hs and hs.is_hover) and COLORS.text_selected or COLORS.gold
    style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
end

local function play_icon_visible()
    return is_speaker_icon_ready()
end

local function play_fallback_visible()
    return not is_speaker_icon_ready()
end

local function copy_color(c)
    return {c[1], c[2], c[3], c[4]}
end

local function make_text_style(font_size, color, align_h, align_v, ox, oy, oz, w, h)
    return {
        font_type = "proxima_nova_bold",
        font_size = font_size or 16,
        drop_shadow = true,
        text_horizontal_alignment = align_h or "left",
        text_vertical_alignment = align_v or "center",
        horizontal_alignment = "left",
        vertical_alignment = "top",
        text_color = copy_color(color or COLORS.text_header),
        offset = {ox or 0, oy or 0, oz or 2},
        size = w and h and {w, h} or nil,
    }
end

local function make_border_passes(w, h, z, border_color_fn)
    local bc = copy_color(COLORS.frame)
    local passes = {
        {
            pass_type = "rect",
            style_id = "border_top",
            style = {color = copy_color(bc), size = {w, 1}, offset = {0, 0, z}},
            change_function = border_color_fn,
        },
        {
            pass_type = "rect",
            style_id = "border_bottom",
            style = {color = copy_color(bc), size = {w, 1}, offset = {0, h - 1, z}},
            change_function = border_color_fn,
        },
        {
            pass_type = "rect",
            style_id = "border_left",
            style = {color = copy_color(bc), size = {1, h}, offset = {0, 0, z}},
            change_function = border_color_fn,
        },
        {
            pass_type = "rect",
            style_id = "border_right",
            style = {color = copy_color(bc), size = {1, h}, offset = {w - 1, 0, z}},
            change_function = border_color_fn,
        },
    }
    return passes
end

local function append_border(passes, w, h, z, color)
    local c = color or COLORS.frame
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(c), size = {w, 1}, offset = {0, 0, z}}}
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(c), size = {w, 1}, offset = {0, h - 1, z}}}
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(c), size = {1, h}, offset = {0, 0, z}}}
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(c), size = {1, h}, offset = {w - 1, 0, z}}}
end

local function button_bg_change(content, style)
    local hs = content.hotspot
    local target = COLORS.bg_btn
    if content.is_selected then
        target = COLORS.bg_selected
    elseif content.is_gold then
        target = (hs and hs.is_hover) and COLORS.bg_selected or COLORS.bg_selected_soft
    elseif hs and hs.is_hover then
        target = COLORS.bg_btn_hover
    end
    style.color[1] = target[1]
    style.color[2] = target[2]
    style.color[3] = target[3]
    style.color[4] = target[4]
end

local function button_border_change(content, style)
    local hs = content.hotspot
    local target = COLORS.frame
    if content.is_selected or content.is_gold then
        target = COLORS.gold
    elseif hs and hs.is_hover then
        target = COLORS.corner_hover
    end
    style.color[1] = target[1]
    style.color[2] = target[2]
    style.color[3] = target[3]
    style.color[4] = target[4]
end

local function button_text_change(content, style)
    local hs = content.hotspot
    local target = COLORS.text_body
    if content.is_selected or content.is_gold then
        target = COLORS.text_selected
    elseif hs and hs.is_hover then
        target = COLORS.text_header
    end
    style.text_color[1] = target[1]
    style.text_color[2] = target[2]
    style.text_color[3] = target[3]
    style.text_color[4] = target[4]
end

Defs.create_button_definition = function(scenegraph_id, w, h, label, is_gold, font_size)
    local passes = {
        {
            pass_type = "hotspot",
            content_id = "hotspot",
            content = {
                on_hover_sound = UISoundEvents.default_mouse_hover,
                on_pressed_sound = UISoundEvents.default_click,
            },
            style = {size = {w, h}, offset = {0, 0, 5}},
        },
        {
            pass_type = "rect",
            style_id = "bg",
            style = {color = copy_color(COLORS.bg_btn), size = {w, h}, offset = {0, 0, 1}},
            change_function = button_bg_change,
        },
        {
            pass_type = "text",
            value_id = "text",
            value = label or "",
            style_id = "text",
            style = make_text_style(font_size or 15, COLORS.text_body, "center", "center", 4, 0, 3, w - 8, h),
            change_function = button_text_change,
        },
    }
    local bp = make_border_passes(w, h, 2, button_border_change)
    for i = 1, #bp do
        passes[#passes + 1] = bp[i]
    end
    local def = UIWidget.create_definition(passes, scenegraph_id, {
        text = label or "",
        is_gold = is_gold == true,
        is_selected = false,
        size = {w, h},
    })
    return def
end

local function create_panel_definition(scenegraph_id, w, h, bg_color, border_color)
    local passes = {
        {
            pass_type = "rect",
            style_id = "bg",
            style = {color = copy_color(bg_color or COLORS.bg_panel), size = {w, h}, offset = {0, 0, 0}},
        },
    }
    append_border(passes, w, h, 1, border_color or COLORS.frame)
    return UIWidget.create_definition(passes, scenegraph_id)
end

local function create_nav_item_definition(scenegraph_id, w, h)
    local passes = {
        {
            pass_type = "hotspot",
            content_id = "hotspot",
            content = {
                on_hover_sound = UISoundEvents.default_mouse_hover,
                on_pressed_sound = UISoundEvents.default_click,
            },
            style = {size = {w, h}, offset = {0, 0, 5}},
        },
        {
            pass_type = "rect",
            style_id = "bg",
            style = {color = copy_color(COLORS.bg_row), size = {w, h}, offset = {0, 0, 1}},
            change_function = function(content, style)
                local target = content.is_selected and COLORS.bg_selected
                    or (content.hotspot.is_hover and COLORS.bg_row_hover or COLORS.bg_row)
                style.color[1] = target[1]
                style.color[2] = target[2]
                style.color[3] = target[3]
                style.color[4] = target[4]
            end,
        },
        {
            pass_type = "rect",
            style_id = "accent",
            style = {color = copy_color(COLORS.gold), size = {3, h}, offset = {0, 0, 2}},
            visibility_function = function(content)
                return content.is_selected == true
            end,
        },
        {
            pass_type = "text",
            value_id = "num_text",
            value = "01",
            style_id = "num_text",
            style = make_text_style(14, COLORS.text_sub, "left", "center", 10, 0, 3, 28, h),
            change_function = function(content, style)
                local target = content.is_selected and COLORS.gold or COLORS.text_sub
                style.text_color[1] = target[1]
                style.text_color[2] = target[2]
                style.text_color[3] = target[3]
                style.text_color[4] = target[4]
            end,
        },
        {
            pass_type = "text",
            value_id = "label_text",
            value = "",
            style_id = "label_text",
            style = make_text_style(15, COLORS.text_body, "left", "center", 36, 0, 3, w - 58, h),
            change_function = function(content, style)
                local target = content.is_selected and COLORS.text_selected
                    or (content.hotspot.is_hover and COLORS.text_header or COLORS.text_body)
                style.text_color[1] = target[1]
                style.text_color[2] = target[2]
                style.text_color[3] = target[3]
                style.text_color[4] = target[4]
            end,
        },
        {
            pass_type = "rect",
            style_id = "status_dot",
            style = {color = copy_color(COLORS.dot_on), size = {8, 8}, offset = {w - 18, math.floor((h - 8) * 0.5), 3}},
            change_function = function(content, style)
                local target = content.is_on and COLORS.dot_on or COLORS.dot_off
                style.color[1] = target[1]
                style.color[2] = target[2]
                style.color[3] = target[3]
                style.color[4] = target[4]
            end,
        },
    }
    local bp = make_border_passes(w, h, 2, button_border_change)
    for i = 1, #bp do
        passes[#passes + 1] = bp[i]
    end
    return UIWidget.create_definition(passes, scenegraph_id, {
        num_text = "01",
        label_text = "",
        is_selected = false,
        is_on = true,
    })
end

Defs.create_definitions = function()
    local sg = {
        screen = UIWorkspaceSettings.screen,

        -- Center 1:1 stage optional contrast backdrop (between x=754..1464)
        stage_backdrop = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {710, 968},
            position = {754, 58, 1},
        },
        stage_crosshair = {
            parent = "screen",
            horizontal_alignment = "center",
            vertical_alignment = "center",
            size = {44, 44},
            position = {0, 0, 4},
        },
        font_preview_card = {
            parent = "stage_backdrop",
            horizontal_alignment = "center",
            vertical_alignment = "center",
            size = {620, 560},
            position = {0, -10, 12},
        },

        -- Top Bar
        top_bar = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {1920, 58},
            position = {0, 0, 20},
        },
        top_master_btn = {
            parent = "top_bar",
            horizontal_alignment = "right",
            vertical_alignment = "center",
            size = {148, 36},
            position = {-492, 0, 2},
        },
        top_presets_btn = {
            parent = "top_bar",
            horizontal_alignment = "right",
            vertical_alignment = "center",
            size = {152, 36},
            position = {-332, 0, 2},
        },
        top_reset_btn = {
            parent = "top_bar",
            horizontal_alignment = "right",
            vertical_alignment = "center",
            size = {152, 36},
            position = {-172, 0, 2},
        },
        top_close_btn = {
            parent = "top_bar",
            horizontal_alignment = "right",
            vertical_alignment = "center",
            size = {140, 36},
            position = {-18, 0, 2},
        },

        -- Left Navigation Rail
        nav_panel = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {194, 954},
            position = {14, 66, 15},
        },
        nav_summary = {
            parent = "nav_panel",
            horizontal_alignment = "left",
            vertical_alignment = "bottom",
            size = {178, 178},
            position = {8, -10, 2},
        },

        -- Middle Settings Panel (x=214..754, w=540)
        settings_panel = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {540, 954},
            position = {214, 66, 15},
        },
        settings_header = {
            parent = "settings_panel",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {540, 56},
            position = {0, 0, 8},
        },
        settings_subtab_bar = {
            parent = "settings_panel",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {540, 44},
            position = {0, 56, 8},
        },
        settings_list_pivot = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {LAYOUT.LIST_W, 820},
            position = {LAYOUT.LIST_X, LAYOUT.LIST_TOP_NORMAL, 18},
        },
        settings_scrollbar = {
            parent = "settings_panel",
            horizontal_alignment = "right",
            vertical_alignment = "top",
            size = {LAYOUT.SCROLLBAR_W, 820},
            position = {-6, 66, 20},
        },
        settings_list_cover_top = {
            parent = "settings_panel",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {540, 62},
            position = {0, 0, 22},
        },
        settings_list_cover_bottom = {
            parent = "settings_panel",
            horizontal_alignment = "left",
            vertical_alignment = "bottom",
            size = {540, 16},
            position = {0, 0, 22},
        },

        -- Far-Right Simulator & Inspector Dock (anchored right for 16:9 / 21:9 / 16:10)
        right_panel = {
            parent = "screen",
            horizontal_alignment = "right",
            vertical_alignment = "top",
            size = {442, 954},
            position = {-14, 66, 15},
        },
        right_toolbar_bg = {
            parent = "right_panel",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {422, 118},
            position = {10, 10, 2},
        },
        right_sim_box = {
            parent = "right_panel",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {422, 348},
            position = {10, 138, 2},
        },
        right_inspector = {
            parent = "right_panel",
            horizontal_alignment = "left",
            vertical_alignment = "bottom",
            size = {422, 360},
            position = {10, -10, 2},
        },

        -- Bottom Input Legend Bar
        bottom_bar = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "bottom",
            size = {1920, 50},
            position = {0, 0, 20},
        },

        -- Fullscreen Calibration Dock (bottom strip when F pressed)
        calib_dock = {
            parent = "screen",
            horizontal_alignment = "center",
            vertical_alignment = "bottom",
            size = {1380, 156},
            position = {0, -16, 20},
        },

        -- Modal Overlay (drawn in Pass 3 at layer + 80, strictly above real HUD preview layer + 51..56)
        modal_backdrop = {
            parent = "screen",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {1920, 1080},
            position = {0, 0, 2},
        },
        modal_window = {
            parent = "screen",
            horizontal_alignment = "center",
            vertical_alignment = "center",
            size = {960, 740},
            position = {0, 0, 6},
        },
        modal_confirm = {
            parent = "screen",
            horizontal_alignment = "center",
            vertical_alignment = "center",
            size = {560, 240},
            position = {0, 0, 6},
        },
    }

    -- Add 8 nav button nodes
    for i = 1, 8 do
        sg["nav_btn_" .. i] = {
            parent = "nav_panel",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {178, 46},
            position = {8, 38 + (i - 1) * 52, 2},
        }
    end

    -- Font preview target switch buttons inside font_preview_card
    for i = 1, 3 do
        sg["font_prev_btn_" .. i] = {
            parent = "font_preview_card",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {184, 34},
            position = {20 + (i - 1) * 198, 56, 3},
        }
    end

    -- Add 4 icon subtab button nodes
    for i = 1, 4 do
        sg["subtab_btn_" .. i] = {
            parent = "settings_subtab_bar",
            horizontal_alignment = "left",
            vertical_alignment = "center",
            size = {124, 32},
            position = {10 + (i - 1) * 130, 0, 2},
        }
    end

    -- Right toolbar buttons (2 rows of 2)
    sg.rt_btn_contrast = {parent = "right_toolbar_bg", horizontal_alignment = "left", vertical_alignment = "top", size = {196, 32}, position = {10, 40, 2}}
    sg.rt_btn_crosshair = {parent = "right_toolbar_bg", horizontal_alignment = "right", vertical_alignment = "top", size = {196, 32}, position = {-10, 40, 2}}
    sg.rt_btn_calib = {parent = "right_toolbar_bg", horizontal_alignment = "left", vertical_alignment = "top", size = {402, 34}, position = {10, 78, 2}}

    -- Right simulator trigger buttons (6 hit + 6 kill + 2 loop/next)
    for i = 1, 6 do
        local col = (i - 1) % 3
        local row = math.floor((i - 1) / 3)
        sg["sim_hit_" .. i] = {
            parent = "right_sim_box",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {128, 36},
            position = {10 + col * 136, 36 + row * 42, 2},
        }
        sg["sim_kill_" .. i] = {
            parent = "right_sim_box",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {128, 36},
            position = {10 + col * 136, 158 + row * 42, 2},
        }
    end
    sg.sim_smart_next = {parent = "right_sim_box", horizontal_alignment = "left", vertical_alignment = "top", size = {196, 38}, position = {10, 254, 2}}
    sg.sim_auto_loop = {parent = "right_sim_box", horizontal_alignment = "right", vertical_alignment = "top", size = {196, 38}, position = {-10, 254, 2}}
    sg.sim_clear_vis = {parent = "right_sim_box", horizontal_alignment = "left", vertical_alignment = "top", size = {402, 34}, position = {10, 300, 2}}

    -- Calibration dock buttons
    for i = 1, 6 do
        sg["calib_target_" .. i] = {
            parent = "calib_dock",
            horizontal_alignment = "left",
            vertical_alignment = "top",
            size = {96, 30},
            position = {16 + (i - 1) * 102, 12, 3},
        }
    end
    sg.calib_trig_hit = {parent = "calib_dock", horizontal_alignment = "right", vertical_alignment = "top", size = {132, 30}, position = {-456, 12, 3}}
    sg.calib_trig_kill = {parent = "calib_dock", horizontal_alignment = "right", vertical_alignment = "top", size = {132, 30}, position = {-316, 12, 3}}
    sg.calib_trig_boss = {parent = "calib_dock", horizontal_alignment = "right", vertical_alignment = "top", size = {132, 30}, position = {-176, 12, 3}}
    sg.calib_exit_btn = {parent = "calib_dock", horizontal_alignment = "right", vertical_alignment = "top", size = {152, 30}, position = {-16, 12, 3}}
    for i = 1, 4 do
        sg["calib_slider_" .. i] = {
            parent = "calib_dock",
            horizontal_alignment = "left",
            vertical_alignment = "bottom",
            size = {326, 88},
            position = {16 + (i - 1) * 340, -14, 3},
        }
    end

    -- Static widgets
    local widgets = {}

    -- Stage backdrop (transparent / dark / light)
    widgets.stage_backdrop = UIWidget.create_definition({
        {
            pass_type = "rect",
            style_id = "bg",
            style = {color = {0, 10, 13, 10}, size = {710, 968}, offset = {0, 0, 0}},
        },
        {
            pass_type = "text",
            value_id = "stage_hint",
            value = "",
            style_id = "stage_hint",
            style = make_text_style(13, COLORS.text_sub, "center", "top", 0, 10, 2, 710, 24),
        },
    }, "stage_backdrop")

    -- Center crosshair reference (1:1 at 960, 540)
    widgets.stage_crosshair = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.crosshair), size = {14, 2}, offset = {0, 21, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.crosshair), size = {14, 2}, offset = {30, 21, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.crosshair), size = {2, 14}, offset = {21, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.crosshair), size = {2, 14}, offset = {21, 30, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.gold), size = {4, 4}, offset = {20, 20, 2}}},
    }, "stage_crosshair")

    -- Custom font preview card (shown only on tab 08 "fonts"; chrome stays native font, sample uses custom font)
    local font_card_passes = {
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_modal), size = {620, 560}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {620, 48}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.gold), size = {4, 26}, offset = {16, 11, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {580, 1}, offset = {20, 102, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {580, 1}, offset = {20, 444, 1}}},
        {
            pass_type = "text",
            value_id = "card_title",
            value = "",
            style = make_text_style(16, COLORS.text_header, "left", "center", 28, 8, 2, 560, 32),
        },
        {
            pass_type = "text",
            value_id = "active_meta",
            value = "",
            style = make_text_style(13, COLORS.text_gold, "left", "center", 20, 108, 2, 580, 24),
        },
        {
            pass_type = "text",
            style_id = "sample_body",
            value_id = "sample_body",
            value = "",
            style = {
                font_type = "proxima_nova_bold",
                font_size = 24,
                line_spacing = 1.32,
                character_spacing = 0,
                drop_shadow = true,
                text_horizontal_alignment = "center",
                text_vertical_alignment = "center",
                horizontal_alignment = "left",
                vertical_alignment = "top",
                text_color = {255, 240, 246, 250},
                offset = {24, 140, 2},
                size = {572, 294},
            },
        },
        {
            pass_type = "text",
            style_id = "sample_numbers",
            value_id = "sample_numbers",
            value = "+100   +250   1,250",
            style = {
                font_type = "proxima_nova_bold",
                font_size = 38,
                line_spacing = 1.1,
                character_spacing = 0,
                drop_shadow = true,
                text_horizontal_alignment = "center",
                text_vertical_alignment = "center",
                horizontal_alignment = "left",
                vertical_alignment = "top",
                text_color = {255, 250, 189, 73},
                offset = {24, 456, 2},
                size = {572, 64},
            },
        },
        {
            pass_type = "text",
            value_id = "card_footer",
            value = "",
            style = make_text_style(12, COLORS.text_sub, "center", "center", 20, 526, 2, 580, 24),
        },
    }
    append_border(font_card_passes, 620, 560, 2, COLORS.gold_dim)
    widgets.font_preview_card = UIWidget.create_definition(font_card_passes, "font_preview_card")
    for i = 1, 3 do
        widgets["font_prev_btn_" .. i] = Defs.create_button_definition("font_prev_btn_" .. i, 184, 34, "", false, 14)
    end

    -- Top Bar
    widgets.top_bar = UIWidget.create_definition({
        {pass_type = "rect", style_id = "bg", style = {color = copy_color(COLORS.bg_bar), size = {1920, 58}, offset = {0, 0, 0}}},
        {pass_type = "rect", style_id = "border", style = {color = copy_color(COLORS.frame), size = {1920, 1}, offset = {0, 57, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.gold), size = {4, 34}, offset = {18, 12, 2}}},
        {
            pass_type = "text",
            value_id = "title_text",
            value = "HIT / KILL SOUNDS",
            style_id = "title_text",
            style = make_text_style(22, COLORS.text_header, "left", "center", 32, 4, 2, 232, 28),
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 16}, offset = {270, 10, 2}}},
        {
            pass_type = "text",
            value_id = "meta_text",
            value = "",
            style_id = "meta_text",
            style = make_text_style(14, COLORS.text_gold, "left", "center", 282, 6, 2, 480, 24),
        },
        {
            pass_type = "text",
            value_id = "subtitle_text",
            value = "",
            style_id = "subtitle_text",
            style = make_text_style(13, COLORS.text_sub, "left", "center", 32, 32, 2, 720, 22),
        },
    }, "top_bar")

    widgets.top_master_btn = Defs.create_button_definition("top_master_btn", 148, 36, "", false, 14)
    widgets.top_presets_btn = Defs.create_button_definition("top_presets_btn", 152, 36, "", true, 14)
    widgets.top_reset_btn = Defs.create_button_definition("top_reset_btn", 152, 36, "", false, 14)
    widgets.top_close_btn = Defs.create_button_definition("top_close_btn", 140, 36, "", false, 14)

    -- Left Nav Panel & Summary
    widgets.nav_panel = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_panel), size = {194, 954}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {194, 1}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {194, 1}, offset = {0, 953, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 954}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 954}, offset = {193, 0, 1}}},
        {
            pass_type = "text",
            value_id = "nav_title",
            value = "",
            style = make_text_style(13, COLORS.text_sub, "left", "center", 12, 8, 2, 170, 24),
        },
    }, "nav_panel")

    for i = 1, 8 do
        widgets["nav_btn_" .. i] = create_nav_item_definition("nav_btn_" .. i, 178, 46)
    end

    widgets.nav_summary = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {178, 178}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {178, 1}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {178, 1}, offset = {0, 177, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 178}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 178}, offset = {177, 0, 1}}},
        {
            pass_type = "text",
            value_id = "sum_title",
            value = "",
            style = make_text_style(13, COLORS.text_gold, "left", "top", 10, 8, 2, 158, 22),
        },
        {
            pass_type = "text",
            value_id = "sum_body",
            value = "",
            style = make_text_style(13, COLORS.text_body, "left", "top", 10, 34, 2, 158, 136),
        },
    }, "nav_summary")

    -- Middle Settings Panel + Header + Subtabs + Scrollbar
    widgets.settings_panel = create_panel_definition("settings_panel", 540, 954, COLORS.bg_panel, COLORS.frame)
    widgets.settings_header = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {540, 56}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {540, 1}, offset = {0, 55, 1}}},
        {
            pass_type = "text",
            value_id = "cat_title",
            value = "",
            style = make_text_style(19, COLORS.text_header, "left", "top", 14, 8, 2, 512, 26),
        },
        {
            pass_type = "text",
            value_id = "cat_sub",
            value = "",
            style = make_text_style(13, COLORS.text_sub, "left", "top", 14, 34, 2, 512, 20),
        },
    }, "settings_header")

    widgets.settings_subtab_bar = create_panel_definition("settings_subtab_bar", 540, 44, COLORS.bg_bar, COLORS.frame)
    for i = 1, 4 do
        widgets["subtab_btn_" .. i] = Defs.create_button_definition("subtab_btn_" .. i, 124, 32, "", false, 14)
    end

    widgets.settings_scrollbar = UIWidget.create_definition({
        {pass_type = "rect", style_id = "track", style = {color = copy_color(COLORS.track_bg), size = {LAYOUT.SCROLLBAR_W, 820}, offset = {0, 0, 1}}},
        {pass_type = "rect", style_id = "thumb", style = {color = copy_color(COLORS.corner), size = {LAYOUT.SCROLLBAR_W, 80}, offset = {0, 0, 2}}},
        {
            pass_type = "hotspot",
            content_id = "hotspot",
            style_id = "hotspot",
            style = {size = {LAYOUT.SCROLLBAR_W + 8, 820}, offset = {-4, 0, 3}},
        },
    }, "settings_scrollbar")

    -- Right Panel + Toolbar + Simulator + Inspector
    widgets.right_panel = create_panel_definition("right_panel", 442, 954, COLORS.bg_panel, COLORS.frame)
    widgets.right_toolbar_bg = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {422, 118}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {422, 1}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {422, 1}, offset = {0, 117, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 118}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 118}, offset = {421, 0, 1}}},
        {
            pass_type = "text",
            value_id = "stage_label",
            value = "",
            style = make_text_style(14, COLORS.text_gold, "left", "center", 12, 8, 2, 240, 26),
        },
        {
            pass_type = "text",
            value_id = "streak_label",
            value = "",
            style = make_text_style(14, COLORS.gold, "right", "center", 252, 8, 2, 158, 26),
        },
    }, "right_toolbar_bg")

    widgets.rt_btn_contrast = Defs.create_button_definition("rt_btn_contrast", 196, 32, "", false, 13)
    widgets.rt_btn_crosshair = Defs.create_button_definition("rt_btn_crosshair", 196, 32, "", false, 13)
    widgets.rt_btn_calib = Defs.create_button_definition("rt_btn_calib", 402, 34, "", true, 14)

    widgets.right_sim_box = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {422, 348}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {422, 1}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {422, 1}, offset = {0, 347, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 348}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 348}, offset = {421, 0, 1}}},
        {
            pass_type = "text",
            value_id = "hit_group_label",
            value = "",
            style = make_text_style(13, COLORS.text_sub, "left", "center", 12, 8, 2, 398, 22),
        },
        {
            pass_type = "text",
            value_id = "kill_group_label",
            value = "",
            style = make_text_style(13, COLORS.text_gold, "left", "center", 12, 130, 2, 398, 22),
        },
    }, "right_sim_box")

    for i = 1, 6 do
        widgets["sim_hit_" .. i] = Defs.create_button_definition("sim_hit_" .. i, 128, 36, "", false, 13)
        widgets["sim_kill_" .. i] = Defs.create_button_definition("sim_kill_" .. i, 128, 36, "", i <= 5, 13)
    end
    widgets.sim_smart_next = Defs.create_button_definition("sim_smart_next", 196, 38, "", false, 14)
    widgets.sim_auto_loop = Defs.create_button_definition("sim_auto_loop", 196, 38, "", false, 14)
    widgets.sim_clear_vis = Defs.create_button_definition("sim_clear_vis", 402, 34, "", false, 13)

    -- Inspector card
    widgets.right_inspector = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {422, 360}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {422, 1}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {422, 1}, offset = {0, 359, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 360}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 360}, offset = {421, 0, 1}}},
        {
            pass_type = "text",
            value_id = "insp_title",
            value = "",
            style = make_text_style(16, COLORS.text_header, "left", "top", 12, 12, 2, 398, 28),
        },
        {
            pass_type = "text",
            value_id = "insp_id",
            value = "",
            style = make_text_style(12, COLORS.text_sub, "left", "top", 12, 40, 2, 398, 20),
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {398, 1}, offset = {12, 64, 1}}},
        {
            pass_type = "text",
            value_id = "insp_desc",
            value = "",
            style = make_text_style(14, COLORS.text_body, "left", "top", 12, 74, 2, 398, 210),
        },
        {
            pass_type = "text",
            value_id = "insp_meta",
            value = "",
            style = make_text_style(13, COLORS.text_gold, "left", "bottom", 12, 296, 2, 398, 52),
        },
    }, "right_inspector")

    -- Bottom Legend Bar
    widgets.bottom_bar = UIWidget.create_definition({
        {pass_type = "rect", style_id = "bg", style = {color = copy_color(COLORS.bg_bar), size = {1920, 50}, offset = {0, 0, 0}}},
        {pass_type = "rect", style_id = "border", style = {color = copy_color(COLORS.frame), size = {1920, 1}, offset = {0, 0, 1}}},
        {
            pass_type = "text",
            value_id = "legend_text",
            value = "",
            style = make_text_style(14, COLORS.text_body, "left", "center", 20, 0, 2, 1320, 50),
        },
        {
            pass_type = "text",
            value_id = "sync_text",
            value = "",
            style_id = "sync_text",
            style = make_text_style(14, COLORS.dot_on, "right", "center", 1360, 0, 2, 540, 50),
        },
    }, "bottom_bar")

    -- Calibration Dock
    widgets.calib_dock = create_panel_definition("calib_dock", 1380, 156, COLORS.bg_modal, COLORS.gold)
    for i = 1, 6 do
        widgets["calib_target_" .. i] = Defs.create_button_definition("calib_target_" .. i, 96, 30, "", false, 13)
    end
    widgets.calib_trig_hit = Defs.create_button_definition("calib_trig_hit", 132, 30, "", false, 13)
    widgets.calib_trig_kill = Defs.create_button_definition("calib_trig_kill", 132, 30, "", true, 13)
    widgets.calib_trig_boss = Defs.create_button_definition("calib_trig_boss", 132, 30, "", true, 13)
    widgets.calib_exit_btn = Defs.create_button_definition("calib_exit_btn", 152, 30, "", false, 13)

    -- Modal Backdrop (resized dynamically to resolved screen bounds for 21:9 / 16:10)
    widgets.modal_backdrop = UIWidget.create_definition({
        {pass_type = "rect", style_id = "bg", style = {color = copy_color(COLORS.bg_modal_dim), size = {1920, 1080}, offset = {0, 0, 0}}},
        {pass_type = "hotspot", content_id = "hotspot", style_id = "hotspot", style = {size = {1920, 1080}, offset = {0, 0, 1}}},
    }, "modal_backdrop")

    -- Modal Window Frame (Audio Picker / Presets)
    widgets.modal_window = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_modal), size = {960, 740}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.gold), size = {960, 2}, offset = {0, 0, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {960, 1}, offset = {0, 739, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 740}, offset = {0, 0, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 740}, offset = {959, 0, 2}}},
        {
            pass_type = "text",
            value_id = "modal_title",
            value = "",
            style = make_text_style(20, COLORS.text_gold, "left", "center", 20, 10, 3, 760, 36),
        },
        {
            pass_type = "text",
            value_id = "modal_tip",
            value = "",
            style = make_text_style(13, COLORS.text_sub, "left", "center", 20, 48, 3, 920, 24),
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {920, 1}, offset = {20, 78, 2}}},
        {
            pass_type = "hotspot",
            content_id = "close_hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {112, 32}, offset = {828, 14, 5}},
        },
        {
            pass_type = "rect",
            style = {color = copy_color(COLORS.bg_btn), size = {112, 32}, offset = {828, 14, 3}},
        },
        {
            pass_type = "text",
            value_id = "close_text",
            value = "✕",
            style = make_text_style(14, COLORS.text_header, "center", "center", 828, 14, 4, 112, 32),
        },
    }, "modal_window")

    -- Modal Confirm Frame (Reset Category)
    widgets.modal_confirm = UIWidget.create_definition({
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_modal), size = {560, 240}, offset = {0, 0, 0}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.gold), size = {560, 2}, offset = {0, 0, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {560, 1}, offset = {0, 239, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 240}, offset = {0, 0, 2}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {1, 240}, offset = {559, 0, 2}}},
        {
            pass_type = "text",
            value_id = "title",
            value = "",
            style = make_text_style(19, COLORS.text_gold, "left", "center", 20, 14, 3, 520, 32),
        },
        {
            pass_type = "text",
            value_id = "desc",
            value = "",
            style = make_text_style(15, COLORS.text_header, "left", "top", 20, 62, 3, 520, 96),
        },
        {
            pass_type = "hotspot",
            content_id = "cancel_hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {140, 38}, offset = {244, 180, 5}},
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_btn), size = {140, 38}, offset = {244, 180, 3}}},
        {
            pass_type = "text",
            value_id = "cancel_text",
            value = "",
            style = make_text_style(15, COLORS.text_body, "center", "center", 244, 180, 4, 140, 38),
        },
        {
            pass_type = "hotspot",
            content_id = "ok_hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {146, 38}, offset = {394, 180, 5}},
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_selected), size = {146, 38}, offset = {394, 180, 3}}},
        {
            pass_type = "text",
            value_id = "ok_text",
            value = "",
            style = make_text_style(15, COLORS.text_selected, "center", "center", 394, 180, 4, 146, 38),
        },
    }, "modal_confirm")

    return {
        scenegraph_definition = sg,
        widget_definitions = widgets,
    }
end

-- Dynamic row widget factories (called by HitKillSoundsSettingsView)
Defs.create_section_header_def = function(w, h)
    return UIWidget.create_definition({
        {pass_type = "text", value_id = "title", value = "", style = make_text_style(14, COLORS.text_gold, "left", "center", 4, 0, 2, w - 8, h - 2)},
        {pass_type = "rect", style = {color = copy_color(COLORS.frame), size = {w, 1}, offset = {0, h - 1, 1}}},
    }, "settings_list_pivot")
end

Defs.create_dep_banner_def = function(w, h)
    local passes = {
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_warn), size = {w, h}, offset = {0, 0, 1}}},
        {pass_type = "text", value_id = "text", value = "", style = make_text_style(13, COLORS.text_warn, "left", "center", 10, 0, 2, w - 134, h)},
        {
            pass_type = "hotspot",
            content_id = "btn_hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {114, 28}, offset = {w - 122, math.floor((h - 28) * 0.5), 5}},
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_selected), size = {114, 28}, offset = {w - 122, math.floor((h - 28) * 0.5), 2}}},
        {pass_type = "text", value_id = "btn_text", value = "", style = make_text_style(13, COLORS.text_selected, "center", "center", w - 122, math.floor((h - 28) * 0.5), 3, 114, 28)},
    }
    append_border(passes, w, h, 2, COLORS.text_warn)
    return UIWidget.create_definition(passes, "settings_list_pivot")
end

local function base_row_passes(w, h)
    local passes = {
        {pass_type = "hotspot", content_id = "row_hotspot", style = {size = {w, h}, offset = {0, 0, 1}}},
        {
            pass_type = "rect",
            style_id = "bg",
            style = {color = copy_color(COLORS.bg_row), size = {w, h}, offset = {0, 0, 1}},
            change_function = function(content, style)
                local target = content.row_hotspot.is_hover and COLORS.bg_row_hover or COLORS.bg_row
                style.color[1] = content.dimmed and 140 or target[1]
                style.color[2] = target[2]
                style.color[3] = target[3]
                style.color[4] = target[4]
            end,
        },
        {
            pass_type = "text",
            value_id = "label",
            value = "",
            style_id = "label",
            style = make_text_style(14, COLORS.text_header, "left", "center", 12, 0, 3, 224, h),
            change_function = function(content, style)
                local target = content.dimmed and COLORS.text_dim or COLORS.text_header
                style.text_color[1] = target[1]
                style.text_color[2] = target[2]
                style.text_color[3] = target[3]
                style.text_color[4] = target[4]
            end,
        },
    }
    append_border(passes, w, h, 2, COLORS.frame)
    return passes
end

Defs.create_toggle_row_def = function(w, h)
    local passes = base_row_passes(w, h)
    local bw, bh = 72, 28
    local y0 = math.floor((h - bh) * 0.5)
    local x_on = w - bw * 2 - 12
    local x_off = w - bw - 10
    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "on_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {bw, bh}, offset = {x_on, y0, 6}},
    }
    passes[#passes + 1] = {
        pass_type = "rect", style_id = "on_bg",
        style = {color = copy_color(COLORS.bg_btn), size = {bw, bh}, offset = {x_on, y0, 3}},
        change_function = function(content, style)
            local target = content.val and COLORS.bg_selected or (content.on_hotspot.is_hover and COLORS.bg_btn_hover or COLORS.bg_btn)
            style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
        end,
    }
    passes[#passes + 1] = {
        pass_type = "text", value_id = "on_text", value = "ON",
        style = make_text_style(13, COLORS.text_header, "center", "center", x_on, y0, 4, bw, bh),
    }
    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "off_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {bw, bh}, offset = {x_off, y0, 6}},
    }
    passes[#passes + 1] = {
        pass_type = "rect", style_id = "off_bg",
        style = {color = copy_color(COLORS.bg_btn), size = {bw, bh}, offset = {x_off, y0, 3}},
        change_function = function(content, style)
            local target = (not content.val) and COLORS.bg_selected or (content.off_hotspot.is_hover and COLORS.bg_btn_hover or COLORS.bg_btn)
            style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
        end,
    }
    passes[#passes + 1] = {
        pass_type = "text", value_id = "off_text", value = "OFF",
        style = make_text_style(13, COLORS.text_header, "center", "center", x_off, y0, 4, bw, bh),
    }
    return UIWidget.create_definition(passes, "settings_list_pivot")
end

Defs.create_slider_row_def = function(w, h)
    local passes = base_row_passes(w, h)
    local track_w = 152
    local track_h = 8
    local track_x = w - track_w - 86
    local track_y = math.floor((h - track_h) * 0.5)
    local btn_y = math.floor((h - 26) * 0.5)

    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "dec_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {24, 26}, offset = {track_x - 30, btn_y, 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_btn), size = {24, 26}, offset = {track_x - 30, btn_y, 3}}}
    passes[#passes + 1] = {pass_type = "text", value = "-", style = make_text_style(16, COLORS.text_header, "center", "center", track_x - 30, btn_y, 4, 24, 26)}

    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "track_hotspot",
        style = {size = {track_w, 28}, offset = {track_x, math.floor((h - 28) * 0.5), 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.track_bg), size = {track_w, track_h}, offset = {track_x, track_y, 3}}}
    passes[#passes + 1] = {
        pass_type = "rect", style_id = "fill",
        style = {color = copy_color(COLORS.gold), size = {track_w, track_h}, offset = {track_x, track_y, 4}},
        change_function = function(content, style)
            style.size[1] = math.max(0, math.min(track_w, math.floor((content.ratio or 0) * track_w + 0.5)))
        end,
    }
    passes[#passes + 1] = {
        pass_type = "rect", style_id = "thumb",
        style = {color = copy_color(COLORS.text_selected), size = {8, 18}, offset = {track_x, math.floor((h - 18) * 0.5), 5}},
        change_function = function(content, style)
            style.offset[1] = track_x + math.floor((content.ratio or 0) * (track_w - 8) + 0.5)
        end,
    }

    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "inc_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {24, 26}, offset = {track_x + track_w + 6, btn_y, 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_btn), size = {24, 26}, offset = {track_x + track_w + 6, btn_y, 3}}}
    passes[#passes + 1] = {pass_type = "text", value = "+", style = make_text_style(16, COLORS.text_header, "center", "center", track_x + track_w + 6, btn_y, 4, 24, 26)}

    passes[#passes + 1] = {
        pass_type = "text", value_id = "val_text", value = "",
        style = make_text_style(14, COLORS.text_gold, "right", "center", w - 54, 0, 4, 46, h),
    }
    return UIWidget.create_definition(passes, "settings_list_pivot", {
        ratio = 0,
        track_x = track_x,
        track_w = track_w,
    })
end

Defs.create_cycle_row_def = function(w, h)
    local passes = base_row_passes(w, h)
    local bw = 248
    local bh = 28
    local x0 = w - bw - 10
    local y0 = math.floor((h - bh) * 0.5)
    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "prev_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {28, bh}, offset = {x0, y0, 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_btn), size = {28, bh}, offset = {x0, y0, 3}}}
    passes[#passes + 1] = {pass_type = "text", value = "<", style = make_text_style(15, COLORS.gold, "center", "center", x0, y0, 4, 28, bh)}

    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "next_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {bw - 28, bh}, offset = {x0 + 28, y0, 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {bw - 56, bh}, offset = {x0 + 28, y0, 3}}}
    passes[#passes + 1] = {pass_type = "text", value_id = "val_text", value = "", style = make_text_style(13, COLORS.text_selected, "center", "center", x0 + 30, y0, 4, bw - 60, bh)}

    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_btn), size = {28, bh}, offset = {x0 + bw - 28, y0, 3}}}
    passes[#passes + 1] = {pass_type = "text", value = ">", style = make_text_style(15, COLORS.gold, "center", "center", x0 + bw - 28, y0, 4, 28, bh)}

    return UIWidget.create_definition(passes, "settings_list_pivot")
end

Defs.create_audio_row_def = function(w, h)
    local passes = base_row_passes(w, h)
    local bh = 28
    local y0 = math.floor((h - bh) * 0.5)
    local pick_w = 198
    local pick_x = w - pick_w - 58
    local play_x = w - 48
    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "pick_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {pick_w, bh}, offset = {pick_x, y0, 6}},
    }
    passes[#passes + 1] = {
        pass_type = "rect", style_id = "pick_bg",
        style = {color = copy_color(COLORS.bg_btn), size = {pick_w, bh}, offset = {pick_x, y0, 3}},
        change_function = function(content, style)
            local target = content.pick_hotspot.is_hover and COLORS.bg_btn_hover or COLORS.bg_btn
            style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
        end,
    }
    passes[#passes + 1] = {pass_type = "text", value_id = "val_text", value = "", style = make_text_style(13, COLORS.text_selected, "left", "center", pick_x + 8, y0, 4, pick_w - 24, bh)}
    passes[#passes + 1] = {pass_type = "text", value = "v", style = make_text_style(12, COLORS.gold, "right", "center", pick_x, y0, 4, pick_w - 8, bh)}

    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "play_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {38, bh}, offset = {play_x, y0, 6}},
    }
    passes[#passes + 1] = {
        pass_type = "rect",
        style = {color = copy_color(COLORS.bg_selected_soft), size = {38, bh}, offset = {play_x, y0, 3}},
        change_function = play_btn_bg_change,
    }
    passes[#passes + 1] = {
        pass_type = "texture",
        value = SPEAKER_ICON_MATERIAL,
        style = {
            color = copy_color(COLORS.gold),
            size = {18, 18},
            offset = {play_x + 10, y0 + math.floor((bh - 18) * 0.5), 4},
        },
        visibility_function = play_icon_visible,
        change_function = play_icon_color_change,
    }
    passes[#passes + 1] = {
        pass_type = "text",
        value = ">",
        style = make_text_style(15, COLORS.gold, "center", "center", play_x, y0, 4, 38, bh),
        visibility_function = play_fallback_visible,
    }

    return UIWidget.create_definition(passes, "settings_list_pivot")
end

Defs.create_color_row_def = function(w, h, expanded)
    local passes = base_row_passes(w, h)
    local sw_x = w - 216
    local sw_y = 11
    passes[#passes + 1] = {
        pass_type = "rect", style_id = "swatch",
        style = {color = {255, 255, 255, 255}, size = {24, 24}, offset = {sw_x, sw_y, 4}},
    }
    passes[#passes + 1] = {
        pass_type = "text", value_id = "rgb_text", value = "255,255,255",
        style = make_text_style(13, COLORS.text_gold, "left", "center", sw_x + 30, 0, 4, 108, 46),
    }
    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "expand_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {72, 26}, offset = {w - 82, 10, 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_btn), size = {72, 26}, offset = {w - 82, 10, 3}}}
    passes[#passes + 1] = {pass_type = "text", value_id = "expand_text", value = "+", style = make_text_style(13, COLORS.text_header, "center", "center", w - 82, 10, 4, 72, 26)}

    if expanded then
        -- 12 tactical color preset swatches
        for i = 1, 12 do
            local sx = 12 + (i - 1) * 41
            local sy = 50
            passes[#passes + 1] = {
                pass_type = "hotspot", content_id = "preset_" .. i,
                content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
                style = {size = {34, 22}, offset = {sx, sy, 6}},
            }
            passes[#passes + 1] = {
                pass_type = "rect", style_id = "preset_bg_" .. i,
                style = {color = {255, 255, 255, 255}, size = {34, 22}, offset = {sx, sy, 3}},
            }
        end
        -- R / G / B 3 native tracks
        local ch_labels = {"R", "G", "B"}
        local ch_colors = {{255, 235, 76, 66}, {255, 92, 220, 120}, {255, 86, 168, 255}}
        local tx, tw = 52, w - 134
        for c = 1, 3 do
            local ry = 82 + (c - 1) * 28
            passes[#passes + 1] = {pass_type = "text", value = ch_labels[c], style = make_text_style(14, ch_colors[c], "left", "center", 14, ry, 4, 28, 24)}
            passes[#passes + 1] = {
                pass_type = "hotspot", content_id = "rgb_track_" .. c,
                style = {size = {tw, 24}, offset = {tx, ry, 6}},
            }
            passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.track_bg), size = {tw, 8}, offset = {tx, ry + 8, 3}}}
            passes[#passes + 1] = {
                pass_type = "rect", style_id = "rgb_fill_" .. c,
                style = {color = copy_color(ch_colors[c]), size = {tw, 8}, offset = {tx, ry + 8, 4}},
            }
            passes[#passes + 1] = {
                pass_type = "text", value_id = "rgb_val_" .. c, value = "255",
                style = make_text_style(13, COLORS.text_header, "right", "center", w - 74, ry, 4, 62, 24),
            }
        end
    end

    local def = UIWidget.create_definition(passes, "settings_list_pivot", {
        rgb_track_x = 52,
        rgb_track_w = w - 134,
    })
    return def
end

Defs.create_action_row_def = function(w, h)
    local passes = base_row_passes(w, h)
    local bw, bh = 160, 28
    local x0 = w - bw - 10
    local y0 = math.floor((h - bh) * 0.5)
    passes[#passes + 1] = {
        pass_type = "hotspot", content_id = "act_hotspot",
        content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
        style = {size = {bw, bh}, offset = {x0, y0, 6}},
    }
    passes[#passes + 1] = {pass_type = "rect", style = {color = copy_color(COLORS.bg_selected_soft), size = {bw, bh}, offset = {x0, y0, 3}}}
    passes[#passes + 1] = {pass_type = "text", value_id = "btn_text", value = "", style = make_text_style(13, COLORS.text_selected, "center", "center", x0, y0, 4, bw, bh)}
    return UIWidget.create_definition(passes, "settings_list_pivot")
end

Defs.create_info_row_def = function(w, h)
    local passes = {
        {pass_type = "hotspot", content_id = "row_hotspot", style = {size = {w, h}, offset = {0, 0, 1}}},
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_bar), size = {w, h}, offset = {0, 0, 1}}},
        {pass_type = "text", value_id = "label", value = "", style = make_text_style(14, COLORS.text_gold, "left", "top", 12, 6, 3, w - 24, 22)},
        {pass_type = "text", value_id = "info_text", value = "", style = make_text_style(13, COLORS.text_body, "left", "top", 12, 28, 3, w - 24, 24)},
    }
    append_border(passes, w, h, 2, COLORS.frame)
    return UIWidget.create_definition(passes, "settings_list_pivot")
end

Defs.create_calib_slider_def = function(scenegraph_id, w, h)
    local track_w = w - 24
    local passes = {
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_row), size = {w, h}, offset = {0, 0, 1}}},
        {pass_type = "text", value_id = "label", value = "", style = make_text_style(14, COLORS.text_header, "left", "top", 10, 8, 3, w - 84, 24)},
        {pass_type = "text", value_id = "val_text", value = "", style = make_text_style(14, COLORS.text_gold, "right", "top", w - 76, 8, 3, 66, 24)},
        {
            pass_type = "hotspot", content_id = "track_hotspot",
            style = {size = {track_w, 30}, offset = {12, 42, 6}},
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.track_bg), size = {track_w, 10}, offset = {12, 52, 3}}},
        {
            pass_type = "rect", style_id = "fill",
            style = {color = copy_color(COLORS.gold), size = {track_w, 10}, offset = {12, 52, 4}},
            change_function = function(content, style)
                style.size[1] = math.max(0, math.min(track_w, math.floor((content.ratio or 0) * track_w + 0.5)))
            end,
        },
    }
    append_border(passes, w, h, 2, COLORS.frame)
    return UIWidget.create_definition(passes, scenegraph_id, {
        ratio = 0,
        track_x = 12,
        track_w = track_w,
    })
end

Defs.create_modal_audio_card_def = function(w, h)
    local passes = {
        {
            pass_type = "hotspot", content_id = "select_hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {w - 48, h}, offset = {0, 0, 6}},
        },
        {
            pass_type = "rect", style_id = "bg",
            style = {color = copy_color(COLORS.bg_row), size = {w, h}, offset = {0, 0, 1}},
            change_function = function(content, style)
                local target = content.is_selected and COLORS.bg_selected
                    or (content.select_hotspot.is_hover and COLORS.bg_row_hover or COLORS.bg_row)
                style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
            end,
        },
        {pass_type = "text", value_id = "label", value = "", style = make_text_style(14, COLORS.text_header, "left", "center", 12, 0, 3, w - 62, h)},
        {
            pass_type = "hotspot", content_id = "play_hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {40, h - 8}, offset = {w - 44, 4, 7}},
        },
        {
            pass_type = "rect",
            style = {color = copy_color(COLORS.bg_selected_soft), size = {40, h - 8}, offset = {w - 44, 4, 3}},
            change_function = play_btn_bg_change,
        },
        {
            pass_type = "texture",
            value = SPEAKER_ICON_MATERIAL,
            style = {
                color = copy_color(COLORS.gold),
                size = {20, 20},
                offset = {w - 34, math.floor((h - 20) * 0.5), 4},
            },
            visibility_function = play_icon_visible,
            change_function = play_icon_color_change,
        },
        {
            pass_type = "text",
            value = ">",
            style = make_text_style(15, COLORS.gold, "center", "center", w - 44, 4, 4, 40, h - 8),
            visibility_function = play_fallback_visible,
        },
    }
    append_border(passes, w, h, 2, COLORS.frame)
    return UIWidget.create_definition(passes, "modal_window")
end

Defs.create_modal_preset_card_def = function(w, h)
    local passes = {
        {
            pass_type = "hotspot", content_id = "hotspot",
            content = {on_hover_sound = UISoundEvents.default_mouse_hover, on_pressed_sound = UISoundEvents.default_click},
            style = {size = {w, h}, offset = {0, 0, 6}},
        },
        {
            pass_type = "rect", style_id = "bg",
            style = {color = copy_color(COLORS.bg_row), size = {w, h}, offset = {0, 0, 1}},
            change_function = function(content, style)
                local target = content.hotspot.is_hover and COLORS.bg_selected_soft or COLORS.bg_row
                style.color[1], style.color[2], style.color[3], style.color[4] = target[1], target[2], target[3], target[4]
            end,
        },
        {pass_type = "rect", style = {color = copy_color(COLORS.gold), size = {4, h}, offset = {0, 0, 2}}},
        {pass_type = "text", value_id = "title", value = "", style = make_text_style(17, COLORS.text_gold, "left", "top", 16, 12, 3, w - 160, 28)},
        {pass_type = "text", value_id = "desc", value = "", style = make_text_style(14, COLORS.text_body, "left", "top", 16, 44, 3, w - 160, h - 52)},
        {pass_type = "rect", style = {color = copy_color(COLORS.bg_selected), size = {124, 34}, offset = {w - 140, math.floor((h - 34) * 0.5), 3}}},
        {pass_type = "text", value_id = "apply_text", value = "", style = make_text_style(14, COLORS.text_selected, "center", "center", w - 140, math.floor((h - 34) * 0.5), 4, 124, 34)},
    }
    append_border(passes, w, h, 2, COLORS.frame)
    return UIWidget.create_definition(passes, "modal_window")
end

HKS.HitKillSoundsSettingsViewDefs = Defs
return Defs
