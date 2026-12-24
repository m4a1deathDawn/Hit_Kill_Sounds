-- luacheck: globals get_mod table pairs ipairs tostring tonumber math
local HKS = get_mod("Hit_Kill_Sounds")

local Schema = {}

local HIT_SOURCES = {
    "BF1", "BF2042", "BF6", "BFV", "CODBO6", "CODBO4", "CODBO7", "CODBOClassic",
    "CODBOCW", "CODVG", "CODMW2019", "CODMW3", "CODMW4", "TheFinals", "Overwatch",
    "CODWZ", "CODWZ2", "DeltaForce", "APEX", "CUSTOM",
}

local KILL_SOURCES = {
    "BF1", "BF2042", "BF6", "BFV", "CODBO6", "CODBO4", "CODBO7",
    "CODBOCW", "CODVG", "CODMW2019", "CODMW3", "CODMW4", "TheFinals", "Overwatch",
    "CODWZ", "CODWZ2", "DeltaForce", "APEX", "CUSTOM",
}

local TIER_KILL_SOURCES = {
    "INHERIT", "BF1", "BF2042", "BF6", "BFV", "CODBO6", "CODBO4", "CODBO7",
    "CODBOCW", "CODVG", "CODMW2019", "CODMW3", "CODMW4", "TheFinals", "Overwatch",
    "CODWZ", "CODWZ2", "DeltaForce", "APEX", "CUSTOM",
}

local SOURCE_LOC_KEYS = {
    INHERIT = "kill_sound_inherit",
}

local TARGET_OPTIONS = {
    {value = "all", loc = "all"},
    {value = "elite", loc = "elite"},
    {value = "special", loc = "special"},
    {value = "elite_special_boss", loc = "elite_special_boss"},
}

local ICON_COLOR_MODE_OPTIONS = {
    {value = "classic", loc = "icon_color_mode_classic"},
    {value = "enemy_tier", loc = "icon_color_mode_enemy_tier"},
}

local TIER_KILL_VARIANT_OPTIONS = {
    {value = "auto", loc = "kill_tier_variant_auto"},
    {value = "normal", loc = "kill_tier_variant_normal"},
    {value = "headshot", loc = "kill_tier_variant_headshot"},
}

local BF5_ICON_FLOW_OPTIONS = {
    {value = "rtl", loc = "bf5_icon_flow_rtl"},
    {value = "ltr", loc = "bf5_icon_flow_ltr"},
}

local KILL_ICON_STYLE_OPTIONS = {
    {value = "BF5", loc = "BF5"},
    {value = "BF1", loc = "BF1_style"},
    {value = "CF", loc = "CF"},
    {value = "Valorant", loc = "Valorant"},
}

local KILLSTREAK_SOUND_STYLE_OPTIONS = {
    {value = "off", loc = "off"},
    {value = "CF", loc = "CF"},
    {value = "Valorant", loc = "Valorant"},
}

local CF_VOICE_OPTIONS = {
    {value = "male", loc = "cf_kill_voice_male"},
    {value = "female", loc = "cf_kill_voice_female"},
}

local DURATION_BFV_OPTIONS = {
    {value = "10", loc = "duration_1_0s"},
    {value = "15", loc = "duration_1_5s"},
    {value = "20", loc = "duration_2_0s"},
    {value = "25", loc = "duration_2_5s"},
    {value = "30", loc = "duration_3_0s"},
}

local DURATION_BF1_OPTIONS = {
    {value = "10", loc = "duration_1_0s"},
    {value = "15", loc = "duration_1_5s"},
    {value = "20", loc = "duration_2_0s"},
    {value = "25", loc = "duration_2_5s"},
    {value = "30", loc = "duration_3_0s"},
    {value = "45", loc = "duration_4_5s"},
}

local BF1_DISPLAY_MODE_OPTIONS = {
    {value = "banner", loc = "bf1_display_mode_banner"},
    {value = "icon_only", loc = "bf1_display_mode_icon_only"},
}

local BF1_VALUE_MODE_OPTIONS = {
    {value = "score", loc = "bf1_value_mode_score"},
    {value = "max_health", loc = "bf1_value_mode_max_health"},
    {value = "damage", loc = "bf1_value_mode_damage"},
    {value = "none", loc = "bf1_value_mode_none"},
}

local BF1_VICTIM_COLOR_OPTIONS = {
    {value = "bf1_red", loc = "bf1_victim_color_bf1_red"},
    {value = "enemy_tier", loc = "bf1_victim_color_enemy_tier"},
}

local VALORANT_EMBLEM_OPTIONS = {
    {value = "skull", loc = "valorant_emblem_skull"},
    {value = "standard_x", loc = "valorant_emblem_standard_x"},
}

local HITMARKER_STYLE_OPTIONS = {
    {value = "tactical", loc = "hitmarker_style_tactical"},
    {value = "bf2042", loc = "hitmarker_style_bf2042"},
    {value = "darktide_enhanced", loc = "hitmarker_style_darktide_enhanced"},
}

local HITMARKER_ANIM_OPTIONS = {
    {value = "mechanical", loc = "hitmarker_anim_mechanical"},
    {value = "classic_scale", loc = "hitmarker_anim_classic_scale"},
    {value = "static", loc = "hitmarker_anim_static"},
}

local BF4_DIRECTION_OPTIONS = {
    {value = "top_down", loc = "bf4_feed_direction_top_down"},
    {value = "bottom_up", loc = "bf4_feed_direction_bottom_up"},
}

local BF4_LINE_MODE_OPTIONS = {
    {value = "transform", loc = "bf4_feed_kill_line_transform"},
    {value = "direct", loc = "bf4_feed_kill_line_direct"},
    {value = "classic", loc = "bf4_feed_kill_line_classic"},
}

local FONT_STYLE_OPTIONS = {
    {value = "auto", loc = "font_style_auto"},
    {value = "game_default", loc = "font_style_game_default"},
    {value = "bf4", loc = "font_style_bf4"},
    {value = "bf5", loc = "font_style_bf5"},
    {value = "custom", loc = "font_style_custom"},
}

local FONT_CJK_OPTIONS = {
    {value = "auto", loc = "font_cjk_auto"},
    {value = "native", loc = "font_cjk_native"},
    {value = "glow_condensed", loc = "font_cjk_glow_condensed"},
    {value = "glow_normal", loc = "font_cjk_glow_normal"},
    {value = "custom", loc = "font_cjk_custom"},
}

local HUD_DRAW_LAYER_OPTIONS = {
    {value = "default", loc = "hud_draw_layer_default"},
    {value = "above_hud", loc = "hud_draw_layer_above_hud"},
    {value = "above_overlays", loc = "hud_draw_layer_above_overlays"},
    {value = "topmost", loc = "hud_draw_layer_topmost"},
}

local TACTICAL_COLOR_PRESETS = {
    {loc = "ui_color_white", rgb = {255, 255, 255}},
    {loc = "ui_color_bfv_orange", rgb = {255, 140, 20}},
    {loc = "ui_color_bf1_gold", rgb = {232, 185, 7}},
    {loc = "ui_color_elite_yellow", rgb = {255, 210, 55}},
    {loc = "ui_color_crit_amber", rgb = {255, 165, 0}},
    {loc = "ui_color_kill_red", rgb = {255, 48, 48}},
    {loc = "ui_color_bfv_boss", rgb = {220, 46, 38}},
    {loc = "ui_color_boss_magenta", rgb = {255, 20, 125}},
    {loc = "ui_color_special_purple", rgb = {220, 70, 255}},
    {loc = "ui_color_armor_ice", rgb = {163, 226, 255}},
    {loc = "ui_color_deflect_blue", rgb = {96, 165, 255}},
    {loc = "ui_color_tactical_green", rgb = {92, 230, 130}},
}

local DEFAULTS = {
    enabled = true,
    killstreak_enabled = true,
    cf_killstreak_reset_time = 20,
    cf_killstreak_max = 13,

    hit_sound_enabled = true,
    hit_volume = 100,
    hit_sound_cooldown = 35,
    hit_target = "all",
    hit_game_normal = "BF1",
    hit_headshot_game = "BF1",
    hit_melee = true,
    hit_melee_normal = "BF1",
    hit_melee_headshot = "BF1",
    hit_dot = true,
    companion_hit_sound_enabled = true,
    game_hit_sound_enabled = true,

    kill_sound_enabled = true,
    kill_volume = 100,
    kill_headshot_volume = 100,
    kill_target = "all",
    killstreak_sound_style = "off",
    cf_kill_voice = "male",
    valorant_ui_fx_enabled = true,
    boss_kill_sound_enabled = true,
    kill_game_normal = "BF1",
    kill_headshot_game = "BF1",
    kill_headshot_use_normal = false,
    kill_elite_game = "INHERIT",
    kill_elite_sound_variant = "auto",
    kill_special_game = "INHERIT",
    kill_special_sound_variant = "auto",
    kill_melee_sound_enabled = true,
    kill_dot = true,
    companion_kill_sound_enabled = true,
    game_kill_sound_enabled = true,

    kill_icon_enabled = true,
    kill_icon_style = "BF5",
    kill_icon_target = "all",
    kill_dot_icon = true,
    companion_kill_icon_enabled = true,

    bf5_icon_color_mode = "classic",
    bf5_boss_icon_enabled = true,
    bf5_icon_flow_direction = "rtl",
    kill_icon_transparency = 100,
    kill_icon_normal_color_r = 255, kill_icon_normal_color_g = 255, kill_icon_normal_color_b = 255,
    kill_icon_headshot_color_r = 255, kill_icon_headshot_color_g = 140, kill_icon_headshot_color_b = 20,
    kill_icon_elite_color_r = 255, kill_icon_elite_color_g = 210, kill_icon_elite_color_b = 55,
    kill_icon_special_color_r = 220, kill_icon_special_color_g = 70, kill_icon_special_color_b = 255,
    kill_icon_boss_color_r = 220, kill_icon_boss_color_g = 46, kill_icon_boss_color_b = 38,
    kill_icon_vertical_position = 75,
    kill_icon_horizontal_position = 50,
    kill_icon_size = 10,
    kill_icon_duration = "20",
    bf5_text_feedback_enabled = true,
    bf5_hit_score_enabled = true,
    bf5_text_scale = 100,

    bf1_display_mode = "banner",
    bf1_value_mode = "score",
    bf1_victim_color_mode = "bf1_red",
    bf1_icon_color_mode = "classic",
    bf1_boss_icon_enabled = true,
    kill_icon_transparency_bf1 = 100,
    bf1_bg_opacity = 48,
    bf1_normal_color_r = 255, bf1_normal_color_g = 255, bf1_normal_color_b = 255,
    bf1_headshot_color_r = 232, bf1_headshot_color_g = 185, bf1_headshot_color_b = 7,
    bf1_elite_color_r = 255, bf1_elite_color_g = 210, bf1_elite_color_b = 55,
    bf1_special_color_r = 220, bf1_special_color_g = 70, bf1_special_color_b = 255,
    bf1_boss_color_r = 255, bf1_boss_color_g = 255, bf1_boss_color_b = 255,
    kill_icon_vertical_position_bf1 = 75,
    kill_icon_horizontal_position_bf1 = 50,
    kill_icon_size_bf1 = 10,
    kill_icon_duration_bf1 = "25",

    kill_icon_transparency_CF = 100,
    kill_icon_size_CF = 10,
    kill_icon_vertical_position_CF = 0,
    kill_icon_horizontal_position_CF = 50,

    valorant_emblem_style = "skull",
    valorant_particle_fx_enabled = true,
    kill_icon_transparency_valorant = 100,
    kill_icon_size_valorant = 10,
    kill_icon_vertical_position_valorant = 15,
    kill_icon_horizontal_position_valorant = 50,

    hitmarker_enabled = false,
    hitmarker_style = "tactical",
    hitmarker_animation_mode = "mechanical",
    hitmarker_size = 100,
    hitmarker_opacity = 100,
    hitmarker_duration = 35,
    hitmarker_follow_crosshair = true,
    hitmarker_color_normal_r = 255, hitmarker_color_normal_g = 255, hitmarker_color_normal_b = 255,
    hitmarker_color_weakspot_r = 255, hitmarker_color_weakspot_g = 255, hitmarker_color_weakspot_b = 255,
    hitmarker_color_crit_r = 255, hitmarker_color_crit_g = 165, hitmarker_color_crit_b = 0,
    hitmarker_color_armor_reduced_r = 163, hitmarker_color_armor_reduced_g = 226, hitmarker_color_armor_reduced_b = 255,
    hitmarker_color_armor_blocked_r = 96, hitmarker_color_armor_blocked_g = 165, hitmarker_color_armor_blocked_b = 255,
    hitmarker_color_kill_normal_r = 255, hitmarker_color_kill_normal_g = 48, hitmarker_color_kill_normal_b = 48,
    hitmarker_color_kill_elite_r = 255, hitmarker_color_kill_elite_g = 210, hitmarker_color_kill_elite_b = 55,
    hitmarker_color_kill_special_r = 220, hitmarker_color_kill_special_g = 70, hitmarker_color_kill_special_b = 255,
    hitmarker_color_kill_boss_r = 255, hitmarker_color_kill_boss_g = 20, hitmarker_color_kill_boss_b = 125,

    bf4_feed_enabled = false,
    bf4_feed_direction = "top_down",
    bf4_feed_kill_line_mode = "transform",
    bf4_feed_show_weapon = true,
    bf4_feed_show_victim = true,
    bf4_feed_target = "all",
    bf4_feed_duration = 30,
    bf4_feed_horizontal_position = 50,
    bf4_feed_vertical_position = 35,
    bf4_feed_text_scale = 100,

    lobby_bgm_enabled = false,
    lobby_bgm_volume = 100,

    font_bf4_style = "auto",
    font_bf5_style = "auto",
    font_bf1_style = "auto",
    font_cjk_fallback = "auto",
    hud_draw_layer = "default",
}

local STYLE_PRESETS = {
    {
        id = "bfv_tactical",
        title_loc = "ui_preset_bfv_title",
        desc_loc = "ui_preset_bfv_desc",
        preview_style = "BF5",
        values = {
            enabled = true,
            hit_sound_enabled = true,
            hit_game_normal = "BFV",
            hit_headshot_game = "BFV",
            hit_melee_normal = "BFV",
            hit_melee_headshot = "BFV",
            kill_sound_enabled = true,
            killstreak_sound_style = "off",
            boss_kill_sound_enabled = true,
            kill_game_normal = "BFV",
            kill_headshot_game = "BFV",
            kill_headshot_use_normal = false,
            kill_elite_game = "INHERIT",
            kill_elite_sound_variant = "auto",
            kill_special_game = "INHERIT",
            kill_special_sound_variant = "auto",
            kill_icon_enabled = true,
            kill_icon_style = "BF5",
            bf5_icon_color_mode = "classic",
            bf5_boss_icon_enabled = true,
            bf5_text_feedback_enabled = true,
            bf5_hit_score_enabled = true,
            hitmarker_enabled = true,
            hitmarker_style = "tactical",
            hitmarker_animation_mode = "mechanical",
            bf4_feed_enabled = false,
        },
    },
    {
        id = "bf1_immersion",
        title_loc = "ui_preset_bf1_title",
        desc_loc = "ui_preset_bf1_desc",
        preview_style = "BF1",
        values = {
            enabled = true,
            hit_sound_enabled = true,
            hit_game_normal = "BF1",
            hit_headshot_game = "BF1",
            hit_melee_normal = "BF1",
            hit_melee_headshot = "BF1",
            kill_sound_enabled = true,
            killstreak_sound_style = "off",
            boss_kill_sound_enabled = true,
            kill_game_normal = "BF1",
            kill_headshot_game = "BF1",
            kill_headshot_use_normal = false,
            kill_elite_game = "INHERIT",
            kill_elite_sound_variant = "auto",
            kill_special_game = "INHERIT",
            kill_special_sound_variant = "auto",
            kill_icon_enabled = true,
            kill_icon_style = "BF1",
            bf1_display_mode = "banner",
            bf1_value_mode = "score",
            bf1_victim_color_mode = "bf1_red",
            bf1_icon_color_mode = "classic",
            bf1_boss_icon_enabled = true,
            hitmarker_enabled = true,
            hitmarker_style = "darktide_enhanced",
            hitmarker_animation_mode = "classic_scale",
            bf4_feed_enabled = false,
        },
    },
    {
        id = "cf_killstreak",
        title_loc = "ui_preset_cf_title",
        desc_loc = "ui_preset_cf_desc",
        preview_style = "CF",
        values = {
            enabled = true,
            killstreak_enabled = true,
            cf_killstreak_reset_time = 20,
            cf_killstreak_max = 13,
            hit_sound_enabled = true,
            hit_game_normal = "CODMW2019",
            hit_headshot_game = "CODMW2019",
            kill_sound_enabled = true,
            killstreak_sound_style = "CF",
            cf_kill_voice = "male",
            boss_kill_sound_enabled = true,
            kill_icon_enabled = true,
            kill_icon_style = "CF",
            hitmarker_enabled = true,
            hitmarker_style = "tactical",
            bf4_feed_enabled = false,
        },
    },
    {
        id = "valorant_killstreak",
        title_loc = "ui_preset_val_title",
        desc_loc = "ui_preset_val_desc",
        preview_style = "Valorant",
        values = {
            enabled = true,
            killstreak_enabled = true,
            cf_killstreak_reset_time = 22,
            cf_killstreak_max = 10,
            hit_sound_enabled = true,
            hit_game_normal = "TheFinals",
            hit_headshot_game = "TheFinals",
            kill_sound_enabled = true,
            killstreak_sound_style = "Valorant",
            valorant_ui_fx_enabled = true,
            kill_icon_enabled = true,
            kill_icon_style = "Valorant",
            valorant_emblem_style = "skull",
            valorant_particle_fx_enabled = true,
            hitmarker_enabled = true,
            hitmarker_style = "bf2042",
            hitmarker_animation_mode = "mechanical",
            bf4_feed_enabled = false,
        },
    },
    {
        id = "bf4_pure_feed",
        title_loc = "ui_preset_bf4_title",
        desc_loc = "ui_preset_bf4_desc",
        preview_style = "bf4_feed",
        values = {
            enabled = true,
            killstreak_enabled = true,
            hit_sound_enabled = true,
            hit_game_normal = "BF2042",
            hit_headshot_game = "BF2042",
            kill_sound_enabled = true,
            killstreak_sound_style = "off",
            kill_game_normal = "BF1",
            kill_headshot_game = "BFV",
            kill_icon_enabled = false,
            hitmarker_enabled = true,
            hitmarker_style = "bf2042",
            hitmarker_animation_mode = "mechanical",
            bf4_feed_enabled = true,
            bf4_feed_direction = "top_down",
            bf4_feed_kill_line_mode = "transform",
            bf4_feed_show_weapon = true,
            bf4_feed_show_victim = true,
        },
    },
}

local function get_val(id)
    local val = HKS and HKS.get and HKS:get(id)
    if val == nil then
        return DEFAULTS[id]
    end
    return val
end

local function is_master_off()
    return get_val("enabled") == false
end

local function is_hit_off()
    return is_master_off() or get_val("hit_sound_enabled") == false
end

local function is_kill_off()
    return is_master_off() or get_val("kill_sound_enabled") == false
end

local function is_streak_sound_active()
    return get_val("killstreak_enabled") ~= false and (get_val("killstreak_sound_style") or "off") ~= "off"
end

local function is_icon_off()
    return is_master_off() or get_val("kill_icon_enabled") == false
end

local function is_hm_off()
    return is_master_off() or get_val("hitmarker_enabled") ~= true
end

local function is_bf4_off()
    return is_master_off() or get_val("bf4_feed_enabled") ~= true
end

local function fmt_pct(v)
    return tostring(math.floor((tonumber(v) or 0) + 0.5)) .. "%"
end

local function fmt_tenths_sec(v)
    return string.format("%.1fs", (tonumber(v) or 0) / 10)
end

local function fmt_hundredths_sec(v)
    return string.format("%.2fs", (tonumber(v) or 0) / 100)
end

local function fmt_scale_x(v)
    return string.format("%.1fx", (tonumber(v) or 10) / 10)
end

local function fmt_int(v)
    return tostring(math.floor((tonumber(v) or 0) + 0.5))
end

local function fmt_ms(v)
    return string.format("%dms", math.floor((tonumber(v) or 35) + 0.5))
end

local function make_color_item(id, r_id, g_id, b_id, label_loc, desc_loc, preview_event, is_hm, dim_fn)
    return {
        id = id,
        type = "color",
        r = r_id,
        g = g_id,
        b = b_id,
        label_loc = label_loc,
        desc_loc = desc_loc,
        preview_event = preview_event,
        is_hm = is_hm == true,
        dim_if = dim_fn,
    }
end

local CATEGORIES = {
    {
        id = "general",
        num = "01",
        title_loc = "ui_cat_general",
        sub_loc = "ui_cat_general_sub",
        status_key = "enabled",
        sections = {
            {
                title_loc = "ui_sec_master",
                items = {
                    {id = "enabled", type = "toggle", label_loc = "enabled", desc_loc = "ui_desc_master"},
                    {
                        id = "killstreak_enabled",
                        type = "toggle",
                        label_loc = "killstreak_enabled",
                        desc_loc = "ui_desc_killstreak",
                        dim_if = is_master_off,
                    },
                    {
                        id = "hud_draw_layer",
                        type = "cycle",
                        options = HUD_DRAW_LAYER_OPTIONS,
                        label_loc = "hud_draw_layer",
                        desc_loc = "hud_draw_layer_tooltip",
                        dim_if = is_master_off,
                    },
                },
            },
            {
                title_loc = "ui_sec_killstreak_window",
                items = {
                    {
                        id = "cf_killstreak_reset_time",
                        type = "slider",
                        min = 10, max = 30, step = 1,
                        format = fmt_tenths_sec,
                        label_loc = "cf_killstreak_reset_time",
                        desc_loc = "ui_desc_ks_window",
                        dim_if = function()
                            return is_master_off() or get_val("killstreak_enabled") == false
                        end,
                    },
                    {
                        id = "cf_killstreak_max",
                        type = "slider",
                        min = 10, max = 30, step = 1,
                        format = fmt_int,
                        label_loc = "cf_killstreak_max",
                        desc_loc = "ui_desc_ks_max",
                        dim_if = function()
                            return is_master_off() or get_val("killstreak_enabled") == false
                        end,
                    },
                },
            },
        },
    },
    {
        id = "hit_sound",
        num = "02",
        title_loc = "ui_cat_hit_sound",
        sub_loc = "ui_cat_hit_sound_sub",
        status_key = "hit_sound_enabled",
        sections = {
            {
                title_loc = "ui_sec_hit_basic",
                items = {
                    {id = "hit_sound_enabled", type = "toggle", label_loc = "hit_sound_enabled", desc_loc = "ui_desc_hit_sound_enabled", dim_if = is_master_off},
                    {id = "hit_volume", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "hit_volume", desc_loc = "ui_desc_hit_volume", dim_if = is_hit_off},
                    {id = "hit_sound_cooldown", type = "slider", min = 20, max = 100, step = 5, format = fmt_ms, label_loc = "hit_sound_cooldown", desc_loc = "ui_desc_hit_sound_cooldown", dim_if = is_hit_off},
                    {id = "hit_target", type = "segment", options = TARGET_OPTIONS, label_loc = "hit_target", desc_loc = "ui_desc_hit_target", dim_if = is_hit_off},
                },
            },
            {
                title_loc = "ui_sec_hit_ranged",
                items = {
                    {id = "hit_game_normal", type = "audio_source", pool = "hit", variant = "normal", sources = HIT_SOURCES, label_loc = "hit_game_normal", desc_loc = "ui_desc_hit_game_normal", dim_if = is_hit_off},
                    {id = "hit_headshot_game", type = "audio_source", pool = "hit", variant = "headshot", sources = HIT_SOURCES, label_loc = "hit_headshot_game", desc_loc = "ui_desc_hit_headshot_game", dim_if = is_hit_off},
                },
            },
            {
                title_loc = "ui_sec_hit_melee",
                items = {
                    {id = "hit_melee", type = "toggle", label_loc = "hit_melee", desc_loc = "ui_desc_hit_melee", dim_if = is_hit_off},
                    {
                        id = "hit_melee_normal", type = "audio_source", pool = "hit", variant = "normal", sources = HIT_SOURCES,
                        label_loc = "hit_melee_normal", desc_loc = "ui_desc_hit_melee_normal",
                        dim_if = function() return is_hit_off() or get_val("hit_melee") == false end,
                    },
                    {
                        id = "hit_melee_headshot", type = "audio_source", pool = "hit", variant = "headshot", sources = HIT_SOURCES,
                        label_loc = "hit_melee_headshot", desc_loc = "ui_desc_hit_melee_headshot",
                        dim_if = function() return is_hit_off() or get_val("hit_melee") == false end,
                    },
                },
            },
            {
                title_loc = "ui_sec_filters_vanilla",
                items = {
                    {id = "hit_dot", type = "toggle", label_loc = "hit_dot", desc_loc = "ui_desc_hit_dot", dim_if = is_hit_off},
                    {id = "companion_hit_sound_enabled", type = "toggle", label_loc = "companion_hit_sound_enabled", desc_loc = "ui_desc_companion_hit_sound", dim_if = is_hit_off},
                    {id = "game_hit_sound_enabled", type = "toggle", label_loc = "game_hit_sound_enabled", desc_loc = "ui_desc_game_hit_sound", dim_if = is_master_off},
                },
            },
        },
    },
    {
        id = "kill_sound",
        num = "03",
        title_loc = "ui_cat_kill_sound",
        sub_loc = "ui_cat_kill_sound_sub",
        status_key = "kill_sound_enabled",
        sections = {
            {
                title_loc = "ui_sec_kill_basic",
                items = {
                    {id = "kill_sound_enabled", type = "toggle", label_loc = "kill_sound_enabled", desc_loc = "ui_desc_kill_sound_enabled", dim_if = is_master_off},
                    {id = "kill_volume", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_volume", desc_loc = "ui_desc_kill_volume", dim_if = is_kill_off},
                    {id = "kill_headshot_volume", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_headshot_volume", desc_loc = "ui_desc_kill_headshot_volume", dim_if = is_kill_off},
                    {id = "kill_target", type = "segment", options = TARGET_OPTIONS, label_loc = "kill_target", desc_loc = "ui_desc_kill_target", dim_if = is_kill_off},
                },
            },
            {
                title_loc = "ui_sec_kill_streak_boss",
                items = {
                    {id = "killstreak_sound_style", type = "segment", options = KILLSTREAK_SOUND_STYLE_OPTIONS, label_loc = "killstreak_sound_style", desc_loc = "ui_desc_killstreak_sound_style", dim_if = is_kill_off},
                    {
                        id = "cf_kill_voice", type = "segment", options = CF_VOICE_OPTIONS,
                        label_loc = "cf_kill_voice", desc_loc = "ui_desc_cf_kill_voice",
                        dim_if = function()
                            return is_kill_off() or get_val("killstreak_enabled") == false or get_val("killstreak_sound_style") ~= "CF"
                        end,
                    },
                    {
                        id = "valorant_ui_fx_enabled", type = "toggle",
                        label_loc = "valorant_ui_fx_enabled", desc_loc = "ui_desc_valorant_ui_fx",
                        dim_if = function()
                            return is_kill_off() or get_val("killstreak_enabled") == false or get_val("killstreak_sound_style") ~= "Valorant"
                        end,
                    },
                    {
                        id = "boss_kill_sound_enabled", type = "toggle",
                        label_loc = "boss_kill_sound_enabled", desc_loc = "boss_kill_sound_enabled_tooltip",
                        dim_if = function() return is_kill_off() or is_streak_sound_active() end,
                    },
                },
            },
            {
                title_loc = "ui_sec_kill_sources",
                items = {
                    {
                        id = "kill_game_normal", type = "audio_source", pool = "kill", variant = "normal", sources = KILL_SOURCES,
                        label_loc = "kill_game_normal", desc_loc = "ui_desc_kill_game_normal",
                        dim_if = function() return is_kill_off() or is_streak_sound_active() end,
                    },
                    {
                        id = "kill_headshot_game", type = "audio_source", pool = "kill", variant = "headshot", sources = KILL_SOURCES,
                        label_loc = "kill_headshot_game", desc_loc = "ui_desc_kill_headshot_game",
                        dim_if = function() return is_kill_off() or is_streak_sound_active() end,
                    },
                    {
                        id = "kill_headshot_use_normal", type = "toggle",
                        label_loc = "kill_headshot_use_normal", desc_loc = "ui_desc_kill_headshot_use_normal",
                        dim_if = function()
                            return is_kill_off() or (get_val("killstreak_enabled") ~= false and get_val("killstreak_sound_style") == "Valorant")
                        end,
                    },
                    {
                        id = "kill_elite_game", type = "audio_source", pool = "kill", variant = "normal",
                        variant_setting_id = "kill_elite_sound_variant", sources = TIER_KILL_SOURCES,
                        label_loc = "kill_elite_game", desc_loc = "ui_desc_kill_elite_game",
                        dim_if = function() return is_kill_off() or is_streak_sound_active() end,
                    },
                    {
                        id = "kill_elite_sound_variant", type = "segment", options = TIER_KILL_VARIANT_OPTIONS,
                        label_loc = "kill_elite_sound_variant", desc_loc = "ui_desc_kill_elite_sound_variant",
                        dim_if = function()
                            local src = get_val("kill_elite_game")
                            return is_kill_off() or is_streak_sound_active() or src == nil or src == "" or src == "INHERIT"
                        end,
                    },
                    {
                        id = "kill_special_game", type = "audio_source", pool = "kill", variant = "normal",
                        variant_setting_id = "kill_special_sound_variant", sources = TIER_KILL_SOURCES,
                        label_loc = "kill_special_game", desc_loc = "ui_desc_kill_special_game",
                        dim_if = function() return is_kill_off() or is_streak_sound_active() end,
                    },
                    {
                        id = "kill_special_sound_variant", type = "segment", options = TIER_KILL_VARIANT_OPTIONS,
                        label_loc = "kill_special_sound_variant", desc_loc = "ui_desc_kill_special_sound_variant",
                        dim_if = function()
                            local src = get_val("kill_special_game")
                            return is_kill_off() or is_streak_sound_active() or src == nil or src == "" or src == "INHERIT"
                        end,
                    },
                },
            },
            {
                title_loc = "ui_sec_filters_vanilla",
                items = {
                    {id = "kill_melee_sound_enabled", type = "toggle", label_loc = "kill_melee_sound_enabled", desc_loc = "ui_desc_kill_melee_sound", dim_if = is_kill_off},
                    {id = "kill_dot", type = "toggle", label_loc = "kill_dot", desc_loc = "ui_desc_kill_dot", dim_if = is_kill_off},
                    {id = "companion_kill_sound_enabled", type = "toggle", label_loc = "companion_kill_sound_enabled", desc_loc = "ui_desc_companion_kill_sound", dim_if = is_kill_off},
                    {id = "game_kill_sound_enabled", type = "toggle", label_loc = "game_kill_sound_enabled", desc_loc = "ui_desc_game_kill_sound", dim_if = is_master_off},
                },
            },
        },
    },
    {
        id = "icons",
        num = "04",
        title_loc = "ui_cat_icons",
        sub_loc = "ui_cat_icons_sub",
        status_key = "kill_icon_enabled",
        has_subtabs = true,
        shared_section = {
            title_loc = "ui_sec_icon_shared",
            items = {
                {id = "kill_icon_enabled", type = "toggle", label_loc = "kill_icon_enabled", desc_loc = "ui_desc_kill_icon_enabled", dim_if = is_master_off},
                {id = "kill_icon_style", type = "segment", options = KILL_ICON_STYLE_OPTIONS, label_loc = "kill_icon_style", desc_loc = "ui_desc_kill_icon_style", dim_if = is_icon_off},
                {id = "kill_icon_target", type = "segment", options = TARGET_OPTIONS, label_loc = "kill_icon_target", desc_loc = "ui_desc_kill_icon_target", dim_if = is_icon_off},
                {id = "kill_dot_icon", type = "toggle", label_loc = "kill_dot_icon", desc_loc = "ui_desc_kill_dot_icon", dim_if = is_icon_off},
                {id = "companion_kill_icon_enabled", type = "toggle", label_loc = "companion_kill_icon_enabled", desc_loc = "ui_desc_companion_kill_icon", dim_if = is_icon_off},
            },
        },
        subtab_order = {"BF5", "BF1", "CF", "Valorant"},
        subtabs = {
            BF5 = {
                label_loc = "BF5",
                sections = {
                    {
                        title_loc = "ui_sec_bfv_mode",
                        items = {
                            {id = "bf5_icon_color_mode", type = "segment", options = ICON_COLOR_MODE_OPTIONS, label_loc = "bf5_icon_color_mode", desc_loc = "icon_color_mode_tooltip", dim_if = is_icon_off},
                            {id = "bf5_boss_icon_enabled", type = "toggle", label_loc = "bf5_boss_icon_enabled", desc_loc = "ui_desc_bf5_boss_icon", dim_if = is_icon_off},
                            {id = "bf5_icon_flow_direction", type = "segment", options = BF5_ICON_FLOW_OPTIONS, label_loc = "bf5_icon_flow_direction", desc_loc = "ui_desc_bf5_icon_flow_direction", dim_if = is_icon_off},
                        },
                    },
                    {
                        title_loc = "ui_sec_bfv_colors",
                        items = {
                            make_color_item("bf5_color_normal", "kill_icon_normal_color_r", "kill_icon_normal_color_g", "kill_icon_normal_color_b", "ui_col_normal", "ui_desc_bf5_col_normal", "kill_normal", false, is_icon_off),
                            make_color_item("bf5_color_headshot", "kill_icon_headshot_color_r", "kill_icon_headshot_color_g", "kill_icon_headshot_color_b", "ui_col_headshot", "ui_desc_bf5_col_headshot", "kill_headshot", false, function()
                                return is_icon_off() or get_val("bf5_icon_color_mode") ~= "classic"
                            end),
                            make_color_item("bf5_color_elite", "kill_icon_elite_color_r", "kill_icon_elite_color_g", "kill_icon_elite_color_b", "ui_col_elite", "ui_desc_bf5_col_elite", "kill_elite", false, function()
                                return is_icon_off() or get_val("bf5_icon_color_mode") ~= "enemy_tier"
                            end),
                            make_color_item("bf5_color_special", "kill_icon_special_color_r", "kill_icon_special_color_g", "kill_icon_special_color_b", "ui_col_special", "ui_desc_bf5_col_special", "kill_special", false, function()
                                return is_icon_off() or get_val("bf5_icon_color_mode") ~= "enemy_tier"
                            end),
                            make_color_item("bf5_color_boss", "kill_icon_boss_color_r", "kill_icon_boss_color_g", "kill_icon_boss_color_b", "ui_col_boss", "ui_desc_bf5_col_boss", "kill_boss", false, function()
                                return is_icon_off() or (get_val("bf5_boss_icon_enabled") == false and get_val("bf5_icon_color_mode") ~= "enemy_tier")
                            end),
                        },
                    },
                    {
                        title_loc = "ui_sec_layout_duration",
                        items = {
                            {id = "kill_icon_transparency", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_transparency", desc_loc = "ui_desc_icon_opacity", dim_if = is_icon_off},
                            {id = "kill_icon_size", type = "slider", min = 5, max = 20, step = 1, format = fmt_scale_x, label_loc = "kill_icon_size", desc_loc = "ui_desc_icon_size", dim_if = is_icon_off},
                            {id = "kill_icon_duration", type = "cycle", options = DURATION_BFV_OPTIONS, label_loc = "kill_icon_duration", desc_loc = "ui_desc_bf5_duration", dim_if = is_icon_off},
                            {id = "kill_icon_horizontal_position", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_horizontal_position", desc_loc = "ui_desc_icon_pos_x", dim_if = is_icon_off},
                            {id = "kill_icon_vertical_position", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_vertical_position", desc_loc = "ui_desc_icon_pos_y", dim_if = is_icon_off},
                        },
                    },
                    {
                        title_loc = "ui_sec_bfv_text",
                        items = {
                            {id = "bf5_text_feedback_enabled", type = "toggle", label_loc = "bf5_text_feedback_enabled", desc_loc = "ui_desc_bf5_text_enabled", dim_if = is_icon_off},
                            {
                                id = "bf5_hit_score_enabled", type = "toggle", label_loc = "bf5_hit_score_enabled", desc_loc = "ui_desc_bf5_hit_score",
                                dim_if = function() return is_icon_off() or get_val("bf5_text_feedback_enabled") == false end,
                            },
                            {
                                id = "bf5_text_scale", type = "slider", min = 50, max = 150, step = 5, format = fmt_pct,
                                label_loc = "bf5_text_scale", desc_loc = "ui_desc_bf5_text_scale",
                                dim_if = function() return is_icon_off() or get_val("bf5_text_feedback_enabled") == false end,
                            },
                        },
                    },
                },
            },
            BF1 = {
                label_loc = "BF1_style",
                sections = {
                    {
                        title_loc = "ui_sec_bf1_banner",
                        items = {
                            {id = "bf1_display_mode", type = "segment", options = BF1_DISPLAY_MODE_OPTIONS, label_loc = "bf1_display_mode", desc_loc = "ui_desc_bf1_display_mode", dim_if = is_icon_off},
                            {
                                id = "bf1_value_mode", type = "segment", options = BF1_VALUE_MODE_OPTIONS, label_loc = "bf1_value_mode", desc_loc = "ui_desc_bf1_value_mode",
                                dim_if = function() return is_icon_off() or get_val("bf1_display_mode") == "icon_only" end,
                            },
                            {
                                id = "bf1_victim_color_mode", type = "segment", options = BF1_VICTIM_COLOR_OPTIONS, label_loc = "bf1_victim_color_mode", desc_loc = "ui_desc_bf1_victim_color",
                                dim_if = function() return is_icon_off() or get_val("bf1_display_mode") == "icon_only" end,
                            },
                            {id = "bf1_icon_color_mode", type = "segment", options = ICON_COLOR_MODE_OPTIONS, label_loc = "bf1_icon_color_mode", desc_loc = "icon_color_mode_tooltip", dim_if = is_icon_off},
                            {id = "bf1_boss_icon_enabled", type = "toggle", label_loc = "bf1_boss_icon_enabled", desc_loc = "ui_desc_bf1_boss_icon", dim_if = is_icon_off},
                        },
                    },
                    {
                        title_loc = "ui_sec_bf1_colors",
                        items = {
                            make_color_item("bf1_color_normal", "bf1_normal_color_r", "bf1_normal_color_g", "bf1_normal_color_b", "ui_col_normal", "ui_desc_bf1_col_normal", "kill_normal", false, is_icon_off),
                            make_color_item("bf1_color_headshot", "bf1_headshot_color_r", "bf1_headshot_color_g", "bf1_headshot_color_b", "ui_col_headshot", "ui_desc_bf1_col_headshot", "kill_headshot", false, function()
                                return is_icon_off() or get_val("bf1_icon_color_mode") ~= "classic"
                            end),
                            make_color_item("bf1_color_elite", "bf1_elite_color_r", "bf1_elite_color_g", "bf1_elite_color_b", "ui_col_elite", "ui_desc_bf1_col_elite", "kill_elite", false, function()
                                return is_icon_off() or get_val("bf1_icon_color_mode") ~= "enemy_tier"
                            end),
                            make_color_item("bf1_color_special", "bf1_special_color_r", "bf1_special_color_g", "bf1_special_color_b", "ui_col_special", "ui_desc_bf1_col_special", "kill_special", false, function()
                                return is_icon_off() or get_val("bf1_icon_color_mode") ~= "enemy_tier"
                            end),
                            make_color_item("bf1_color_boss", "bf1_boss_color_r", "bf1_boss_color_g", "bf1_boss_color_b", "ui_col_boss", "ui_desc_bf1_col_boss", "kill_boss", false, function()
                                return is_icon_off() or (get_val("bf1_boss_icon_enabled") == false and get_val("bf1_icon_color_mode") ~= "enemy_tier")
                            end),
                        },
                    },
                    {
                        title_loc = "ui_sec_layout_duration",
                        items = {
                            {id = "kill_icon_transparency_bf1", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_transparency_bf1", desc_loc = "ui_desc_icon_opacity", dim_if = is_icon_off},
                            {
                                id = "bf1_bg_opacity", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "bf1_bg_opacity", desc_loc = "ui_desc_bf1_bg_opacity",
                                dim_if = function() return is_icon_off() or get_val("bf1_display_mode") == "icon_only" end,
                            },
                            {id = "kill_icon_size_bf1", type = "slider", min = 5, max = 20, step = 1, format = fmt_scale_x, label_loc = "kill_icon_size_bf1", desc_loc = "ui_desc_icon_size", dim_if = is_icon_off},
                            {id = "kill_icon_duration_bf1", type = "cycle", options = DURATION_BF1_OPTIONS, label_loc = "kill_icon_duration_bf1", desc_loc = "ui_desc_bf1_duration", dim_if = is_icon_off},
                            {id = "kill_icon_horizontal_position_bf1", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_horizontal_position_bf1", desc_loc = "ui_desc_icon_pos_x", dim_if = is_icon_off},
                            {id = "kill_icon_vertical_position_bf1", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_vertical_position_bf1", desc_loc = "ui_desc_icon_pos_y", dim_if = is_icon_off},
                        },
                    },
                },
            },
            CF = {
                label_loc = "CF",
                requires_killstreak = true,
                sections = {
                    {
                        title_loc = "ui_sec_cf_layout",
                        items = {
                            {id = "kill_icon_transparency_CF", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_transparency_CF", desc_loc = "ui_desc_icon_opacity", dim_if = is_icon_off},
                            {id = "kill_icon_size_CF", type = "slider", min = 5, max = 20, step = 1, format = fmt_scale_x, label_loc = "kill_icon_size_CF", desc_loc = "ui_desc_icon_size", dim_if = is_icon_off},
                            {id = "kill_icon_horizontal_position_CF", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_horizontal_position_CF", desc_loc = "ui_desc_icon_pos_x", dim_if = is_icon_off},
                            {id = "kill_icon_vertical_position_CF", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_vertical_position_CF", desc_loc = "ui_desc_icon_pos_y", dim_if = is_icon_off},
                        },
                    },
                },
            },
            Valorant = {
                label_loc = "Valorant",
                requires_killstreak = true,
                sections = {
                    {
                        title_loc = "ui_sec_val_emblem",
                        items = {
                            {id = "valorant_emblem_style", type = "segment", options = VALORANT_EMBLEM_OPTIONS, label_loc = "valorant_emblem_style", desc_loc = "ui_desc_val_emblem_style", dim_if = is_icon_off},
                            {id = "valorant_particle_fx_enabled", type = "toggle", label_loc = "valorant_particle_fx_enabled", desc_loc = "ui_desc_val_particle_fx", dim_if = is_icon_off},
                        },
                    },
                    {
                        title_loc = "ui_sec_layout_duration",
                        items = {
                            {id = "kill_icon_transparency_valorant", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_transparency_valorant", desc_loc = "ui_desc_icon_opacity", dim_if = is_icon_off},
                            {id = "kill_icon_size_valorant", type = "slider", min = 5, max = 20, step = 1, format = fmt_scale_x, label_loc = "kill_icon_size_valorant", desc_loc = "ui_desc_icon_size", dim_if = is_icon_off},
                            {id = "kill_icon_horizontal_position_valorant", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_horizontal_position_valorant", desc_loc = "ui_desc_icon_pos_x", dim_if = is_icon_off},
                            {id = "kill_icon_vertical_position_valorant", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "kill_icon_vertical_position_valorant", desc_loc = "ui_desc_icon_pos_y", dim_if = is_icon_off},
                        },
                    },
                },
            },
        },
    },
    {
        id = "hitmarker",
        num = "05",
        title_loc = "ui_cat_hitmarker",
        sub_loc = "ui_cat_hitmarker_sub",
        status_key = "hitmarker_enabled",
        sections = {
            {
                title_loc = "ui_sec_hm_style",
                items = {
                    {id = "hitmarker_enabled", type = "toggle", label_loc = "hitmarker_enabled", desc_loc = "hitmarker_enabled_tooltip", dim_if = is_master_off},
                    {id = "hitmarker_style", type = "segment", options = HITMARKER_STYLE_OPTIONS, label_loc = "hitmarker_style", desc_loc = "ui_desc_hm_style", dim_if = is_hm_off},
                    {id = "hitmarker_animation_mode", type = "segment", options = HITMARKER_ANIM_OPTIONS, label_loc = "hitmarker_animation_mode", desc_loc = "hitmarker_animation_mode_tooltip", dim_if = is_hm_off},
                    {id = "hitmarker_size", type = "slider", min = 50, max = 300, step = 5, format = fmt_pct, label_loc = "hitmarker_size", desc_loc = "hitmarker_size_tooltip", dim_if = is_hm_off},
                    {id = "hitmarker_opacity", type = "slider", min = 10, max = 100, step = 5, format = fmt_pct, label_loc = "hitmarker_opacity", desc_loc = "ui_desc_hm_opacity", dim_if = is_hm_off},
                    {id = "hitmarker_duration", type = "slider", min = 15, max = 100, step = 5, format = fmt_hundredths_sec, label_loc = "hitmarker_duration", desc_loc = "hitmarker_duration_tooltip", dim_if = is_hm_off},
                    {id = "hitmarker_follow_crosshair", type = "toggle", label_loc = "hitmarker_follow_crosshair", desc_loc = "hitmarker_follow_crosshair_tooltip", dim_if = is_hm_off},
                },
            },
            {
                title_loc = "ui_sec_hm_hit_colors",
                items = {
                    make_color_item("hm_col_normal", "hitmarker_color_normal_r", "hitmarker_color_normal_g", "hitmarker_color_normal_b", "ui_col_hm_normal", "ui_desc_hm_col_normal", "hit_normal", true, is_hm_off),
                    make_color_item("hm_col_weakspot", "hitmarker_color_weakspot_r", "hitmarker_color_weakspot_g", "hitmarker_color_weakspot_b", "ui_col_hm_weakspot", "ui_desc_hm_col_weakspot", "hit_headshot", true, is_hm_off),
                    make_color_item("hm_col_crit", "hitmarker_color_crit_r", "hitmarker_color_crit_g", "hitmarker_color_crit_b", "ui_col_hm_crit", "ui_desc_hm_col_crit", "hit_crit", true, is_hm_off),
                    make_color_item("hm_col_ar", "hitmarker_color_armor_reduced_r", "hitmarker_color_armor_reduced_g", "hitmarker_color_armor_reduced_b", "ui_col_hm_ar", "ui_desc_hm_col_ar", "hit_armor_reduced", true, is_hm_off),
                    make_color_item("hm_col_ab", "hitmarker_color_armor_blocked_r", "hitmarker_color_armor_blocked_g", "hitmarker_color_armor_blocked_b", "ui_col_hm_ab", "ui_desc_hm_col_ab", "hit_armor_blocked", true, is_hm_off),
                },
            },
            {
                title_loc = "ui_sec_hm_kill_colors",
                items = {
                    make_color_item("hm_col_kn", "hitmarker_color_kill_normal_r", "hitmarker_color_kill_normal_g", "hitmarker_color_kill_normal_b", "ui_col_hm_kn", "ui_desc_hm_col_kn", "kill_normal", true, is_hm_off),
                    make_color_item("hm_col_ke", "hitmarker_color_kill_elite_r", "hitmarker_color_kill_elite_g", "hitmarker_color_kill_elite_b", "ui_col_hm_ke", "ui_desc_hm_col_ke", "kill_elite", true, is_hm_off),
                    make_color_item("hm_col_ks", "hitmarker_color_kill_special_r", "hitmarker_color_kill_special_g", "hitmarker_color_kill_special_b", "ui_col_hm_ks", "ui_desc_hm_col_ks", "kill_special", true, is_hm_off),
                    make_color_item("hm_col_kb", "hitmarker_color_kill_boss_r", "hitmarker_color_kill_boss_g", "hitmarker_color_kill_boss_b", "ui_col_hm_kb", "ui_desc_hm_col_kb", "kill_boss", true, is_hm_off),
                },
            },
        },
    },
    {
        id = "bf4_feed",
        num = "06",
        title_loc = "ui_cat_bf4_feed",
        sub_loc = "ui_cat_bf4_feed_sub",
        status_key = "bf4_feed_enabled",
        sections = {
            {
                title_loc = "ui_sec_bf4_mode",
                items = {
                    {id = "bf4_feed_enabled", type = "toggle", label_loc = "bf4_feed_enabled", desc_loc = "ui_desc_bf4_enabled", dim_if = is_master_off},
                    {id = "bf4_feed_direction", type = "segment", options = BF4_DIRECTION_OPTIONS, label_loc = "bf4_feed_direction", desc_loc = "ui_desc_bf4_direction", dim_if = is_bf4_off},
                    {id = "bf4_feed_kill_line_mode", type = "segment", options = BF4_LINE_MODE_OPTIONS, label_loc = "bf4_feed_kill_line_mode", desc_loc = "ui_desc_bf4_line_mode", dim_if = is_bf4_off},
                    {id = "bf4_feed_show_weapon", type = "toggle", label_loc = "bf4_feed_show_weapon", desc_loc = "ui_desc_bf4_show_weapon", dim_if = is_bf4_off},
                    {id = "bf4_feed_show_victim", type = "toggle", label_loc = "bf4_feed_show_victim", desc_loc = "ui_desc_bf4_show_victim", dim_if = is_bf4_off},
                    {id = "bf4_feed_target", type = "segment", options = TARGET_OPTIONS, label_loc = "bf4_feed_target", desc_loc = "ui_desc_bf4_target", dim_if = is_bf4_off},
                },
            },
            {
                title_loc = "ui_sec_layout_duration",
                items = {
                    {id = "bf4_feed_duration", type = "slider", min = 10, max = 30, step = 1, format = fmt_tenths_sec, label_loc = "bf4_feed_duration", desc_loc = "ui_desc_bf4_duration", dim_if = is_bf4_off},
                    {id = "bf4_feed_text_scale", type = "slider", min = 50, max = 150, step = 5, format = fmt_pct, label_loc = "bf4_feed_text_scale", desc_loc = "ui_desc_bf4_text_scale", dim_if = is_bf4_off},
                    {id = "bf4_feed_horizontal_position", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "bf4_feed_horizontal_position", desc_loc = "ui_desc_bf4_pos_x", dim_if = is_bf4_off},
                    {id = "bf4_feed_vertical_position", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct, label_loc = "bf4_feed_vertical_position", desc_loc = "ui_desc_bf4_pos_y", dim_if = is_bf4_off},
                },
            },
        },
    },
    {
        id = "bgm_custom",
        num = "07",
        title_loc = "ui_cat_bgm_custom",
        sub_loc = "ui_cat_bgm_custom_sub",
        status_key = "lobby_bgm_enabled",
        sections = {
            {
                title_loc = "ui_sec_lobby_bgm",
                items = {
                    {id = "lobby_bgm_enabled", type = "toggle", label_loc = "lobby_bgm_enabled", desc_loc = "lobby_bgm_enabled_tooltip", dim_if = is_master_off},
                    {
                        id = "lobby_bgm_volume", type = "slider", min = 0, max = 100, step = 5, format = fmt_pct,
                        label_loc = "lobby_bgm_volume", desc_loc = "ui_desc_lobby_bgm_volume",
                        dim_if = function() return is_master_off() or get_val("lobby_bgm_enabled") ~= true end,
                    },
                    {id = "action_bgm_preview", type = "action", action = "toggle_bgm", label_loc = "ui_action_bgm_play", desc_loc = "ui_action_bgm_desc"},
                },
            },
            {
                title_loc = "ui_sec_user_audio_diag",
                items = {
                    {id = "diag_backends", type = "info", info_kind = "backends", label_loc = "ui_diag_backends", desc_loc = "ui_diag_backends_desc"},
                    {id = "diag_user_audio", type = "info", info_kind = "user_audio", label_loc = "ui_diag_user_audio", desc_loc = "ui_diag_user_audio_desc"},
                    {id = "action_rescan_user_audio", type = "action", action = "rescan_user_audio", label_loc = "ui_action_rescan", desc_loc = "ui_action_rescan_desc"},
                    {id = "action_test_custom_hit", type = "action", action = "test_custom_hit", label_loc = "ui_action_test_custom_hit", desc_loc = "ui_action_test_custom_hit_desc"},
                    {id = "action_test_custom_kill", type = "action", action = "test_custom_kill", label_loc = "ui_action_test_custom_kill", desc_loc = "ui_action_test_custom_kill_desc"},
                },
            },
        },
    },
    {
        id = "fonts",
        num = "08",
        title_loc = "ui_cat_fonts",
        sub_loc = "ui_cat_fonts_sub",
        sections = {
            {
                title_loc = "ui_sec_font_styles",
                items = {
                    {id = "font_bf4_style", type = "cycle", options = FONT_STYLE_OPTIONS, label_loc = "font_bf4_style", desc_loc = "font_bf4_style_tooltip", dim_if = is_master_off},
                    {id = "font_bf5_style", type = "cycle", options = FONT_STYLE_OPTIONS, label_loc = "font_bf5_style", desc_loc = "font_bf5_style_tooltip", dim_if = is_master_off},
                    {id = "font_bf1_style", type = "cycle", options = FONT_STYLE_OPTIONS, label_loc = "font_bf1_style", desc_loc = "font_bf1_style_tooltip", dim_if = is_master_off},
                    {id = "font_cjk_fallback", type = "cycle", options = FONT_CJK_OPTIONS, label_loc = "font_cjk_fallback", desc_loc = "font_cjk_fallback_tooltip", dim_if = is_master_off},
                },
            },
            {
                title_loc = "ui_sec_font_user_diag",
                items = {
                    {id = "diag_fonts", type = "info", info_kind = "fonts", label_loc = "ui_diag_fonts", desc_loc = "ui_diag_fonts_desc"},
                    {id = "diag_user_fonts", type = "info", info_kind = "user_fonts", label_loc = "ui_diag_user_fonts", desc_loc = "ui_diag_user_fonts_desc"},
                    {id = "action_rescan_user_fonts", type = "action", action = "rescan_user_fonts", label_loc = "ui_action_rescan_fonts", desc_loc = "ui_action_rescan_fonts_desc"},
                },
            },
        },
    },
}

local CALIBRATION_SPECS = {
    BF5 = {
        title_loc = "BF5",
        sliders = {
            {id = "kill_icon_horizontal_position", label_loc = "kill_icon_horizontal_position", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_vertical_position", label_loc = "kill_icon_vertical_position", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_size", label_loc = "kill_icon_size", min = 5, max = 20, step = 1, format = fmt_scale_x},
            {id = "kill_icon_transparency", label_loc = "kill_icon_transparency", min = 0, max = 100, step = 5, format = fmt_pct},
        },
    },
    BF1 = {
        title_loc = "BF1_style",
        sliders = {
            {id = "kill_icon_horizontal_position_bf1", label_loc = "kill_icon_horizontal_position_bf1", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_vertical_position_bf1", label_loc = "kill_icon_vertical_position_bf1", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_size_bf1", label_loc = "kill_icon_size_bf1", min = 5, max = 20, step = 1, format = fmt_scale_x},
            {id = "kill_icon_transparency_bf1", label_loc = "kill_icon_transparency_bf1", min = 0, max = 100, step = 5, format = fmt_pct},
        },
    },
    CF = {
        title_loc = "CF",
        sliders = {
            {id = "kill_icon_horizontal_position_CF", label_loc = "kill_icon_horizontal_position_CF", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_vertical_position_CF", label_loc = "kill_icon_vertical_position_CF", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_size_CF", label_loc = "kill_icon_size_CF", min = 5, max = 20, step = 1, format = fmt_scale_x},
            {id = "kill_icon_transparency_CF", label_loc = "kill_icon_transparency_CF", min = 0, max = 100, step = 5, format = fmt_pct},
        },
    },
    Valorant = {
        title_loc = "Valorant",
        sliders = {
            {id = "kill_icon_horizontal_position_valorant", label_loc = "kill_icon_horizontal_position_valorant", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_vertical_position_valorant", label_loc = "kill_icon_vertical_position_valorant", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "kill_icon_size_valorant", label_loc = "kill_icon_size_valorant", min = 5, max = 20, step = 1, format = fmt_scale_x},
            {id = "kill_icon_transparency_valorant", label_loc = "kill_icon_transparency_valorant", min = 0, max = 100, step = 5, format = fmt_pct},
        },
    },
    hitmarker = {
        title_loc = "ui_cat_hitmarker",
        sliders = {
            {id = "hitmarker_size", label_loc = "hitmarker_size", min = 50, max = 300, step = 5, format = fmt_pct},
            {id = "hitmarker_opacity", label_loc = "hitmarker_opacity", min = 10, max = 100, step = 5, format = fmt_pct},
            {id = "hitmarker_duration", label_loc = "hitmarker_duration", min = 15, max = 100, step = 5, format = fmt_hundredths_sec},
            {id = "hit_volume", label_loc = "hit_volume", min = 0, max = 100, step = 5, format = fmt_pct},
        },
    },
    bf4_feed = {
        title_loc = "ui_cat_bf4_feed",
        sliders = {
            {id = "bf4_feed_horizontal_position", label_loc = "bf4_feed_horizontal_position", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "bf4_feed_vertical_position", label_loc = "bf4_feed_vertical_position", min = 0, max = 100, step = 5, format = fmt_pct},
            {id = "bf4_feed_text_scale", label_loc = "bf4_feed_text_scale", min = 50, max = 150, step = 5, format = fmt_pct},
            {id = "bf4_feed_duration", label_loc = "bf4_feed_duration", min = 10, max = 30, step = 1, format = fmt_tenths_sec},
        },
    },
}

local function collect_keys_from_sections(sections, out)
    if not sections then
        return
    end
    for i = 1, #sections do
        local items = sections[i].items
        if items then
            for j = 1, #items do
                local item = items[j]
                if item.type == "color" then
                    out[#out + 1] = item.r
                    out[#out + 1] = item.g
                    out[#out + 1] = item.b
                elseif item.id and DEFAULTS[item.id] ~= nil then
                    out[#out + 1] = item.id
                end
            end
        end
    end
end

Schema.CATEGORIES = CATEGORIES
Schema.DEFAULTS = DEFAULTS
Schema.STYLE_PRESETS = STYLE_PRESETS
Schema.TACTICAL_COLOR_PRESETS = TACTICAL_COLOR_PRESETS
Schema.CALIBRATION_SPECS = CALIBRATION_SPECS
Schema.HIT_SOURCES = HIT_SOURCES
Schema.KILL_SOURCES = KILL_SOURCES
Schema.TIER_KILL_SOURCES = TIER_KILL_SOURCES

Schema.get_category = function(cat_id)
    for i = 1, #CATEGORIES do
        if CATEGORIES[i].id == cat_id then
            return CATEGORIES[i]
        end
    end
    return CATEGORIES[1]
end

Schema.get_source_label = function(source_id)
    local key = SOURCE_LOC_KEYS[source_id] or source_id
    if HKS and HKS.localize then
        return HKS:localize(key)
    end
    return tostring(source_id)
end

Schema.get_category_keys = function(cat_id, icon_subtab)
    local cat = Schema.get_category(cat_id)
    local keys = {}
    if not cat then
        return keys
    end
    if cat.sections then
        collect_keys_from_sections(cat.sections, keys)
    end
    if cat.shared_section then
        collect_keys_from_sections({cat.shared_section}, keys)
    end
    if cat.subtabs then
        if icon_subtab and cat.subtabs[icon_subtab] then
            collect_keys_from_sections(cat.subtabs[icon_subtab].sections, keys)
        else
            for _, sub in pairs(cat.subtabs) do
                collect_keys_from_sections(sub.sections, keys)
            end
        end
    end
    return keys
end

Schema.format_item_value = function(item, val)
    if item.format then
        return item.format(val)
    end
    if item.type == "toggle" then
        return HKS:localize(val and "ui_toggle_on" or "ui_toggle_off")
    end
    if item.type == "audio_source" then
        return Schema.get_source_label(val)
    end
    if item.options then
        for i = 1, #item.options do
            if item.options[i].value == val then
                return HKS:localize(item.options[i].loc)
            end
        end
    end
    return tostring(val)
end

HKS.HitKillSoundsSettingsSchema = Schema
return Schema
