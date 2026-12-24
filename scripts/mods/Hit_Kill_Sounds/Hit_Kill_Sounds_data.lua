-- luacheck: globals get_mod
local HKS = get_mod("Hit_Kill_Sounds")

-- 游戏选项列表（text 传入本地化键名，由 DMF 统一本地化）
local HIT_GAME_OPTIONS = {
    {text = "BF1", value = "BF1"},
    {text = "BF2042", value = "BF2042"},
    {text = "BF6", value = "BF6"},
    {text = "BFV", value = "BFV"},
    {text = "CODBO6", value = "CODBO6"},
    {text = "CODBO4", value = "CODBO4"},
    {text = "CODBO7", value = "CODBO7"},
    {text = "CODBOClassic", value = "CODBOClassic"},
    {text = "CODBOCW", value = "CODBOCW"},
    {text = "CODVG", value = "CODVG"},
    {text = "CODMW2019", value = "CODMW2019"},
    {text = "CODMW3", value = "CODMW3"},
    {text = "CODMW4", value = "CODMW4"},
    {text = "TheFinals", value = "TheFinals"},
    {text = "Overwatch", value = "Overwatch"},
    {text = "CODWZ", value = "CODWZ"},
    {text = "CODWZ2", value = "CODWZ2"},
    {text = "DeltaForce", value = "DeltaForce"},
    {text = "APEX", value = "APEX"},
    {text = "CUSTOM", value = "CUSTOM"},
}

-- 击杀下拉框复用来源名称，但仅保留具有击杀资源的来源。
local KILL_GAME_OPTIONS = {}
for _, opt in ipairs(HIT_GAME_OPTIONS) do
    if opt.value ~= "CODBOClassic" then
        KILL_GAME_OPTIONS[#KILL_GAME_OPTIONS + 1] = {text = opt.text, value = opt.value}
    end
end

-- 精英 / 专家敌人独立击杀音效选项（默认跟随常规击杀音效，仅关闭连杀音效时生效）。
local TIER_KILL_GAME_OPTIONS = {
    {text = "kill_sound_inherit", value = "INHERIT"},
}
for _, opt in ipairs(KILL_GAME_OPTIONS) do
    TIER_KILL_GAME_OPTIONS[#TIER_KILL_GAME_OPTIONS + 1] = {text = opt.text, value = opt.value}
end

-- 精英 / 专家独立击杀音效的普通/爆头变体策略
local TIER_KILL_VARIANT_OPTIONS = {
    {text = "kill_tier_variant_auto", value = "auto"},
    {text = "kill_tier_variant_normal", value = "normal"},
    {text = "kill_tier_variant_headshot", value = "headshot"},
}

-- BF5 击杀图标队列排列方向（默认从右往左；从左往右还原战地5原版）
local BF5_ICON_FLOW_DIRECTION_OPTIONS = {
    {text = "bf5_icon_flow_rtl", value = "rtl"},
    {text = "bf5_icon_flow_ltr", value = "ltr"},
}

-- BF5 / BF1 击杀图标配色模式（classic = 普通/爆头/Boss；enemy_tier = 造型区分爆头，颜色区分普通/精英/专家/Boss）
local ICON_COLOR_MODE_OPTIONS = {
    {text = "icon_color_mode_classic", value = "classic"},
    {text = "icon_color_mode_enemy_tier", value = "enemy_tier"},
}

-- 目标类型选项（text 传入本地化键名）
local TARGET_OPTIONS = {
    {text = "all", value = "all"},
    {text = "elite", value = "elite"},
    {text = "special", value = "special"},
    {text = "elite_special_boss", value = "elite_special_boss"},
}

-- 为每个 dropdown 创建独立的 options 浅拷贝：
-- DMF 会在初始化时原地本地化 option.text，共享同一张表会导致后续 dropdown 重复查表。
local function copy_options(raw_options)
    local result = {}
    for i, opt in ipairs(raw_options) do
        result[i] = {text = opt.text, value = opt.value}
    end
    return result
end

-- §13.E.1 风格切换选项（BF5 / BF1 / CF / Valorant）
local STYLE_OPTIONS = {
    {text = "BF5", value = "BF5"},
    {text = "BF1_style", value = "BF1"},
    {text = "CF", value = "CF"},
    {text = "Valorant", value = "Valorant"},
}

local KILLSTREAK_SOUND_STYLE_OPTIONS = {
    {text = "off", value = "off"},
    {text = "CF", value = "CF"},
    {text = "Valorant", value = "Valorant"},
}

local HITMARKER_STYLE_OPTIONS = {
    {text = "hitmarker_style_tactical", value = "tactical"},
    {text = "hitmarker_style_bf2042", value = "bf2042"},
    {text = "hitmarker_style_darktide_enhanced", value = "darktide_enhanced"},
}

local HITMARKER_ANIM_MODE_OPTIONS = {
    {text = "hitmarker_anim_mechanical", value = "mechanical"},
    {text = "hitmarker_anim_classic_scale", value = "classic_scale"},
    {text = "hitmarker_anim_static", value = "static"},
}

local FONT_STYLE_OPTIONS = {
    {text = "font_style_auto", value = "auto"},
    {text = "font_style_game_default", value = "game_default"},
    {text = "font_style_bf4", value = "bf4"},
    {text = "font_style_bf5", value = "bf5"},
    {text = "font_style_custom", value = "custom"},
}

local FONT_CJK_OPTIONS = {
    {text = "font_cjk_auto", value = "auto"},
    {text = "font_cjk_native", value = "native"},
    {text = "font_cjk_glow_condensed", value = "glow_condensed"},
    {text = "font_cjk_glow_normal", value = "glow_normal"},
    {text = "font_cjk_custom", value = "custom"},
}

local HUD_DRAW_LAYER_OPTIONS = {
    {text = "hud_draw_layer_default", value = "default"},
    {text = "hud_draw_layer_above_hud", value = "above_hud"},
    {text = "hud_draw_layer_above_overlays", value = "above_overlays"},
    {text = "hud_draw_layer_topmost", value = "topmost"},
}

return {
    name = HKS:localize("mod_name"),
    description = HKS:localize("mod_description"),
    is_togglable = true,
    options = {
        widgets = {
            {
                setting_id = "open_settings_ui_trigger",
                type = "button",
                button_text = "open_settings_ui_button_text",
                button_trigger = "pressed",
                function_name = "open_settings_ui",
                tooltip = "open_settings_ui_trigger_tooltip",
            },
            {
                setting_id = "general_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_master",
                    },
                    {
                        setting_id = "killstreak_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_killstreak",
                    },
                    -- Legacy setting_id retained for existing user configurations. It is now
                    -- a general streak window and also controls CF icon display duration.
                    {
                        setting_id = "cf_killstreak_reset_time",
                        type = "numeric",
                        default_value = 20,
                        range = {10, 30},
                        step = 1,
                        tooltip = "ui_desc_ks_window",
                    },
                    {
                        setting_id = "cf_killstreak_max",
                        type = "numeric",
                        default_value = 13,
                        range = {10, 30},
                        step = 1,
                        tooltip = "ui_desc_ks_max",
                    },
                    {
                        setting_id = "hud_draw_layer",
                        type = "dropdown",
                        default_value = "default",
                        options = copy_options(HUD_DRAW_LAYER_OPTIONS),
                        tooltip = "hud_draw_layer_tooltip",
                    },
                },
            },
            {
                setting_id = "bf4_feed_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "bf4_feed_enabled",
                        type = "checkbox",
                        default_value = false,
                        tooltip = "ui_desc_bf4_enabled",
                    },
                    {
                        setting_id = "bf4_feed_direction",
                        type = "dropdown",
                        default_value = "top_down",
                        options = {
                            {text = "bf4_feed_direction_top_down", value = "top_down"},
                            {text = "bf4_feed_direction_bottom_up", value = "bottom_up"},
                        },
                        tooltip = "ui_desc_bf4_direction",
                    },
                    {
                        setting_id = "bf4_feed_kill_line_mode",
                        type = "dropdown",
                        default_value = "transform",
                        options = {
                            {text = "bf4_feed_kill_line_transform", value = "transform"},
                            {text = "bf4_feed_kill_line_direct", value = "direct"},
                            {text = "bf4_feed_kill_line_classic", value = "classic"},
                        },
                        tooltip = "ui_desc_bf4_line_mode",
                    },
                    {
                        setting_id = "bf4_feed_show_weapon",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_bf4_show_weapon",
                    },
                    {
                        setting_id = "bf4_feed_show_victim",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_bf4_show_victim",
                    },
                    {
                        setting_id = "bf4_feed_target",
                        type = "dropdown",
                        default_value = "all",
                        options = copy_options(TARGET_OPTIONS),
                        tooltip = "ui_desc_bf4_target",
                    },
                    {
                        setting_id = "bf4_feed_duration",
                        type = "numeric",
                        default_value = 30,
                        range = {10, 30},
                        step = 1,
                        tooltip = "ui_desc_bf4_duration",
                    },
                    {
                        setting_id = "bf4_feed_horizontal_position",
                        type = "numeric",
                        default_value = 50, -- bf4_score_feed_offset_x = 18
                        range = {0, 100},
                        step = 5,
                        tooltip = "ui_desc_bf4_pos_x",
                    },
                    {
                        setting_id = "bf4_feed_vertical_position",
                        type = "numeric",
                        default_value = 35, -- 距底 35%，从上往下弹时位于准星中下方
                        range = {0, 100},
                        step = 5,
                        tooltip = "ui_desc_bf4_pos_y",
                    },
                    {
                        setting_id = "bf4_feed_text_scale",
                        type = "numeric",
                        default_value = 100,
                        range = {50, 150},
                        step = 5,
                        tooltip = "ui_desc_bf4_text_scale",
                    },
                },
            },
            {
                setting_id = "hit_sound_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "hit_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_hit_sound_enabled",
                    },
                    {
                        setting_id = "hit_game_normal",
                        type = "dropdown",
                        tooltip = "ui_desc_hit_game_normal",
                        default_value = "BF1",
                        options = copy_options(HIT_GAME_OPTIONS),
                    },
                    {
                        setting_id = "hit_headshot_game",
                        type = "dropdown",
                        tooltip = "ui_desc_hit_headshot_game",
                        default_value = "BF1",
                        options = copy_options(HIT_GAME_OPTIONS),
                    },
                    {
                        setting_id = "hit_volume",
                        type = "numeric",
                        default_value = 100,
                        range = {0, 100},
                        step = 5,
                        tooltip = "ui_desc_hit_volume",
                    },
                    {
                        setting_id = "hit_sound_cooldown",
                        type = "numeric",
                        default_value = 35,
                        range = {20, 100},
                        step = 5,
                        tooltip = "ui_desc_hit_sound_cooldown",
                    },
                    {
                        setting_id = "hit_target",
                        type = "dropdown",
                        default_value = "all",
                        options = copy_options(TARGET_OPTIONS),
                        tooltip = "ui_desc_hit_target",
                    },
                    {
                        setting_id = "hit_dot",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_hit_dot",
                    },
                    {
                        setting_id = "hit_melee",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_hit_melee",
                    },
                    {
                        setting_id = "hit_melee_normal",
                        type = "dropdown",
                        tooltip = "ui_desc_hit_melee_normal",
                        default_value = "BF1",
                        options = copy_options(HIT_GAME_OPTIONS),
                    },
                    {
                        setting_id = "hit_melee_headshot",
                        type = "dropdown",
                        tooltip = "ui_desc_hit_melee_headshot",
                        default_value = "BF1",
                        options = copy_options(HIT_GAME_OPTIONS),
                    },
                    {
                        setting_id = "game_hit_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_game_hit_sound",
                    },
                    -- §11.B 同伴命中音效（2026-07-01 迁移：从 general_settings）
                    {
                        setting_id = "companion_hit_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_companion_hit_sound",
                    },
                },
            },
            {
                setting_id = "kill_sound_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "kill_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_kill_sound_enabled",
                    },
                    {
                        setting_id = "kill_melee_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_kill_melee_sound",
                    },
                    {
                        setting_id = "killstreak_sound_style",
                        type = "dropdown",
                        default_value = "off",
                        options = copy_options(KILLSTREAK_SOUND_STYLE_OPTIONS),
                        tooltip = "ui_desc_killstreak_sound_style",
                    },
                    {
                        setting_id = "boss_kill_sound_enabled",
                        type = "checkbox",
                        tooltip = "boss_kill_sound_enabled_tooltip",
                        default_value = true,
                    },
                    {
                        setting_id = "valorant_ui_fx_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_valorant_ui_fx",
                    },
                    {
                        setting_id = "cf_kill_voice",
                        type = "dropdown",
                        default_value = "male",
                        options = {
                            {text = "cf_kill_voice_male", value = "male"},
                            {text = "cf_kill_voice_female", value = "female"},
                        },
                        tooltip = "ui_desc_cf_kill_voice",
                    },
                    {
                        setting_id = "kill_game_normal",
                        type = "dropdown",
                        tooltip = "ui_desc_kill_game_normal",
                        default_value = "BF1",
                        options = copy_options(KILL_GAME_OPTIONS),
                    },
                    {
                        setting_id = "kill_headshot_game",
                        type = "dropdown",
                        tooltip = "ui_desc_kill_headshot_game",
                        default_value = "BF1",
                        options = copy_options(KILL_GAME_OPTIONS),
                    },
                    {
                        setting_id = "kill_elite_game",
                        type = "dropdown",
                        tooltip = "ui_desc_kill_elite_game",
                        default_value = "INHERIT",
                        options = copy_options(TIER_KILL_GAME_OPTIONS),
                    },
                    {
                        setting_id = "kill_elite_sound_variant",
                        type = "dropdown",
                        tooltip = "ui_desc_kill_elite_sound_variant",
                        default_value = "auto",
                        options = copy_options(TIER_KILL_VARIANT_OPTIONS),
                    },
                    {
                        setting_id = "kill_special_game",
                        type = "dropdown",
                        tooltip = "ui_desc_kill_special_game",
                        default_value = "INHERIT",
                        options = copy_options(TIER_KILL_GAME_OPTIONS),
                    },
                    {
                        setting_id = "kill_special_sound_variant",
                        type = "dropdown",
                        tooltip = "ui_desc_kill_special_sound_variant",
                        default_value = "auto",
                        options = copy_options(TIER_KILL_VARIANT_OPTIONS),
                    },
                    {
                        setting_id = "kill_headshot_use_normal",
                        type = "checkbox",
                        default_value = false,
                        tooltip = "ui_desc_kill_headshot_use_normal",
                    },
                    {
                        setting_id = "kill_headshot_volume",
                        type = "numeric",
                        default_value = 100,
                        range = {0, 100},
                        step = 5,
                        tooltip = "ui_desc_kill_headshot_volume",
                    },
                    {
                        setting_id = "kill_volume",
                        type = "numeric",
                        default_value = 100,
                        range = {0, 100},
                        step = 5,
                        tooltip = "ui_desc_kill_volume",
                    },
                    {
                        setting_id = "kill_target",
                        type = "dropdown",
                        default_value = "all",
                        options = copy_options(TARGET_OPTIONS),
                        tooltip = "ui_desc_kill_target",
                    },
                    {
                        setting_id = "kill_dot",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_kill_dot",
                    },
                    {
                        setting_id = "game_kill_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_game_kill_sound",
                    },
                    -- §11.B 同伴击杀音效（2026-07-01 迁移：从 general_settings）
                    {
                        setting_id = "companion_kill_sound_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_companion_kill_sound",
                    },
                },
            },
            {
                setting_id = "lobby_bgm_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "lobby_bgm_enabled",
                        type = "checkbox",
                        tooltip = "lobby_bgm_enabled_tooltip",
                        default_value = false,
                    },
                    {
                        setting_id = "lobby_bgm_volume",
                        type = "numeric",
                        default_value = 100,
                        range = {0, 100},
                        step = 5,
                        tooltip = "ui_desc_lobby_bgm_volume",
                    },
                },
            },
            {
                setting_id = "icon_settings",
                type = "group",
                sub_widgets = {
                    -- 顶部：风格选择 + 统一开关（不再分 BF5/CF 两个开关）
                    {
                        setting_id = "kill_icon_style",
                        type = "dropdown",
                        default_value = "BF5",
                        options = copy_options(STYLE_OPTIONS),
                        tooltip = "ui_desc_kill_icon_style",
                    },
                    {
                        setting_id = "kill_icon_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_kill_icon_enabled",
                    },
                    -- §11.B DoT 击杀图标（2026-07-01 从 icon_settings_bf5 提升到顶层，对 BF5/CF 都生效）
                    {
                        setting_id = "kill_dot_icon",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_kill_dot_icon",
                    },
                    -- §11.B 同伴击杀图标（2026-07-01 迁移：从 general_settings）
                    {
                        setting_id = "companion_kill_icon_enabled",
                        type = "checkbox",
                        default_value = true,
                        tooltip = "ui_desc_companion_kill_icon",
                    },
                    -- 击杀图标生效对象（2026-07-01 解耦：从 kill_sound_settings.kill_target 独立）
                    -- 控制所有图标风格（BF5/CF 及后续新增）的生效对象，独立于 kill_target（音效生效对象）
                    {
                        setting_id = "kill_icon_target",
                        type = "dropdown",
                        default_value = "all",
                        options = copy_options(TARGET_OPTIONS),
                        tooltip = "ui_desc_kill_icon_target",
                    },
                    -- BF5 风格子分组（12 个设置，kill_dot_icon 已上移）
                    {
                        setting_id = "icon_settings_bf5",
                        type = "group",
                        sub_widgets = {
                            {
                                setting_id = "bf5_icon_color_mode",
                                type = "dropdown",
                                tooltip = "icon_color_mode_tooltip",
                                default_value = "classic",
                                options = copy_options(ICON_COLOR_MODE_OPTIONS),
                            },
                            {
                                setting_id = "kill_icon_transparency",
                                type = "numeric",
                                default_value = 100,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_opacity",
                            },
                            {
                                setting_id = "kill_icon_normal_color_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_normal",
                            },
                            {
                                setting_id = "kill_icon_normal_color_g",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_normal",
                            },
                            {
                                setting_id = "kill_icon_normal_color_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_normal",
                            },
                            {
                                setting_id = "kill_icon_headshot_color_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_headshot",
                            },
                            {
                                setting_id = "kill_icon_headshot_color_g",
                                type = "numeric",
                                default_value = 140,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_headshot",
                            },
                            {
                                setting_id = "kill_icon_headshot_color_b",
                                type = "numeric",
                                default_value = 20,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_headshot",
                            },
                            {
                                setting_id = "kill_icon_elite_color_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_elite",
                            },
                            {
                                setting_id = "kill_icon_elite_color_g",
                                type = "numeric",
                                default_value = 210,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_elite",
                            },
                            {
                                setting_id = "kill_icon_elite_color_b",
                                type = "numeric",
                                default_value = 55,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_elite",
                            },
                            {
                                setting_id = "kill_icon_special_color_r",
                                type = "numeric",
                                default_value = 220,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_special",
                            },
                            {
                                setting_id = "kill_icon_special_color_g",
                                type = "numeric",
                                default_value = 70,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_special",
                            },
                            {
                                setting_id = "kill_icon_special_color_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_special",
                            },
                            {
                                setting_id = "bf5_boss_icon_enabled",
                                type = "checkbox",
                                default_value = true,
                                tooltip = "ui_desc_bf5_boss_icon",
                            },
                            {
                                setting_id = "bf5_icon_flow_direction",
                                type = "dropdown",
                                default_value = "rtl",
                                options = copy_options(BF5_ICON_FLOW_DIRECTION_OPTIONS),
                                tooltip = "ui_desc_bf5_icon_flow_direction",
                            },
                            {
                                setting_id = "kill_icon_boss_color_r",
                                type = "numeric",
                                default_value = 220,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_boss",
                            },
                            {
                                setting_id = "kill_icon_boss_color_g",
                                type = "numeric",
                                default_value = 46,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_boss",
                            },
                            {
                                setting_id = "kill_icon_boss_color_b",
                                type = "numeric",
                                default_value = 38,
                                range = {0, 255},
                                tooltip = "ui_desc_bf5_col_boss",
                            },
                            {
                                setting_id = "kill_icon_vertical_position",
                                type = "numeric",
                                default_value = 75,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_y",
                            },
                            {
                                setting_id = "kill_icon_horizontal_position",
                                type = "numeric",
                                default_value = 50,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_x",
                            },
                            {
                                setting_id = "kill_icon_size",
                                type = "numeric",
                                default_value = 10,
                                range = {5, 20},
                                step = 1,
                                tooltip = "ui_desc_icon_size",
                            },
                            {
                                setting_id = "kill_icon_duration",
                                type = "dropdown",
                                default_value = "20",
                                options = {
                                    {text = "duration_1_0s", value = "10"},
                                    {text = "duration_1_5s", value = "15"},
                                    {text = "duration_2_0s", value = "20"},
                                    {text = "duration_2_5s", value = "25"},
                                    {text = "duration_3_0s", value = "30"},
                                },
                                tooltip = "ui_desc_bf5_duration",
                            },
                            {
                                setting_id = "bf5_text_feedback_enabled",
                                type = "checkbox",
                                default_value = true,
                                tooltip = "ui_desc_bf5_text_enabled",
                            },
                            {
                                setting_id = "bf5_hit_score_enabled",
                                type = "checkbox",
                                default_value = true,
                                tooltip = "ui_desc_bf5_hit_score",
                            },
                            {
                                setting_id = "bf5_text_scale",
                                type = "numeric",
                                default_value = 100,
                                range = {50, 150},
                                step = 5,
                                tooltip = "ui_desc_bf5_text_scale",
                            },
                        },
                    },
                    -- BF1 风格子分组（对称 3 图标 + 双格战报横幅 + 对齐 BF5 基础调节项）
                    {
                        setting_id = "icon_settings_bf1",
                        type = "group",
                        sub_widgets = {
                            {
                                setting_id = "bf1_display_mode",
                                type = "dropdown",
                                default_value = "banner",
                                options = {
                                    {text = "bf1_display_mode_banner", value = "banner"},
                                    {text = "bf1_display_mode_icon_only", value = "icon_only"},
                                },
                                tooltip = "ui_desc_bf1_display_mode",
                            },
                            {
                                setting_id = "bf1_value_mode",
                                type = "dropdown",
                                default_value = "score",
                                options = {
                                    {text = "bf1_value_mode_score", value = "score"},
                                    {text = "bf1_value_mode_max_health", value = "max_health"},
                                    {text = "bf1_value_mode_damage", value = "damage"},
                                    {text = "bf1_value_mode_none", value = "none"},
                                },
                                tooltip = "ui_desc_bf1_value_mode",
                            },
                            {
                                setting_id = "bf1_victim_color_mode",
                                type = "dropdown",
                                default_value = "bf1_red",
                                options = {
                                    {text = "bf1_victim_color_bf1_red", value = "bf1_red"},
                                    {text = "bf1_victim_color_enemy_tier", value = "enemy_tier"},
                                },
                                tooltip = "ui_desc_bf1_victim_color",
                            },
                            {
                                setting_id = "bf1_icon_color_mode",
                                type = "dropdown",
                                tooltip = "icon_color_mode_tooltip",
                                default_value = "classic",
                                options = copy_options(ICON_COLOR_MODE_OPTIONS),
                            },
                            {
                                setting_id = "bf1_boss_icon_enabled",
                                type = "checkbox",
                                default_value = true,
                                tooltip = "ui_desc_bf1_boss_icon",
                            },
                            {
                                setting_id = "kill_icon_transparency_bf1",
                                type = "numeric",
                                default_value = 100,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_opacity",
                            },
                            {
                                setting_id = "bf1_bg_opacity",
                                type = "numeric",
                                default_value = 48,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_bf1_bg_opacity",
                            },
                            {
                                setting_id = "bf1_normal_color_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_normal",
                            },
                            {
                                setting_id = "bf1_normal_color_g",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_normal",
                            },
                            {
                                setting_id = "bf1_normal_color_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_normal",
                            },
                            {
                                setting_id = "bf1_headshot_color_r",
                                type = "numeric",
                                default_value = 232,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_headshot",
                            },
                            {
                                setting_id = "bf1_headshot_color_g",
                                type = "numeric",
                                default_value = 185,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_headshot",
                            },
                            {
                                setting_id = "bf1_headshot_color_b",
                                type = "numeric",
                                default_value = 7,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_headshot",
                            },
                            {
                                setting_id = "bf1_elite_color_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_elite",
                            },
                            {
                                setting_id = "bf1_elite_color_g",
                                type = "numeric",
                                default_value = 210,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_elite",
                            },
                            {
                                setting_id = "bf1_elite_color_b",
                                type = "numeric",
                                default_value = 55,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_elite",
                            },
                            {
                                setting_id = "bf1_special_color_r",
                                type = "numeric",
                                default_value = 220,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_special",
                            },
                            {
                                setting_id = "bf1_special_color_g",
                                type = "numeric",
                                default_value = 70,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_special",
                            },
                            {
                                setting_id = "bf1_special_color_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_special",
                            },
                            {
                                setting_id = "bf1_boss_color_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_boss",
                            },
                            {
                                setting_id = "bf1_boss_color_g",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_boss",
                            },
                            {
                                setting_id = "bf1_boss_color_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_bf1_col_boss",
                            },
                            {
                                setting_id = "kill_icon_vertical_position_bf1",
                                type = "numeric",
                                default_value = 75,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_y",
                            },
                            {
                                setting_id = "kill_icon_horizontal_position_bf1",
                                type = "numeric",
                                default_value = 50,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_x",
                            },
                            {
                                setting_id = "kill_icon_size_bf1",
                                type = "numeric",
                                default_value = 10,
                                range = {5, 20},
                                step = 1,
                                tooltip = "ui_desc_icon_size",
                            },
                            {
                                setting_id = "kill_icon_duration_bf1",
                                type = "dropdown",
                                default_value = "25",
                                options = {
                                    {text = "duration_1_0s", value = "10"},
                                    {text = "duration_1_5s", value = "15"},
                                    {text = "duration_2_0s", value = "20"},
                                    {text = "duration_2_5s", value = "25"},
                                    {text = "duration_3_0s", value = "30"},
                                    {text = "duration_4_5s", value = "45"},
                                },
                                tooltip = "ui_desc_bf1_duration",
                            },
                        },
                    },
                    -- CF 风格子分组（仅图标视觉设置；连杀计数设置位于通用设置）
                    {
                        setting_id = "icon_settings_cf",
                        type = "group",
                        sub_widgets = {
                            {
                                setting_id = "kill_icon_transparency_CF",
                                type = "numeric",
                                default_value = 100,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_opacity",
                            },
                            {
                                setting_id = "kill_icon_size_CF",
                                type = "numeric",
                                default_value = 10,
                                range = {5, 20},
                                step = 1,
                                tooltip = "ui_desc_icon_size",
                            },
                            {
                                setting_id = "kill_icon_vertical_position_CF",
                                type = "numeric",
                                default_value = 0,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_y",
                            },
                            {
                                setting_id = "kill_icon_horizontal_position_CF",
                                type = "numeric",
                                default_value = 50,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_x",
                            },
                        },
                    },
                    {
                        setting_id = "icon_settings_valorant",
                        type = "group",
                        sub_widgets = {
                            {
                                setting_id = "valorant_emblem_style",
                                type = "dropdown",
                                default_value = "skull",
                                options = {
                                    {text = "valorant_emblem_skull", value = "skull"},
                                    {text = "valorant_emblem_standard_x", value = "standard_x"},
                                },
                                tooltip = "ui_desc_val_emblem_style",
                            },
                            {
                                setting_id = "valorant_particle_fx_enabled",
                                type = "checkbox",
                                default_value = true,
                                tooltip = "ui_desc_val_particle_fx",
                            },
                            {
                                setting_id = "kill_icon_transparency_valorant",
                                type = "numeric",
                                default_value = 100,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_opacity",
                            },
                            {
                                setting_id = "kill_icon_size_valorant",
                                type = "numeric",
                                default_value = 10,
                                range = {5, 20},
                                step = 1,
                                tooltip = "ui_desc_icon_size",
                            },
                            {
                                setting_id = "kill_icon_vertical_position_valorant",
                                type = "numeric",
                                default_value = 15,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_y",
                            },
                            {
                                setting_id = "kill_icon_horizontal_position_valorant",
                                type = "numeric",
                                default_value = 50,
                                range = {0, 100},
                                step = 5,
                                tooltip = "ui_desc_icon_pos_x",
                            },
                        },
                    },
                },
            },
            {
                setting_id = "hitmarker_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "hitmarker_enabled",
                        type = "checkbox",
                        tooltip = "hitmarker_enabled_tooltip",
                        default_value = false,
                    },
                    {
                        setting_id = "hitmarker_style",
                        type = "dropdown",
                        default_value = "tactical",
                        options = copy_options(HITMARKER_STYLE_OPTIONS),
                        tooltip = "ui_desc_hm_style",
                    },
                    {
                        setting_id = "hitmarker_animation_mode",
                        type = "dropdown",
                        tooltip = "hitmarker_animation_mode_tooltip",
                        default_value = "mechanical",
                        options = copy_options(HITMARKER_ANIM_MODE_OPTIONS),
                    },
                    {
                        setting_id = "hitmarker_size",
                        type = "numeric",
                        tooltip = "hitmarker_size_tooltip",
                        default_value = 100,
                        range = {50, 300},
                        step = 5,
                    },
                    {
                        setting_id = "hitmarker_opacity",
                        type = "numeric",
                        default_value = 100,
                        range = {10, 100},
                        step = 5,
                        tooltip = "ui_desc_hm_opacity",
                    },
                    {
                        setting_id = "hitmarker_duration",
                        type = "numeric",
                        tooltip = "hitmarker_duration_tooltip",
                        default_value = 35,
                        range = {15, 100},
                        step = 5,
                    },
                    {
                        setting_id = "hitmarker_follow_crosshair",
                        type = "checkbox",
                        tooltip = "hitmarker_follow_crosshair_tooltip",
                        default_value = true,
                    },
                    {
                        setting_id = "hitmarker_hit_colors",
                        type = "group",
                        sub_widgets = {
                            {
                                setting_id = "hitmarker_color_normal_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_normal",
                            },
                            {
                                setting_id = "hitmarker_color_normal_g",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_normal",
                            },
                            {
                                setting_id = "hitmarker_color_normal_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_normal",
                            },
                            {
                                setting_id = "hitmarker_color_weakspot_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_weakspot",
                            },
                            {
                                setting_id = "hitmarker_color_weakspot_g",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_weakspot",
                            },
                            {
                                setting_id = "hitmarker_color_weakspot_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_weakspot",
                            },
                            {
                                setting_id = "hitmarker_color_crit_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_crit",
                            },
                            {
                                setting_id = "hitmarker_color_crit_g",
                                type = "numeric",
                                default_value = 165,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_crit",
                            },
                            {
                                setting_id = "hitmarker_color_crit_b",
                                type = "numeric",
                                default_value = 0,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_crit",
                            },
                            {
                                setting_id = "hitmarker_color_armor_reduced_r",
                                type = "numeric",
                                default_value = 163,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ar",
                            },
                            {
                                setting_id = "hitmarker_color_armor_reduced_g",
                                type = "numeric",
                                default_value = 226,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ar",
                            },
                            {
                                setting_id = "hitmarker_color_armor_reduced_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ar",
                            },
                            {
                                setting_id = "hitmarker_color_armor_blocked_r",
                                type = "numeric",
                                default_value = 96,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ab",
                            },
                            {
                                setting_id = "hitmarker_color_armor_blocked_g",
                                type = "numeric",
                                default_value = 165,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ab",
                            },
                            {
                                setting_id = "hitmarker_color_armor_blocked_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ab",
                            },
                        },
                    },
                    {
                        setting_id = "hitmarker_kill_colors",
                        type = "group",
                        sub_widgets = {
                            {
                                setting_id = "hitmarker_color_kill_normal_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_kn",
                            },
                            {
                                setting_id = "hitmarker_color_kill_normal_g",
                                type = "numeric",
                                default_value = 48,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_kn",
                            },
                            {
                                setting_id = "hitmarker_color_kill_normal_b",
                                type = "numeric",
                                default_value = 48,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_kn",
                            },
                            {
                                setting_id = "hitmarker_color_kill_elite_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ke",
                            },
                            {
                                setting_id = "hitmarker_color_kill_elite_g",
                                type = "numeric",
                                default_value = 210,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ke",
                            },
                            {
                                setting_id = "hitmarker_color_kill_elite_b",
                                type = "numeric",
                                default_value = 55,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ke",
                            },
                            {
                                setting_id = "hitmarker_color_kill_special_r",
                                type = "numeric",
                                default_value = 220,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ks",
                            },
                            {
                                setting_id = "hitmarker_color_kill_special_g",
                                type = "numeric",
                                default_value = 70,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ks",
                            },
                            {
                                setting_id = "hitmarker_color_kill_special_b",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_ks",
                            },
                            {
                                setting_id = "hitmarker_color_kill_boss_r",
                                type = "numeric",
                                default_value = 255,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_kb",
                            },
                            {
                                setting_id = "hitmarker_color_kill_boss_g",
                                type = "numeric",
                                default_value = 20,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_kb",
                            },
                            {
                                setting_id = "hitmarker_color_kill_boss_b",
                                type = "numeric",
                                default_value = 125,
                                range = {0, 255},
                                tooltip = "ui_desc_hm_col_kb",
                            },
                        },
                    },
                },
            },
            {
                setting_id = "custom_fonts_settings",
                type = "group",
                sub_widgets = {
                    {
                        setting_id = "font_bf4_style",
                        type = "dropdown",
                        default_value = "auto",
                        options = copy_options(FONT_STYLE_OPTIONS),
                        tooltip = "font_bf4_style_tooltip",
                    },
                    {
                        setting_id = "font_bf5_style",
                        type = "dropdown",
                        default_value = "auto",
                        options = copy_options(FONT_STYLE_OPTIONS),
                        tooltip = "font_bf5_style_tooltip",
                    },
                    {
                        setting_id = "font_bf1_style",
                        type = "dropdown",
                        default_value = "auto",
                        options = copy_options(FONT_STYLE_OPTIONS),
                        tooltip = "font_bf1_style_tooltip",
                    },
                    {
                        setting_id = "font_cjk_fallback",
                        type = "dropdown",
                        default_value = "auto",
                        options = copy_options(FONT_CJK_OPTIONS),
                        tooltip = "font_cjk_fallback_tooltip",
                    },
                },
            },
        }
    }
}
