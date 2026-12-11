return {
    mod_name = {
        en = "Hit/Kill Sounds",
        ["zh-cn"] = "命中/击杀音效",
    },
    mod_description = {
        en = "Play hit and kill sounds from different games when hitting or killing enemies in Darktide. Also supports custom hitmarkers, kill icons, UserAudio playlist-based Custom Audio Packs and optional hub BGM.\n\n{#color(0,255,0)}Version v1.6.1{#reset()}  {#color(255,255,0)}Author: m4a1_death-Dawn{#reset()}\n{#color(0,102,255)}Special thanks to EBuyToDeep for the external audio player solution! Thanks to deluxghost for the SimpleAudio + SimpleAssets solution!{#reset()}",
        ["zh-cn"] = "在暗潮中命中或击杀敌人时，播放来自不同游戏的命中和击杀音效，并支持自定义击中反馈、击杀图标、UserAudio 播放清单自定义音频包与可选大厅 BGM。\n\n{#color(0,255,0)}版本 v1.6.1{#reset()}  {#color(255,255,0)}作者: m4a1_death-Dawn{#reset()}\n{#color(0,102,255)}感谢 EBuyToDeep 提供的外部音频播放器方案！感谢 deluxghost 提供的 SimpleAudio + SimpleAssets 方案！{#reset()}",
    },
    -- 主开关
    enabled = {
        en = "Master Switch",
        ["zh-cn"] = "总开关",
    },
    killstreak_enabled = {
        en = "Enable Independent Killstreak Counters",
        ["zh-cn"] = "启用独立连杀计数器",
    },
    -- §11.B 同伴开关（2026-07-01）
    companion_hit_sound_enabled = {
        en = "Enable Companion Hit Sound",
        ["zh-cn"] = "启用同伴命中音效",
    },
    companion_kill_sound_enabled = {
        en = "Enable Companion Kill Sound",
        ["zh-cn"] = "启用同伴击杀音效",
    },
    companion_kill_icon_enabled = {
        en = "Enable Companion Kill Icon",
        ["zh-cn"] = "启用同伴击杀图标",
    },
    -- 分组标题
    general_settings = {
        en = "General Settings",
        ["zh-cn"] = "通用设置",
    },
    bf4_feed_settings = {
        en = "Battlefield 4-style Text Kill Feed",
        ["zh-cn"] = "战地4风格文字击杀信息",
    },
    bf4_feed_enabled = {
        en = "Enable Battlefield 4-style Text Kill Feed",
        ["zh-cn"] = "启用战地4风格文字击杀信息",
    },
    bf4_feed_direction = {
        en = "Text Feed Cascade Direction",
        ["zh-cn"] = "文字信息弹出方向",
    },
    bf4_feed_direction_top_down = {
        en = "Top to Bottom (BF4 Default)",
        ["zh-cn"] = "从上往下弹（战地 4 原版）",
    },
    bf4_feed_direction_bottom_up = {
        en = "Bottom to Top (Classic)",
        ["zh-cn"] = "从下往上弹（旧版）",
    },
    bf4_feed_kill_line_mode = {
        en = "Kill Line Display Mode",
        ["zh-cn"] = "击杀主行显示样式",
    },
    bf4_feed_kill_line_transform = {
        en = "BF4 Two-Stage Transform (Event -> [Weapon] Enemy)",
        ["zh-cn"] = "战地 4 两段变身（事件确认 → [武器] 敌人）",
    },
    bf4_feed_kill_line_direct = {
        en = "Direct ([Weapon] Enemy)",
        ["zh-cn"] = "直接显示（[武器] 敌人）",
    },
    bf4_feed_kill_line_classic = {
        en = "Classic Event Label Only",
        ["zh-cn"] = "经典纯事件标签",
    },
    bf4_feed_show_weapon = {
        en = "Show Weapon / Kill Method Name",
        ["zh-cn"] = "显示武器 / 击杀方式名称",
    },
    bf4_feed_show_victim = {
        en = "Show Victim Enemy Name",
        ["zh-cn"] = "显示被击杀敌人名称",
    },
    bf4_feed_target = {
        en = "BF4 Text Feed Target (BF4 text events only)",
        ["zh-cn"] = "BF4 文字信息生效对象（仅控制 BF4 文字事件）",
    },
    bf4_feed_duration = {
        en = "Text Feed Display Duration (1.0s-3.0s)",
        ["zh-cn"] = "文字信息显示时长（1.0-3.0秒）",
    },
    bf4_feed_horizontal_position = {
        en = "Text Feed Horizontal Position",
        ["zh-cn"] = "文字信息水平位置",
    },
    bf4_feed_vertical_position = {
        en = "Text Feed Vertical Position (0 = Bottom)",
        ["zh-cn"] = "文字信息垂直位置（0为底部）",
    },
    bf4_feed_text_scale = {
        en = "Text Feed Scale (50%%-150%%)",
        ["zh-cn"] = "文字信息缩放（50%%-150%%）",
    },
    hit_sound_settings = {
        en = "Hit Sound Settings",
        ["zh-cn"] = "命中音效设置",
    },
    kill_sound_settings = {
        en = "Kill Sound Settings",
        ["zh-cn"] = "击杀音效设置",
    },
    lobby_bgm_settings = {
        en = "Custom Mourningstar BGM",
        ["zh-cn"] = "哀星号自定义 BGM",
    },
    icon_settings = {
        en = "Icon Settings",
        ["zh-cn"] = "图标设置",
    },
    -- 命中音效设置
    hit_sound_enabled = {
        en = "Enable Hit Sounds",
        ["zh-cn"] = "启用命中音效",
    },
    hit_game = {
        en = "Hit Sound Source Game",
        ["zh-cn"] = "命中音效来源游戏",
    },
    hit_game_normal = {
        en = "Normal Hit Sound Source Game",
        ["zh-cn"] = "普通命中音效来源游戏",
    },
    hit_headshot_game = {
        en = "Headshot Hit Sound Source Game",
        ["zh-cn"] = "爆头命中音效来源游戏",
    },
    hit_volume = {
        en = "Hit Sound Volume",
        ["zh-cn"] = "命中音效音量",
    },
    hit_target = {
        en = "Hit Sound Target",
        ["zh-cn"] = "命中音效生效对象",
    },
    hit_dot = {
        en = "Enable DoT Hit Sounds",
        ["zh-cn"] = "启用持续伤害命中音效",
    },
    hit_melee = {
        en = "Enable Melee Hit Sounds",
        ["zh-cn"] = "启用近战命中音效",
    },
    hit_melee_normal = {
        en = "Normal Melee Hit Sound Source Game",
        ["zh-cn"] = "普通近战命中音效来源游戏",
    },
    hit_melee_headshot = {
        en = "Headshot Melee Hit Sound Source Game",
        ["zh-cn"] = "爆头近战命中音效来源游戏",
    },
    -- 击杀音效设置
    kill_sound_enabled = {
        en = "Enable Kill Sounds",
        ["zh-cn"] = "启用击杀音效",
    },
    kill_melee_sound_enabled = {
        en = "Enable Melee Kill Sounds",
        ["zh-cn"] = "启用近战击杀音效",
    },
    lobby_bgm_enabled = {
        en = "Enable Custom Mourningstar BGM (Hub Only)",
        ["zh-cn"] = "启用哀星号自定义 BGM（仅大厅）",
    },
    lobby_bgm_volume = {
        en = "Custom Mourningstar BGM Volume",
        ["zh-cn"] = "哀星号自定义 BGM 音量",
    },
    kill_game = {
        en = "Kill Sound Source Game",
        ["zh-cn"] = "击杀音效来源游戏",
    },
    kill_game_normal = {
        en = "Normal Kill Sound Source Game",
        ["zh-cn"] = "普通击杀音效来源游戏",
    },
    kill_headshot_game = {
        en = "Headshot Kill Sound Source Game",
        ["zh-cn"] = "爆头击杀音效来源游戏",
    },
    kill_headshot_use_normal = {
        en = "Use Normal Sound from Headshot Game for Headshot Kills",
        ["zh-cn"] = "爆头击杀使用爆头来源游戏的普通音效",
    },
    kill_headshot_volume = {
        en = "Headshot Kill Sound Volume",
        ["zh-cn"] = "爆头击杀音效音量",
    },
    kill_volume = {
        en = "Kill Sound Volume",
        ["zh-cn"] = "击杀音效音量",
    },
    kill_target = {
        en = "Kill Sound Target (kill sound output only)",
        ["zh-cn"] = "击杀音效生效对象（仅控制击杀音效）",
    },
    -- 击杀图标生效对象（2026-07-01 解耦：从 kill_target 独立，控制 BF5/CF 及后续图标风格）
    kill_icon_target = {
        en = "Kill Icon Target (kill icon output only)",
        ["zh-cn"] = "击杀图标生效对象（仅控制击杀图标）",
    },
    kill_dot = {
        en = "Enable DoT Kill Sounds",
        ["zh-cn"] = "启用持续伤害击杀音效",
    },
    game_hit_sound_enabled = {
        en = "Enable Game's Hit Sounds",
        ["zh-cn"] = "启用游戏自带命中音效",
    },
    game_kill_sound_enabled = {
        en = "Enable Game's Kill Sounds",
        ["zh-cn"] = "启用游戏自带击杀音效",
    },
    -- 击杀图标设置
    kill_icon_enabled = {
        en = "Enable Kill Icon (CF/Valorant require Killstreak)",
        ["zh-cn"] = "启用击杀图标（CF / Valorant 风格需启用连杀机制）",
    },
    kill_dot_icon = {
        en = "Show Kill Icon on DoT Kills",
        ["zh-cn"] = "持续伤害击杀显示图标",
    },
    kill_icon_transparency = {
        en = "Kill Icon Transparency",
        ["zh-cn"] = "击杀图标透明度",
    },
    kill_icon_normal_color_r = {
        en = "Normal Icon Color - Red",
        ["zh-cn"] = "普通图标颜色 - 红",
    },
    kill_icon_normal_color_g = {
        en = "Normal Icon Color - Green",
        ["zh-cn"] = "普通图标颜色 - 绿",
    },
    kill_icon_normal_color_b = {
        en = "Normal Icon Color - Blue",
        ["zh-cn"] = "普通图标颜色 - 蓝",
    },
    kill_icon_headshot_color_r = {
        en = "Headshot Icon Color - Red",
        ["zh-cn"] = "爆头图标颜色 - 红",
    },
    kill_icon_headshot_color_g = {
        en = "Headshot Icon Color - Green",
        ["zh-cn"] = "爆头图标颜色 - 绿",
    },
    kill_icon_headshot_color_b = {
        en = "Headshot Icon Color - Blue",
        ["zh-cn"] = "爆头图标颜色 - 蓝",
    },
    kill_icon_vertical_position = {
        en = "Icon Vertical Position",
        ["zh-cn"] = "图标垂直位置",
    },
    kill_icon_horizontal_position = {
        en = "Icon Horizontal Position",
        ["zh-cn"] = "图标水平位置",
    },
    kill_icon_size = {
        en = "Icon Size",
        ["zh-cn"] = "图标大小",
    },
    kill_icon_duration = {
        en = "Icon Display Duration",
        ["zh-cn"] = "图标显示时长",
    },
    -- §13.E.3 CF 风格设置本地化（2026-07-01）
    kill_icon_style = {
        en = "Kill Icon Style",
        ["zh-cn"] = "击杀图标风格",
    },
    -- §13 CF 击杀音效独立开关（2026-07-01 解耦）
    cf_kill_sound_enabled = {
        en = "Enable CF Kill Sound (requires Killstreak)",
        ["zh-cn"] = "启用 CF 击杀音效（需启用连杀机制）",
    },
    killstreak_sound_style = {
        en = "Killstreak Sound Style",
        ["zh-cn"] = "连杀音效风格",
    },
    valorant_ui_fx_enabled = {
        en = "Enable Valorant UI Layer Sounds",
        ["zh-cn"] = "启用 Valorant UI 层伴随音效",
    },
    cf_kill_voice = {
        en = "CF Kill Voice",
        ["zh-cn"] = "CF 击杀音色",
    },
    cf_kill_voice_male = {
        en = "Male",
        ["zh-cn"] = "男声",
    },
    cf_kill_voice_female = {
        en = "Female",
        ["zh-cn"] = "女声",
    },
    BF5 = {
        en = "Battlefield V",
        ["zh-cn"] = "战地 5 风格",
    },
    BF1_style = {
        en = "Battlefield 1",
        ["zh-cn"] = "战地 1 风格",
    },
    CF = {
        en = "CrossFire",
        ["zh-cn"] = "穿越火线",
    },
    Valorant = {
        en = "Valorant",
        ["zh-cn"] = "无畏契约",
    },
    off = {
        en = "Off",
        ["zh-cn"] = "关闭",
    },
    -- kill_icon_enabled_CF 已移除（2026-07-01：统一为 kill_icon_enabled 总开关）
    -- BF5 / BF1 / CF / Valorant 风格子分组标题
    icon_settings_bf5 = {
        en = "Battlefield V Icon Settings",
        ["zh-cn"] = "战地 5 图标设置",
    },
    bf5_boss_icon_enabled = {
        en = "Use Battlefield V Gear Icon for Boss Kills",
        ["zh-cn"] = "击杀 Boss 时使用战地 5 载具摧毁齿轮图标",
    },
    kill_icon_boss_color_r = {
        en = "Boss Icon Color - Red",
        ["zh-cn"] = "Boss 图标颜色 - 红",
    },
    kill_icon_boss_color_g = {
        en = "Boss Icon Color - Green",
        ["zh-cn"] = "Boss 图标颜色 - 绿",
    },
    kill_icon_boss_color_b = {
        en = "Boss Icon Color - Blue",
        ["zh-cn"] = "Boss 图标颜色 - 蓝",
    },
    bf5_text_feedback_enabled = {
        en = "Enable BFV Text Kill Feedback",
        ["zh-cn"] = "启用战地 5 文字击杀信息",
    },
    bf5_hit_score_enabled = {
        en = "Enable Enemy Hit Score (%% HP)",
        ["zh-cn"] = "启用击中敌人加分（按伤血百分比）",
    },
    bf5_text_scale = {
        en = "BFV Text Feedback Size (50%%-150%%)",
        ["zh-cn"] = "战地 5 文字信息大小（50%%-150%%）",
    },
    bf5_enemy_fallback = {
        en = "Enemy",
        ["zh-cn"] = "敌人",
    },
    bf5_hit_enemy = {
        en = "ENEMY HIT",
        ["zh-cn"] = "命中敌人",
    },
    bf5_headshot_bonus = {
        en = "HEADSHOT",
        ["zh-cn"] = "爆头击杀",
    },
    bf5_double_kill = {
        en = "DOUBLE KILL",
        ["zh-cn"] = "双杀",
    },
    bf5_triple_kill = {
        en = "TRIPLE KILL",
        ["zh-cn"] = "三杀",
    },
    bf5_quad_kill = {
        en = "QUAD KILL",
        ["zh-cn"] = "四杀",
    },
    bf5_five_kill = {
        en = "FIVE KILL",
        ["zh-cn"] = "五杀",
    },
    bf5_multi_kill = {
        en = "MULTI KILL",
        ["zh-cn"] = "多重击杀",
    },
    icon_settings_bf1 = {
        en = "Battlefield 1 Icon Settings",
        ["zh-cn"] = "战地 1 图标设置",
    },
    bf1_display_mode = {
        en = "BF1 Display Mode",
        ["zh-cn"] = "BF1 显示模式",
    },
    bf1_display_mode_banner = {
        en = "Full Kill Banner (Icon + Victim/Weapon/Score)",
        ["zh-cn"] = "完整战报横幅（图标 + 敌名/武器/分值）",
    },
    bf1_display_mode_icon_only = {
        en = "Icon Box Only",
        ["zh-cn"] = "仅图标框",
    },
    bf1_value_mode = {
        en = "BF1 Right Value Display",
        ["zh-cn"] = "BF1 右侧数值显示",
    },
    bf1_value_mode_score = {
        en = "BF1 Classic Kill Score",
        ["zh-cn"] = "战地 1 经典击杀分值",
    },
    bf1_value_mode_max_health = {
        en = "Target Max Health",
        ["zh-cn"] = "目标最大生命值",
    },
    bf1_value_mode_damage = {
        en = "Killing Blow Damage",
        ["zh-cn"] = "致死伤害",
    },
    bf1_value_mode_none = {
        en = "Hidden",
        ["zh-cn"] = "隐藏",
    },
    bf1_victim_color_mode = {
        en = "BF1 Victim Name Color",
        ["zh-cn"] = "BF1 敌方名称颜色",
    },
    bf1_victim_color_bf1_red = {
        en = "Classic BF1 Red",
        ["zh-cn"] = "经典战地 1 红",
    },
    bf1_victim_color_enemy_tier = {
        en = "By Enemy Tier",
        ["zh-cn"] = "按敌方阶层着色",
    },
    bf1_boss_icon_enabled = {
        en = "Use Battlefield 1 Gear Icon for Boss Kills",
        ["zh-cn"] = "击杀 Boss 时使用战地 1 旋转齿轮图标",
    },
    kill_icon_transparency_bf1 = {
        en = "BF1 Icon Transparency",
        ["zh-cn"] = "BF1 图标透明度",
    },
    bf1_bg_opacity = {
        en = "BF1 Banner Background Opacity",
        ["zh-cn"] = "BF1 横幅底框不透明度",
    },
    bf1_normal_color_r = {
        en = "BF1 Normal Icon Color - Red",
        ["zh-cn"] = "BF1 普通图标颜色 - 红",
    },
    bf1_normal_color_g = {
        en = "BF1 Normal Icon Color - Green",
        ["zh-cn"] = "BF1 普通图标颜色 - 绿",
    },
    bf1_normal_color_b = {
        en = "BF1 Normal Icon Color - Blue",
        ["zh-cn"] = "BF1 普通图标颜色 - 蓝",
    },
    bf1_headshot_color_r = {
        en = "BF1 Headshot Icon Color - Red",
        ["zh-cn"] = "BF1 爆头图标颜色 - 红",
    },
    bf1_headshot_color_g = {
        en = "BF1 Headshot Icon Color - Green",
        ["zh-cn"] = "BF1 爆头图标颜色 - 绿",
    },
    bf1_headshot_color_b = {
        en = "BF1 Headshot Icon Color - Blue",
        ["zh-cn"] = "BF1 爆头图标颜色 - 蓝",
    },
    bf1_boss_color_r = {
        en = "BF1 Boss Icon Color - Red",
        ["zh-cn"] = "BF1 Boss 图标颜色 - 红",
    },
    bf1_boss_color_g = {
        en = "BF1 Boss Icon Color - Green",
        ["zh-cn"] = "BF1 Boss 图标颜色 - 绿",
    },
    bf1_boss_color_b = {
        en = "BF1 Boss Icon Color - Blue",
        ["zh-cn"] = "BF1 Boss 图标颜色 - 蓝",
    },
    kill_icon_vertical_position_bf1 = {
        en = "BF1 Icon Vertical Position",
        ["zh-cn"] = "BF1 图标垂直位置",
    },
    kill_icon_horizontal_position_bf1 = {
        en = "BF1 Icon Horizontal Position",
        ["zh-cn"] = "BF1 图标水平位置",
    },
    kill_icon_size_bf1 = {
        en = "BF1 Icon Size",
        ["zh-cn"] = "BF1 图标大小",
    },
    kill_icon_duration_bf1 = {
        en = "BF1 Icon Display Duration",
        ["zh-cn"] = "BF1 图标显示时长",
    },
    bf1_fallback_enemy = {
        en = "ENEMY",
        ["zh-cn"] = "敌人",
    },
    bf1_weapon_unknown = {
        en = "COMBAT",
        ["zh-cn"] = "战斗击杀",
    },
    bf1_weapon_companion_dog = {
        en = "Cyber-Mastiff",
        ["zh-cn"] = "赛博猎犬",
    },
    bf1_weapon_servo_skull = {
        en = "Servo-Skull",
        ["zh-cn"] = "伺服颅骨",
    },
    bf1_weapon_explosion = {
        en = "Explosion",
        ["zh-cn"] = "爆炸",
    },
    bf1_weapon_dot_bleeding = {
        en = "Bleed",
        ["zh-cn"] = "流血",
    },
    bf1_weapon_dot_burning = {
        en = "Burn",
        ["zh-cn"] = "燃烧",
    },
    bf1_weapon_dot_warpfire = {
        en = "Soulblaze",
        ["zh-cn"] = "灵火",
    },
    bf1_weapon_dot_toxin = {
        en = "Toxin",
        ["zh-cn"] = "毒素",
    },
    bf1_weapon_dot_electrocution = {
        en = "Electrocution",
        ["zh-cn"] = "电击",
    },
    bf1_weapon_dot_corruption = {
        en = "Corruption",
        ["zh-cn"] = "腐化",
    },
    bf1_weapon_dot_holy = {
        en = "Holy",
        ["zh-cn"] = "神圣",
    },
    bf1_weapon_dot_generic = {
        en = "Damage Over Time",
        ["zh-cn"] = "持续伤害",
    },
    icon_settings_cf = {
        en = "CrossFire Icon Settings (requires Killstreak)",
        ["zh-cn"] = "穿越火线图标设置（需启用连杀机制）",
    },
    icon_settings_valorant = {
        en = "Valorant Icon Settings",
        ["zh-cn"] = "无畏契约图标设置",
    },
    valorant_emblem_skull = {
        en = "Classic Skull",
        ["zh-cn"] = "经典骷髅",
    },
    valorant_emblem_standard_x = {
        en = "Standard X Wings",
        ["zh-cn"] = "标准 X 翼",
    },
    valorant_emblem_style = {
        en = "Valorant Emblem Style",
        ["zh-cn"] = "Valorant 徽章样式",
    },
    valorant_particle_fx_enabled = {
        en = "Enable Valorant Particle Effects",
        ["zh-cn"] = "启用 Valorant 粒子特效",
    },
    kill_icon_transparency_valorant = {
        en = "Valorant Icon Transparency",
        ["zh-cn"] = "Valorant 图标透明度",
    },
    kill_icon_size_valorant = {
        en = "Valorant Icon Size",
        ["zh-cn"] = "Valorant 图标大小",
    },
    kill_icon_vertical_position_valorant = {
        en = "Valorant Icon Vertical Position",
        ["zh-cn"] = "Valorant 图标垂直位置",
    },
    kill_icon_horizontal_position_valorant = {
        en = "Valorant Icon Horizontal Position",
        ["zh-cn"] = "Valorant 图标水平位置",
    },
    cf_killstreak_max = {
        en = "Independent Killstreak Counter Max (10-30)",
        ["zh-cn"] = "独立连杀计数器上限 (10-30)",
    },
    kill_icon_transparency_CF = {
        en = "CF Icon Transparency",
        ["zh-cn"] = "CF 图标透明度",
    },
    kill_icon_size_CF = {
        en = "CF Icon Size",
        ["zh-cn"] = "CF 图标大小",
    },
    kill_icon_vertical_position_CF = {
        en = "CF Icon Vertical Position",
        ["zh-cn"] = "CF 图标垂直位置",
    },
    kill_icon_horizontal_position_CF = {
        en = "CF Icon Horizontal Position",
        ["zh-cn"] = "CF 图标水平位置",
    },
    -- Legacy setting_id retained; the reset window is shared as configuration only,
    -- while BF4, CF sound, and CF icon keep separate counter state.
    cf_killstreak_reset_time = {
        en = "Independent Counter Reset Time (1.0s-3.0s)",
        ["zh-cn"] = "独立计数器重置时间（1.0-3.0秒）",
    },
    -- §21 BF4 文字信息事件标签与分值；显示文本不包含加号。
    bf4_feed_enemy_killed = {
        en = "ENEMY KILLED",
        ["zh-cn"] = "击杀敌人",
    },
    bf4_feed_headshot_bonus = {
        en = "HEADSHOT BONUS",
        ["zh-cn"] = "爆头奖励",
    },
    bf4_feed_elite_killed = {
        en = "ELITE KILLED",
        ["zh-cn"] = "击杀精英",
    },
    bf4_feed_special_killed = {
        en = "SPECIAL KILLED",
        ["zh-cn"] = "击杀专家",
    },
    bf4_feed_boss_killed = {
        en = "BOSS KILLED",
        ["zh-cn"] = "击杀 Boss",
    },
    bf4_feed_multikill_bonus = {
        en = "MULTI KILL",
        ["zh-cn"] = "多杀奖励",
    },
    -- 游戏选项本地化
    BF1 = {
        en = "Battlefield 1",
        ["zh-cn"] = "战地1",
    },
    BF2042 = {
        en = "Battlefield 2042",
        ["zh-cn"] = "战地2042",
    },
    BF6 = {
        en = "Battlefield 6",
        ["zh-cn"] = "战地6",
    },
    custom_audio_source_tooltip = {
        en = "Custom Audio Pack uses UserAudio WAV playlists. See UserAudio/README_Custom_Audio.txt. "
            .. "Restart after changes. Existing sources are unchanged.",
        ["zh-cn"] = "自定义音频包使用 UserAudio 的 WAV 播放清单。参见 UserAudio/README_自定义音频.txt。"
            .. "修改后重启游戏；其他来源保持原样。",
    },
    lobby_bgm_enabled_tooltip = {
        en = "Hub only. Valid UserAudio/BGM/tracks.txt entries take priority; otherwise use the 6 built-in tracks. "
            .. "Restart after file/playlist changes. Playback failure keeps/restores official music.",
        ["zh-cn"] = "仅普通大厅。UserAudio/BGM/tracks.txt 有有效曲目时优先，否则使用旧六槽位。"
            .. "修改文件/清单后重启游戏；播放失败保留或恢复官方音乐。",
    },
    CUSTOM = {
        en = "Custom Audio Pack",
        ["zh-cn"] = "自定义音频包",
    },
    BFV = {
        en = "Battlefield V",
        ["zh-cn"] = "战地5",
    },
    CODBO6 = {
        en = "Call of Duty: Black Ops 6",
        ["zh-cn"] = "使命召唤：黑色行动6",
    },
    CODBO4 = {
        en = "Call of Duty: Black Ops 4",
        ["zh-cn"] = "使命召唤：黑色行动4",
    },
    CODBO7 = {
        en = "Call of Duty: Black Ops 7",
        ["zh-cn"] = "使命召唤：黑色行动7",
    },
    CODBOClassic = {
        en = "Call of Duty: Black Ops Classic",
        ["zh-cn"] = "使命召唤：黑色行动经典",
    },
    CODBOCW = {
        en = "Call of Duty: Black Ops Cold War",
        ["zh-cn"] = "使命召唤：黑色行动冷战",
    },
    CODVG = {
        en = "Call of Duty: Vanguard",
        ["zh-cn"] = "使命召唤：先锋",
    },
    CODMW2019 = {
        en = "Call of Duty: MW 2019",
        ["zh-cn"] = "使命召唤：现代战争2019",
    },
    CODMW3 = {
        en = "Call of Duty: MW 3",
        ["zh-cn"] = "使命召唤：现代战争3",
    },
    TheFinals = {
        en = "The Finals",
        ["zh-cn"] = "终极角逐",
    },
    Overwatch = {
        en = "Overwatch",
        ["zh-cn"] = "守望先锋",
    },
    -- §12 新增 4 个游戏（2026-07-01）
    CODWZ = {
        en = "Call of Duty: Warzone",
        ["zh-cn"] = "使命召唤：战区",
    },
    CODWZ2 = {
        en = "Call of Duty: Warzone 2",
        ["zh-cn"] = "使命召唤：战区 2",
    },
    DeltaForce = {
        en = "Delta Force",
        ["zh-cn"] = "三角洲行动",
    },
    APEX = {
        en = "Apex Legends",
        ["zh-cn"] = "APEX 英雄",
    },
    -- 目标类型选项本地化
    all = {
        en = "All Enemies",
        ["zh-cn"] = "全部敌人",
    },
    elite = {
        en = "Elite Only",
        ["zh-cn"] = "仅精英",
    },
    special = {
        en = "Special Only",
        ["zh-cn"] = "仅专家",
    },
    elite_special_boss = {
        en = "Elite, Special and Boss",
        ["zh-cn"] = "精英、专家和Boss",
    },
    -- 图标显示时长下拉选项
    duration_1_0s = {
        en = "1.0s",
        ["zh-cn"] = "1.0秒",
    },
    duration_1_5s = {
        en = "1.5s",
        ["zh-cn"] = "1.5秒",
    },
    duration_2_0s = {
        en = "2.0s",
        ["zh-cn"] = "2.0秒",
    },
    duration_2_5s = {
        en = "2.5s",
        ["zh-cn"] = "2.5秒",
    },
    duration_3_0s = {
        en = "3.0s",
        ["zh-cn"] = "3.0秒",
    },
    duration_4_5s = {
        en = "4.5s",
        ["zh-cn"] = "4.5秒",
    },
    -- 运行时后端提示与警告
    backend_icon_simple_assets = {
        en = "[Hit_Kill_Sounds] %s icon backend: SimpleAssets",
        ["zh-cn"] = "[Hit_Kill_Sounds] %s 图标后端：SimpleAssets",
    },
    backend_icon_legacy_http = {
        en = "[Hit_Kill_Sounds] %s icon backend: legacy HTTP image loader",
        ["zh-cn"] = "[Hit_Kill_Sounds] %s 图标后端：legacy HTTP image loader",
    },
    backend_icon_legacy_unavailable = {
        en = "[Hit_Kill_Sounds] %s icon backend: legacy HTTP unavailable",
        ["zh-cn"] = "[Hit_Kill_Sounds] %s 图标后端：legacy HTTP 不可用",
    },
    backend_audio_simple_audio = {
        en = "[Hit_Kill_Sounds] Audio backend: SimpleAudio",
        ["zh-cn"] = "[Hit_Kill_Sounds] 音频后端：SimpleAudio",
    },
    backend_audio_legacy_http = {
        en = "[Hit_Kill_Sounds] Audio backend: legacy HTTP player",
        ["zh-cn"] = "[Hit_Kill_Sounds] 音频后端：legacy HTTP player",
    },
    backend_legacy_http_diagnostic = {
        en = "[Hit_Kill_Sounds] With SimpleAudio and SimpleAssets installed, the legacy HTTP player should not be "
            .. "active. If it still falls back to legacy HTTP, please report it in the comments.",
        ["zh-cn"] = "在安装 SimpleAudio 和 SimpleAssets 后，使用的后端不应该为 legacy HTTP 播放器，"
            .. "如果仍然为 legacy HTTP 播放器，请在评论区反馈。",
    },
    warning_missing_hit_sound = {
        en = "Hit_Kill_Sounds: No hit sound found for source game: %s",
        ["zh-cn"] = "Hit_Kill_Sounds: 未找到游戏 %s 的命中音效",
    },
    warning_missing_kill_sound = {
        en = "Hit_Kill_Sounds: No kill sound found for source game: %s",
        ["zh-cn"] = "Hit_Kill_Sounds: 未找到游戏 %s 的击杀音效",
    },
    boss_kill_sound_enabled = {
        en = "BFV Boss Kill Sound (Vehicle Destroy)",
        ["zh-cn"] = "Boss 专属击杀音效（战地 5 载具摧毁）",
    },
    boss_kill_sound_enabled_tooltip = {
        en = "Plays Battlefield V's vehicle-destroyed sound when killing a Boss while no "
            .. "killstreak sound style is active (follows Kill Sound Volume).",
        ["zh-cn"] = "未启用连杀音效时，击杀 Boss 播放《战地 5》载具摧毁音效（无论是否爆头，音量跟随击杀音量）。",
    },
    hitmarker_settings = {
        en = "Custom Hitmarker Settings",
        ["zh-cn"] = "自定义击中反馈（Hitmarker）",
    },
    hitmarker_enabled = {
        en = "Enable Custom Hitmarker",
        ["zh-cn"] = "启用自定义击中反馈",
    },
    hitmarker_enabled_tooltip = {
        en = "Replaces Darktide's native crosshair hit indicator with a 4-shape custom hitmarker "
            .. "(normal hit, weakspot hit, normal kill, headshot kill) and customizable hit/kill colors.",
        ["zh-cn"] = "启用后自动替代游戏原生自带的准星击中反馈，支持普通命中/弱点命中/普通击杀/爆头击杀"
            .. "四态造型与 9 组自定义颜色；关闭后自动恢复原版。",
    },
    hitmarker_style = {
        en = "Hitmarker Style",
        ["zh-cn"] = "击中反馈样式",
    },
    hitmarker_style_tactical = {
        en = "Tactical Modern (Default)",
        ["zh-cn"] = "现代战术融合风（默认）",
    },
    hitmarker_style_bf2042 = {
        en = "Battlefield 2042 Native",
        ["zh-cn"] = "战地 2042 原生风",
    },
    hitmarker_style_darktide_enhanced = {
        en = "Darktide Native Enhanced",
        ["zh-cn"] = "暗潮原生增强风",
    },
    hitmarker_animation_mode = {
        en = "Animation Style",
        ["zh-cn"] = "击中反馈动效模式",
    },
    hitmarker_animation_mode_tooltip = {
        en = "Mechanical Spread: 4-quadrant 45-degree radial kick, kill echo wave, damage-scaled impact and "
            .. "blocked recoil; Classic Scale: smooth bounded spring scale; Static: fade only.",
        ["zh-cn"] = "机械弹射（默认）：四象限 45° 径向弹开回弹（线条不变粗）、击杀外散与残影波、伤害分量自适应与弹刀横晃；"
            .. "经典缩放：限幅整体弹簧缩放；静态淡出：仅平滑淡出。",
    },
    hitmarker_anim_mechanical = {
        en = "Mechanical Spread (Default)",
        ["zh-cn"] = "机械弹射（默认）",
    },
    hitmarker_anim_classic_scale = {
        en = "Classic Scale",
        ["zh-cn"] = "经典整体缩放",
    },
    hitmarker_anim_static = {
        en = "Static Fade",
        ["zh-cn"] = "静态淡出",
    },
    hitmarker_size = {
        en = "Hitmarker Size (%%)",
        ["zh-cn"] = "击中反馈大小（%%）",
    },
    hitmarker_size_tooltip = {
        en = "Scales the custom hitmarker from 50%% (0.5x) to 300%% (3.0x); 100%% is default.",
        ["zh-cn"] = "调节自定义击中反馈大小，支持 50%%（0.5 倍）至 300%%（3.0 倍），默认 100%%（1.0 倍）。",
    },
    hitmarker_opacity = {
        en = "Hitmarker Opacity (%%)",
        ["zh-cn"] = "击中反馈不透明度（%%）",
    },
    hitmarker_duration = {
        en = "Display Duration (0.01s)",
        ["zh-cn"] = "显示持续时间（0.01 秒）",
    },
    hitmarker_duration_tooltip = {
        en = "Controls hitmarker duration from 15 (0.15s) to 100 (1.00s); 35 equals 0.35s.",
        ["zh-cn"] = "控制击中反馈显示时长，范围 15（0.15 秒）至 100（1.00 秒），默认 35（0.35 秒）。",
    },
    hitmarker_follow_crosshair = {
        en = "Follow Dynamic Crosshair",
        ["zh-cn"] = "跟随动态准星偏移",
    },
    hitmarker_follow_crosshair_tooltip = {
        en = "Tracks weapon recoil and sway with the live crosshair; disable to lock at screen center.",
        ["zh-cn"] = "开启后随武器后坐力与晃动紧贴准星中心；关闭则固定在屏幕正中央。",
    },
    hitmarker_hit_colors = {
        en = "Hit Colors",
        ["zh-cn"] = "命中颜色设置",
    },
    hitmarker_color_normal_r = {
        en = "Normal Hit Color - Red",
        ["zh-cn"] = "普通命中颜色 - 红 (R)",
    },
    hitmarker_color_normal_g = {
        en = "Normal Hit Color - Green",
        ["zh-cn"] = "普通命中颜色 - 绿 (G)",
    },
    hitmarker_color_normal_b = {
        en = "Normal Hit Color - Blue",
        ["zh-cn"] = "普通命中颜色 - 蓝 (B)",
    },
    hitmarker_color_weakspot_r = {
        en = "Weakspot Hit Color - Red",
        ["zh-cn"] = "弱点命中颜色 - 红 (R)",
    },
    hitmarker_color_weakspot_g = {
        en = "Weakspot Hit Color - Green",
        ["zh-cn"] = "弱点命中颜色 - 绿 (G)",
    },
    hitmarker_color_weakspot_b = {
        en = "Weakspot Hit Color - Blue",
        ["zh-cn"] = "弱点命中颜色 - 蓝 (B)",
    },
    hitmarker_color_crit_r = {
        en = "Critical Hit Color - Red",
        ["zh-cn"] = "暴击命中颜色 - 红 (R)",
    },
    hitmarker_color_crit_g = {
        en = "Critical Hit Color - Green",
        ["zh-cn"] = "暴击命中颜色 - 绿 (G)",
    },
    hitmarker_color_crit_b = {
        en = "Critical Hit Color - Blue",
        ["zh-cn"] = "暴击命中颜色 - 蓝 (B)",
    },
    hitmarker_color_armor_reduced_r = {
        en = "Armor Reduced Color - Red",
        ["zh-cn"] = "护甲减伤颜色 - 红 (R)",
    },
    hitmarker_color_armor_reduced_g = {
        en = "Armor Reduced Color - Green",
        ["zh-cn"] = "护甲减伤颜色 - 绿 (G)",
    },
    hitmarker_color_armor_reduced_b = {
        en = "Armor Reduced Color - Blue",
        ["zh-cn"] = "护甲减伤颜色 - 蓝 (B)",
    },
    hitmarker_color_armor_blocked_r = {
        en = "Blocked / Negated Color - Red",
        ["zh-cn"] = "格挡/免疫颜色 - 红 (R)",
    },
    hitmarker_color_armor_blocked_g = {
        en = "Blocked / Negated Color - Green",
        ["zh-cn"] = "格挡/免疫颜色 - 绿 (G)",
    },
    hitmarker_color_armor_blocked_b = {
        en = "Blocked / Negated Color - Blue",
        ["zh-cn"] = "格挡/免疫颜色 - 蓝 (B)",
    },
    hitmarker_kill_colors = {
        en = "Kill Colors (By Enemy Tier)",
        ["zh-cn"] = "击杀颜色设置（按敌人阶层）",
    },
    hitmarker_color_kill_normal_r = {
        en = "Normal Enemy Kill - Red",
        ["zh-cn"] = "普通敌人击杀颜色 - 红 (R)",
    },
    hitmarker_color_kill_normal_g = {
        en = "Normal Enemy Kill - Green",
        ["zh-cn"] = "普通敌人击杀颜色 - 绿 (G)",
    },
    hitmarker_color_kill_normal_b = {
        en = "Normal Enemy Kill - Blue",
        ["zh-cn"] = "普通敌人击杀颜色 - 蓝 (B)",
    },
    hitmarker_color_kill_elite_r = {
        en = "Elite Enemy Kill - Red",
        ["zh-cn"] = "精英敌人击杀颜色 - 红 (R)",
    },
    hitmarker_color_kill_elite_g = {
        en = "Elite Enemy Kill - Green",
        ["zh-cn"] = "精英敌人击杀颜色 - 绿 (G)",
    },
    hitmarker_color_kill_elite_b = {
        en = "Elite Enemy Kill - Blue",
        ["zh-cn"] = "精英敌人击杀颜色 - 蓝 (B)",
    },
    hitmarker_color_kill_special_r = {
        en = "Specialist Enemy Kill - Red",
        ["zh-cn"] = "专家敌人击杀颜色 - 红 (R)",
    },
    hitmarker_color_kill_special_g = {
        en = "Specialist Enemy Kill - Green",
        ["zh-cn"] = "专家敌人击杀颜色 - 绿 (G)",
    },
    hitmarker_color_kill_special_b = {
        en = "Specialist Enemy Kill - Blue",
        ["zh-cn"] = "专家敌人击杀颜色 - 蓝 (B)",
    },
    hitmarker_color_kill_boss_r = {
        en = "Boss Enemy Kill - Red",
        ["zh-cn"] = "Boss 敌人击杀颜色 - 红 (R)",
    },
    hitmarker_color_kill_boss_g = {
        en = "Boss Enemy Kill - Green",
        ["zh-cn"] = "Boss 敌人击杀颜色 - 绿 (G)",
    },
    hitmarker_color_kill_boss_b = {
        en = "Boss Enemy Kill - Blue",
        ["zh-cn"] = "Boss 敌人击杀颜色 - 蓝 (B)",
    },
    bgm_warn_missing_file = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because the file is missing: %s",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 已停用，缺少音频文件：%s",
    },
    bgm_warn_restore_failed = {
        en = "[Hit_Kill_Sounds] Could not restore the official music_zone state; restoration will be retried.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 无法立即恢复官方音乐状态（music_zone），将自动重试恢复。",
    },
    bgm_warn_simple_audio_missing = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because SimpleAudio.play_file is unavailable; official music was left unchanged.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 已停用（SimpleAudio.play_file 不可用），已保持官方音乐。",
    },
    bgm_warn_no_playable_files = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM has no playable files; official music was restored.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 没有可播放的曲目，已恢复官方音乐。",
    },
    bgm_warn_custom_track_failed = {
        en = "[Hit_Kill_Sounds] UserAudio BGM failed: %s",
        ["zh-cn"] = "[Hit_Kill_Sounds] 自定义大厅 BGM 播放失败：%s",
    },
    bgm_warn_custom_all_failed = {
        en = "[Hit_Kill_Sounds] All UserAudio BGM tracks failed; official music was left/restored.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 全部自定义大厅 BGM 曲目播放失败，已保持/恢复官方音乐。",
    },
    bgm_warn_play_failed = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM playback failed for %s; official music was left/restored.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 播放失败（%s），已保持/恢复官方音乐。",
    },
    bgm_warn_live_volume_unavailable = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM was not started because its live volume could not be applied safely.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 未启动：无法安全应用实时音量。",
    },
    bgm_warn_native_mute_failed = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM was not started because the official hub music could not be safely muted.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 未启动：无法安全静音官方大厅音乐。",
    },
    bgm_warn_wwise_manager_missing = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because WwiseGameSyncManager could not be loaded.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 已停用：无法加载 WwiseGameSyncManager。",
    },
    bgm_warn_wwise_hook_failed = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because the Wwise music_zone hook could not be installed.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 已停用：无法安装 Wwise music_zone Hook。",
    },
    bgm_warn_live_volume_update_failed = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM volume could not be updated live; the current track was kept without restarting.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 实时音量更新失败，已保留当前曲目继续播放。",
    },
    bgm_warn_native_control_unavailable = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because safe native hub music control is unavailable; official music was left unchanged.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 已停用：无法安全控制官方大厅音乐，已保持原样。",
    },
    bgm_warn_no_bgm_files = {
        en = "[Hit_Kill_Sounds] Custom Mourningstar BGM is disabled because no BGM files are configured; official music was left unchanged.",
        ["zh-cn"] = "[Hit_Kill_Sounds] 哀星号自定义 BGM 已停用：未配置任何 BGM 文件，已保持官方音乐。",
    },
    user_audio_warn_size = {
        en = "manifest exceeds 64 KiB; ignored",
        ["zh-cn"] = "清单文件超过 64 KiB，已忽略",
    },
    user_audio_warn_category = {
        en = "line %s: expected normal|path or headshot|path",
        ["zh-cn"] = "第 %s 行：格式应为 normal|路径 或 headshot|路径",
    },
    user_audio_warn_invalid_path = {
        en = "line %s: invalid relative path or unsupported extension",
        ["zh-cn"] = "第 %s 行：非法相对路径或不支持的文件扩展名",
    },
    user_audio_warn_limit = {
        en = "line %s: %s limit is 20; later entries ignored",
        ["zh-cn"] = "第 %s 行：%s 分类最多 20 条，后续条目已忽略",
    },
    user_audio_warn_bad_file = {
        en = "line %s: missing, unreadable or invalid audio header: %s",
        ["zh-cn"] = "第 %s 行：文件缺失、不可读或音频头无效：%s",
    },
    user_audio_warn_manifest_missing = {
        en = "[Hit_Kill_Sounds] UserAudio: %s missing/unreadable; using built-in fallback",
        ["zh-cn"] = "[Hit_Kill_Sounds] 自定义音频（UserAudio）：%s 缺失或不可读，已回退内置音效",
    },
    user_audio_warn_manifest_detail = {
        en = "[Hit_Kill_Sounds] UserAudio: %s %s",
        ["zh-cn"] = "[Hit_Kill_Sounds] 自定义音频（UserAudio）：%s %s",
    },
    user_audio_warn_headshot_empty = {
        en = "[Hit_Kill_Sounds] UserAudio: %s headshot pool empty; trying Custom normal",
        ["zh-cn"] = "[Hit_Kill_Sounds] 自定义音频（UserAudio）：%s 爆头池为空，尝试使用自定义普通池",
    },
    user_audio_warn_normal_empty = {
        en = "[Hit_Kill_Sounds] UserAudio: %s normal pool empty; using built-in BFV (without extra tail)",
        ["zh-cn"] = "[Hit_Kill_Sounds] 自定义音频（UserAudio）：%s 普通池为空，已回退内置 BFV 音效",
    },
    kill_sound_inherit = {
        en = "Follow Default Kill Sound",
        ["zh-cn"] = "跟随常规击杀音效",
    },
    kill_elite_game = {
        en = "Elite Kill Sound Source",
        ["zh-cn"] = "精英敌人击杀音效来源",
    },
    kill_special_game = {
        en = "Special Kill Sound Source",
        ["zh-cn"] = "专家敌人击杀音效来源",
    },
    kill_tier_sound_tooltip = {
        en = "Only takes effect when killstreak sounds are inactive (Killstreak Sound Style is Off or Enable Killstreak Announcement is Off). Uses the selected game's headshot/normal kill sound for this enemy tier; Boss Kill Sound still takes highest priority.",
        ["zh-cn"] = "仅在未启用连杀音效时生效（「连杀音效风格」为关闭，或关闭连杀播报总开关）。为该阶层敌人单独指定击杀音源（自动区分普通/爆头变体）；Boss 专属击杀音效仍具有最高优先级。",
    },
    bf5_icon_color_mode = {
        en = "Icon Color Mode",
        ["zh-cn"] = "击杀图标配色模式",
    },
    bf1_icon_color_mode = {
        en = "Icon Color Mode",
        ["zh-cn"] = "击杀图标配色模式",
    },
    icon_color_mode_classic = {
        en = "Classic (Normal / Headshot / Boss)",
        ["zh-cn"] = "经典模式（普通 / 爆头 / Boss）",
    },
    icon_color_mode_enemy_tier = {
        en = "Enemy Tier (Shape = Headshot, Color = Tier)",
        ["zh-cn"] = "敌人阶层模式（造型区分爆头，颜色区分阶层）",
    },
    icon_color_mode_tooltip = {
        en = "Classic colors icons by Normal/Headshot/Boss. Enemy Tier colors icons by Normal/Elite/Special/Boss while keeping the headshot skull shape.",
        ["zh-cn"] = "经典模式按普通/爆头/Boss 上色；敌人阶层模式按普通/精英/专家/Boss 自定义 RGB 上色，同时保留爆头造型区分。",
    },
    kill_icon_elite_color_r = {
        en = "Elite Kill Color - Red",
        ["zh-cn"] = "精英击杀图标颜色 - 红 (R)",
    },
    kill_icon_elite_color_g = {
        en = "Elite Kill Color - Green",
        ["zh-cn"] = "精英击杀图标颜色 - 绿 (G)",
    },
    kill_icon_elite_color_b = {
        en = "Elite Kill Color - Blue",
        ["zh-cn"] = "精英击杀图标颜色 - 蓝 (B)",
    },
    kill_icon_special_color_r = {
        en = "Special Kill Color - Red",
        ["zh-cn"] = "专家击杀图标颜色 - 红 (R)",
    },
    kill_icon_special_color_g = {
        en = "Special Kill Color - Green",
        ["zh-cn"] = "专家击杀图标颜色 - 绿 (G)",
    },
    kill_icon_special_color_b = {
        en = "Special Kill Color - Blue",
        ["zh-cn"] = "专家击杀图标颜色 - 蓝 (B)",
    },
    bf1_elite_color_r = {
        en = "Elite Kill Color - Red",
        ["zh-cn"] = "精英击杀图标颜色 - 红 (R)",
    },
    bf1_elite_color_g = {
        en = "Elite Kill Color - Green",
        ["zh-cn"] = "精英击杀图标颜色 - 绿 (G)",
    },
    bf1_elite_color_b = {
        en = "Elite Kill Color - Blue",
        ["zh-cn"] = "精英击杀图标颜色 - 蓝 (B)",
    },
    bf1_special_color_r = {
        en = "Special Kill Color - Red",
        ["zh-cn"] = "专家击杀图标颜色 - 红 (R)",
    },
    bf1_special_color_g = {
        en = "Special Kill Color - Green",
        ["zh-cn"] = "专家击杀图标颜色 - 绿 (G)",
    },
    bf1_special_color_b = {
        en = "Special Kill Color - Blue",
        ["zh-cn"] = "专家击杀图标颜色 - 蓝 (B)",
    },
}
