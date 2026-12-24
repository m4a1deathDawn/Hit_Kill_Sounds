return {
    mod_name = {
        en = "Hit/Kill Sounds",
        ["zh-cn"] = "命中/击杀音效",
    },
    mod_description = {
        en = "Play hit and kill sounds from different games when hitting or killing enemies in Darktide. Also supports custom hitmarkers, kill icons, custom Slug HUD fonts, UserAudio playlist-based Custom Audio Packs and optional hub BGM.\n\n{#color(0,255,0)}Version v1.6.4{#reset()}  {#color(255,255,0)}Author: m4a1_death-Dawn{#reset()}\n{#color(0,102,255)}Special thanks to EBuyToDeep for the external audio player solution! Thanks to deluxghost for the SimpleAudio + SimpleAssets solution!{#reset()}",
        ["zh-cn"] = "在暗潮中命中或击杀敌人时，播放来自不同游戏的命中和击杀音效，并支持自定义击中反馈、击杀图标、自定义 Slug 战地风格字体、UserAudio 播放清单自定义音频包与可选大厅 BGM。\n\n{#color(0,255,0)}版本 v1.6.4{#reset()}  {#color(255,255,0)}作者: m4a1_death-Dawn{#reset()}\n{#color(0,102,255)}感谢 EBuyToDeep 提供的外部音频播放器方案！感谢 deluxghost 提供的 SimpleAudio + SimpleAssets 方案！{#reset()}",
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
    CODMW4 = {
        en = "Call of Duty: MW 4",
        ["zh-cn"] = "使命召唤：现代战争4",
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
    -- Standalone Settings UI (v1.6.2)
    open_settings_ui_trigger = {
        en = "Visual Settings UI (Live 1:1 Preview)",
        ["zh-cn"] = "可视化设置界面（含 1:1 实时预览）",
    },
    open_settings_ui_button_text = {
        en = "Open",
        ["zh-cn"] = "打开",
    },
    open_settings_ui_trigger_tooltip = {
        en = "Click \"Open\" to launch the standalone Hit/Kill Sounds settings UI with live 1:1 HUD and audio preview. You can also type /hks in chat.",
        ["zh-cn"] = "点击「打开」按钮即可进入 Hit/Kill Sounds 独立可视化设置界面（含 1:1 实景 HUD 预览与试听）。也可随时在聊天框输入 /hks 打开。",
    },
    cmd_hks_desc = {
        en = "Open or close the Hit/Kill Sounds visual settings UI",
        ["zh-cn"] = "打开或关闭 Hit/Kill Sounds 可视化设置界面",
    },
    hks_ui_view_title = {
        en = "Hit / Kill Sounds Settings",
        ["zh-cn"] = "Hit / Kill Sounds 设置工坊",
    },
    ui_top_subtitle = {
        en = "Visual Workshop  |  1:1 Live Engine HUD & Audio Preview  |  Chat: /hks",
        ["zh-cn"] = "战术反馈配置工坊  |  1:1 真引擎实景预览与试听  |  聊天命令 /hks",
    },
    ui_top_meta = {
        en = "%s  |  Author: %s",
        ["zh-cn"] = "%s  |  作者：%s",
    },
    ui_master_on = {
        en = "Master: ON",
        ["zh-cn"] = "总开关：开",
    },
    ui_master_off = {
        en = "Master: OFF",
        ["zh-cn"] = "总开关：关",
    },
    ui_btn_presets = {
        en = "Style Presets",
        ["zh-cn"] = "风格一键预设",
    },
    ui_btn_reset_cat = {
        en = "Reset Category",
        ["zh-cn"] = "重置本分类",
    },
    ui_btn_close = {
        en = "Close (ESC)",
        ["zh-cn"] = "关闭 (ESC)",
    },
    ui_btn_close_short = {
        en = "Close",
        ["zh-cn"] = "关闭",
    },
    ui_btn_cancel = {
        en = "Cancel",
        ["zh-cn"] = "取消",
    },
    ui_btn_confirm_reset = {
        en = "Confirm Reset",
        ["zh-cn"] = "确认重置",
    },
    ui_btn_apply_preset = {
        en = "Apply Preset",
        ["zh-cn"] = "一键套用",
    },
    ui_btn_enable_now = {
        en = "Enable Now",
        ["zh-cn"] = "一键开启",
    },
    ui_nav_header = {
        en = "CATEGORIES",
        ["zh-cn"] = "配置分类",
    },
    ui_summary_title = {
        en = "ACTIVE SUMMARY",
        ["zh-cn"] = "当前生效摘要",
    },
    ui_sum_hit = {
        en = "Hit",
        ["zh-cn"] = "命中",
    },
    ui_sum_kill = {
        en = "Kill",
        ["zh-cn"] = "击杀",
    },
    ui_sum_icon = {
        en = "Icon",
        ["zh-cn"] = "图标",
    },
    ui_sum_hm = {
        en = "Marker",
        ["zh-cn"] = "准星",
    },
    ui_sum_bf4 = {
        en = "BF4",
        ["zh-cn"] = "BF4",
    },
    ui_short_hm = {
        en = "Marker",
        ["zh-cn"] = "准星",
    },
    ui_short_bf4 = {
        en = "BF4",
        ["zh-cn"] = "BF4",
    },
    ui_cat_general = {
        en = "General",
        ["zh-cn"] = "总控与连杀",
    },
    ui_cat_general_sub = {
        en = "Master switch and isolated 5-channel killstreak window",
        ["zh-cn"] = "总开关与 5 路独立连杀计时窗口参数",
    },
    ui_cat_hit_sound = {
        en = "Hit Sounds",
        ["zh-cn"] = "命中音效",
    },
    ui_cat_hit_sound_sub = {
        en = "Ranged / melee hit sources, volume and vanilla mute",
        ["zh-cn"] = "远程与近战命中音源、音量与原生屏蔽",
    },
    ui_cat_kill_sound = {
        en = "Kill Sounds",
        ["zh-cn"] = "击杀音效",
    },
    ui_cat_kill_sound_sub = {
        en = "Standard, headshot, tier, Boss and killstreak audio tracks",
        ["zh-cn"] = "常规、爆头、精英/专家、Boss 与连杀音轨",
    },
    ui_cat_icons = {
        en = "Kill Icons",
        ["zh-cn"] = "击杀图标",
    },
    ui_cat_icons_sub = {
        en = "Shared switches + BFV / BF1 / CF / Valorant style tabs",
        ["zh-cn"] = "公共开关 + BFV / BF1 / CF / Valorant 四风格独立配置",
    },
    ui_cat_hitmarker = {
        en = "Hitmarker",
        ["zh-cn"] = "击中反馈",
    },
    ui_cat_hitmarker_sub = {
        en = "Custom crosshair hitmarker style, physics and 9 color groups",
        ["zh-cn"] = "自定义准星击中反馈样式、动效与 9 组配色",
    },
    ui_cat_bf4_feed = {
        en = "BF4 Feed",
        ["zh-cn"] = "战地4文字",
    },
    ui_cat_bf4_feed_sub = {
        en = "BF4 cascading kill feed, typewriter transform and tally",
        ["zh-cn"] = "BF4 瀑布流文字击杀信息、两段变身与独立总分",
    },
    ui_cat_bgm_custom = {
        en = "BGM & Audio",
        ["zh-cn"] = "BGM与自定义",
    },
    ui_cat_bgm_custom_sub = {
        en = "Mourningstar hub BGM, backend status and UserAudio tools",
        ["zh-cn"] = "哀星号大厅 BGM、后端状态与 UserAudio 清单诊断",
    },
    ui_sec_master = {
        en = "Master Controls",
        ["zh-cn"] = "核心总控",
    },
    ui_sec_killstreak_window = {
        en = "Killstreak Counter Window",
        ["zh-cn"] = "连杀计数器窗口",
    },
    ui_sec_hit_basic = {
        en = "Hit Sound Basics",
        ["zh-cn"] = "基础音量与筛选",
    },
    ui_sec_hit_ranged = {
        en = "Ranged Hit Sources",
        ["zh-cn"] = "远程命中音源（点击选择 / 右侧试听）",
    },
    ui_sec_hit_melee = {
        en = "Melee Hit Sources",
        ["zh-cn"] = "近战命中音源",
    },
    ui_sec_filters_vanilla = {
        en = "Filters & Vanilla Sound",
        ["zh-cn"] = "事件过滤与游戏原声",
    },
    ui_sec_kill_basic = {
        en = "Kill Sound Basics",
        ["zh-cn"] = "击杀基础音量与筛选",
    },
    ui_sec_kill_streak_boss = {
        en = "Killstreak & Boss Audio",
        ["zh-cn"] = "连杀音轨与 Boss 专属音效",
    },
    ui_sec_kill_sources = {
        en = "Standard & Enemy-Tier Kill Sources",
        ["zh-cn"] = "常规与阶层击杀音源",
    },
    ui_sec_icon_shared = {
        en = "Shared Kill Icon Controls",
        ["zh-cn"] = "击杀图标公共设置",
    },
    ui_sec_bfv_mode = {
        en = "BFV Mode & Boss Gear",
        ["zh-cn"] = "BFV 配色模式与 Boss 图标",
    },
    ui_sec_bfv_colors = {
        en = "BFV Icon Colors (Click Expand)",
        ["zh-cn"] = "BFV 图标颜色（点击展开 12 色板与 RGB）",
    },
    ui_sec_layout_duration = {
        en = "Layout, Scale & Duration",
        ["zh-cn"] = "位置、尺寸、透明度与时长",
    },
    ui_sec_bfv_text = {
        en = "BFV 3-Layer Text & Hit Score",
        ["zh-cn"] = "BFV 三层文字与击中加分",
    },
    ui_sec_bf1_banner = {
        en = "BF1 War Banner Options",
        ["zh-cn"] = "BF1 双格战报横幅选项",
    },
    ui_sec_bf1_colors = {
        en = "BF1 Icon Colors (Click Expand)",
        ["zh-cn"] = "BF1 图标颜色（点击展开 12 色板与 RGB）",
    },
    ui_sec_cf_layout = {
        en = "CF Killstreak Icon Layout",
        ["zh-cn"] = "CF 1-6 杀图标布局",
    },
    ui_sec_val_emblem = {
        en = "Valorant Emblem & Particles",
        ["zh-cn"] = "Valorant 徽章样式与粒子",
    },
    ui_sec_hm_style = {
        en = "Hitmarker Style & Motion",
        ["zh-cn"] = "击中反馈样式与动效",
    },
    ui_sec_hm_hit_colors = {
        en = "Hit Colors (5 Types)",
        ["zh-cn"] = "命中配色（5 类）",
    },
    ui_sec_hm_kill_colors = {
        en = "Kill Colors (4 Tiers)",
        ["zh-cn"] = "击杀配色（4 阶层）",
    },
    ui_sec_bf4_mode = {
        en = "BF4 Feed Behavior & Content",
        ["zh-cn"] = "BF4 方向、变身模式与内容",
    },
    ui_sec_lobby_bgm = {
        en = "Mourningstar Hub BGM",
        ["zh-cn"] = "哀星号大厅自定义 BGM",
    },
    ui_sec_user_audio_diag = {
        en = "Backends & UserAudio Diagnostics",
        ["zh-cn"] = "依赖后端与 UserAudio 诊断",
    },
    ui_desc_master = {
        en = "Master toggle for all Hit/Kill Sounds audio, icons, hitmarker and BF4 feed.",
        ["zh-cn"] = "一键启用或停用全部命中/击杀音效、击杀图标、击中反馈与 BF4 文字。",
    },
    ui_desc_killstreak = {
        en = "Enables isolated 5-channel killstreak tracking for CF, Valorant and BF4 multi-kill bonuses.",
        ["zh-cn"] = "控制 CF/Valorant 连杀图标与音效及 BF4 连杀奖励行，关闭后立即归零。",
    },
    ui_desc_ks_window = {
        en = "Killstreak timeout window in tenths of a second (10 = 1.0s, 20 = 2.0s, 30 = 3.0s).",
        ["zh-cn"] = "连杀计时重置窗口（单位 0.1 秒：10 = 1.0 秒，20 = 2.0 秒，30 = 3.0 秒）。",
    },
    ui_desc_ks_max = {
        en = "Maximum killstreak count before wrapping back to 1 (10 to 30).",
        ["zh-cn"] = "连杀计数上限（10 至 30），达到上限后自动回环从 1 重新计数。",
    },
    ui_toggle_on = {
        en = "ON",
        ["zh-cn"] = "开启",
    },
    ui_toggle_off = {
        en = "OFF",
        ["zh-cn"] = "关闭",
    },
    ui_color_expand = {
        en = "Edit",
        ["zh-cn"] = "展开",
    },
    ui_color_collapse = {
        en = "Done",
        ["zh-cn"] = "收起",
    },
    ui_col_normal = {
        en = "Normal Kill Color",
        ["zh-cn"] = "普通击杀颜色",
    },
    ui_col_headshot = {
        en = "Headshot Kill Color",
        ["zh-cn"] = "爆头击杀颜色",
    },
    ui_col_elite = {
        en = "Elite Kill Color",
        ["zh-cn"] = "精英击杀颜色",
    },
    ui_col_special = {
        en = "Specialist Kill Color",
        ["zh-cn"] = "专家击杀颜色",
    },
    ui_col_boss = {
        en = "Boss Kill Color",
        ["zh-cn"] = "Boss 击杀颜色",
    },
    ui_col_hm_normal = {
        en = "Normal Hit Color",
        ["zh-cn"] = "普通命中颜色",
    },
    ui_col_hm_weakspot = {
        en = "Weakspot Hit Color",
        ["zh-cn"] = "弱点命中颜色",
    },
    ui_col_hm_crit = {
        en = "Critical Hit Color",
        ["zh-cn"] = "暴击命中颜色",
    },
    ui_col_hm_ar = {
        en = "Armor Reduced Color",
        ["zh-cn"] = "护甲减伤颜色",
    },
    ui_col_hm_ab = {
        en = "Blocked / Deflected Color",
        ["zh-cn"] = "护甲弹开颜色",
    },
    ui_col_hm_kn = {
        en = "Normal Kill Color",
        ["zh-cn"] = "普通击杀颜色",
    },
    ui_col_hm_ke = {
        en = "Elite Kill Color",
        ["zh-cn"] = "精英击杀颜色",
    },
    ui_col_hm_ks = {
        en = "Specialist Kill Color",
        ["zh-cn"] = "专家击杀颜色",
    },
    ui_col_hm_kb = {
        en = "Boss Kill Color",
        ["zh-cn"] = "Boss 击杀颜色",
    },
    ui_color_white = {
        en = "White",
        ["zh-cn"] = "纯白",
    },
    ui_color_bfv_orange = {
        en = "BFV Orange",
        ["zh-cn"] = "战地橙",
    },
    ui_color_bf1_gold = {
        en = "BF1 Gold",
        ["zh-cn"] = "BF1 金",
    },
    ui_color_elite_yellow = {
        en = "Elite Yellow",
        ["zh-cn"] = "精英黄",
    },
    ui_color_crit_amber = {
        en = "Crit Amber",
        ["zh-cn"] = "暴击琥珀",
    },
    ui_color_kill_red = {
        en = "Kill Red",
        ["zh-cn"] = "击杀红",
    },
    ui_color_bfv_boss = {
        en = "BFV Boss Red",
        ["zh-cn"] = "Boss 深红",
    },
    ui_color_boss_magenta = {
        en = "Magenta Boss",
        ["zh-cn"] = "品红 Boss",
    },
    ui_color_special_purple = {
        en = "Special Purple",
        ["zh-cn"] = "专家紫",
    },
    ui_color_armor_ice = {
        en = "Armor Ice",
        ["zh-cn"] = "护甲冰蓝",
    },
    ui_color_deflect_blue = {
        en = "Deflect Blue",
        ["zh-cn"] = "弹开深蓝",
    },
    ui_color_tactical_green = {
        en = "Tactical Green",
        ["zh-cn"] = "战术绿",
    },
    ui_stage_live_hint = {
        en = "1:1 LIVE GAME ENGINE PREVIEW STAGE (REAL HUD CLASSES & REAL AUDIO)",
        ["zh-cn"] = "1:1 真游戏引擎实景预览区（直接驱动真实 HUD 与实时音效）",
    },
    ui_right_stage_title = {
        en = "LIVE PREVIEW & SIMULATOR",
        ["zh-cn"] = "实景预览与模拟触发",
    },
    ui_streak_off = {
        en = "STREAK: OFF",
        ["zh-cn"] = "连杀：关",
    },
    ui_streak_active = {
        en = "STREAK x%s",
        ["zh-cn"] = "连杀 x%s",
    },
    ui_contrast_trans = {
        en = "Stage: Clear",
        ["zh-cn"] = "底色：透明实景",
    },
    ui_contrast_dark = {
        en = "Stage: Dark",
        ["zh-cn"] = "底色：深色高对比",
    },
    ui_contrast_light = {
        en = "Stage: Bright",
        ["zh-cn"] = "底色：浅色对比",
    },
    ui_crosshair_on = {
        en = "Crosshair: ON",
        ["zh-cn"] = "准星参考：开",
    },
    ui_crosshair_off = {
        en = "Crosshair: OFF",
        ["zh-cn"] = "准星参考：关",
    },
    ui_btn_calib = {
        en = "Fullscreen 1:1 Calibration (F)",
        ["zh-cn"] = "进入全屏 1:1 实景校准 (F)",
    },
    ui_sim_hit_header = {
        en = "SIMULATE HIT (AUDIO + HUD)",
        ["zh-cn"] = "模拟命中触发（音画同步）",
    },
    ui_sim_kill_header = {
        en = "SIMULATE KILL & STREAK (AUDIO + HUD)",
        ["zh-cn"] = "模拟击杀与连杀（音画同步）",
    },
    ui_sim_hit_normal = {
        en = "Normal Hit",
        ["zh-cn"] = "普通命中",
    },
    ui_sim_hit_hs = {
        en = "Weakspot",
        ["zh-cn"] = "弱点爆头",
    },
    ui_sim_hit_crit = {
        en = "Critical",
        ["zh-cn"] = "暴击命中",
    },
    ui_sim_hit_ar = {
        en = "Armor Red.",
        ["zh-cn"] = "护甲减伤",
    },
    ui_sim_hit_ab = {
        en = "Deflected",
        ["zh-cn"] = "护甲弹开",
    },
    ui_sim_hit_melee = {
        en = "Melee Hit",
        ["zh-cn"] = "近战命中",
    },
    ui_sim_kill_normal = {
        en = "Normal Kill",
        ["zh-cn"] = "普通击杀",
    },
    ui_sim_kill_hs = {
        en = "Headshot",
        ["zh-cn"] = "爆头击杀",
    },
    ui_sim_kill_elite = {
        en = "Elite Kill",
        ["zh-cn"] = "精英击杀",
    },
    ui_sim_kill_special = {
        en = "Specialist",
        ["zh-cn"] = "专家击杀",
    },
    ui_sim_kill_boss = {
        en = "Boss Kill",
        ["zh-cn"] = "Boss 击杀",
    },
    ui_sim_reset_streak = {
        en = "Reset Streak",
        ["zh-cn"] = "重置连杀",
    },
    ui_sim_smart_next = {
        en = "Streak +1 (R)",
        ["zh-cn"] = "连杀 +1 试播 (R)",
    },
    ui_sim_loop_start = {
        en = "Auto Loop: OFF",
        ["zh-cn"] = "自动循环：关",
    },
    ui_sim_loop_stop = {
        en = "Auto Loop: ON",
        ["zh-cn"] = "停止自动循环",
    },
    ui_sim_clear = {
        en = "Clear Preview HUD",
        ["zh-cn"] = "清空当前预览画面",
    },
    ui_calib_hit = {
        en = "Trigger Crit",
        ["zh-cn"] = "触发暴击",
    },
    ui_calib_kill = {
        en = "Trigger HS",
        ["zh-cn"] = "触发爆头",
    },
    ui_calib_boss = {
        en = "Trigger Boss",
        ["zh-cn"] = "触发 Boss",
    },
    ui_calib_exit = {
        en = "Exit (F / ESC)",
        ["zh-cn"] = "退出校准 (F/ESC)",
    },
    ui_insp_default_title = {
        en = "Hover any setting for details",
        ["zh-cn"] = "悬停任意设置项查看说明",
    },
    ui_insp_default_desc = {
        en = "All changes sync directly to DMF settings in real time. Center stage renders the exact gameplay HUD classes at 1:1 screen coordinates across 1080p, 2K and 4K.",
        ["zh-cn"] = "所有修改实时同步至 DMF 配置，无需额外保存。中间实景舞台直接驱动真实游戏 HUD，1080p / 2K / 4K 均为 1:1 实战位置与比例。",
    },
    ui_insp_entry_hint = {
        en = "Entries: Top of DMF Mod Options  |  Chat /hks",
        ["zh-cn"] = "入口：DMF 模组选项顶部  |  聊天命令 /hks",
    },
    ui_insp_cur = {
        en = "Current",
        ["zh-cn"] = "当前",
    },
    ui_insp_def = {
        en = "Default",
        ["zh-cn"] = "默认",
    },
    ui_bottom_legend = {
        en = "[R] Trigger Preview    [F] Fullscreen 1:1 Calibration    [ESC] Close / Back",
        ["zh-cn"] = "[R] 试播当前预览    [F] 全屏 1:1 实景校准    [ESC] 关闭窗口 / 返回",
    },
    ui_sync_status = {
        en = "DMF Settings Synced Live",
        ["zh-cn"] = "已实时同步至 DMF 配置",
    },
    ui_warn_need_killstreak = {
        en = "Killstreak counter is OFF. CF / Valorant require Killstreak ON.",
        ["zh-cn"] = "连杀计数器当前关闭，CF / Valorant 需开启连杀才会生效。",
    },
    ui_modal_audio_title = {
        en = "Select Audio Source",
        ["zh-cn"] = "选择游戏音源",
    },
    ui_modal_audio_tip = {
        en = "Click [>] to audition without closing; click a card to select and play immediately.",
        ["zh-cn"] = "点右侧 [>] 可不关弹窗直接对比试听；点卡片主体立即选中并试播。",
    },
    ui_modal_presets_title = {
        en = "One-Click Style Presets",
        ["zh-cn"] = "风格一键预设",
    },
    ui_modal_presets_tip = {
        en = "Apply a complete audio + HUD preset package instantly. You can still fine-tune any setting afterward.",
        ["zh-cn"] = "一键组合推荐的音效、击杀图标、击中反馈与文字开关，套用后仍可随时自由微调。",
    },
    ui_modal_reset_title = {
        en = "Reset Current Category",
        ["zh-cn"] = "确认重置当前分类",
    },
    ui_modal_reset_desc = {
        en = "Restore all settings in [%s] back to their factory defaults?",
        ["zh-cn"] = "确定要将【%s】下的全部设置恢复为默认值吗？其他分类配置不受影响。",
    },
    ui_preset_bfv_title = {
        en = "Battlefield V Tactical Suite",
        ["zh-cn"] = "战地 V 战术全套",
    },
    ui_preset_bfv_desc = {
        en = "BFV hit/kill SFX + BFV skull queue & 3-layer text + Tactical mechanical hitmarker.",
        ["zh-cn"] = "BFV 经典命中/击杀音效 + BFV 骷髅队列与三层文字 + Tactical 机械弹射准星。",
    },
    ui_preset_bf1_title = {
        en = "Battlefield 1 Immersion Suite",
        ["zh-cn"] = "战地 1 战报沉浸套",
    },
    ui_preset_bf1_desc = {
        en = "Crisp BF1 coin-chime SFX + BF1 2-cell war banner + Darktide Enhanced hitmarker.",
        ["zh-cn"] = "BF1 清脆金币击杀音 + BF1 双格战报扫光横幅 + 暗潮强化版击中反馈。",
    },
    ui_preset_cf_title = {
        en = "CrossFire Killstreak Suite",
        ["zh-cn"] = "穿越火线连杀套",
    },
    ui_preset_cf_desc = {
        en = "CF male killstreak announcer + CF 1-6 kill icons + Killstreak enabled + CODMW2019 hit SFX.",
        ["zh-cn"] = "CF 男声连杀语音 + CF 1-6 杀经典图标（自动开启连杀）+ MW2019 清脆命中音。",
    },
    ui_preset_val_title = {
        en = "Valorant Ace Suite",
        ["zh-cn"] = "无畏契约五杀套",
    },
    ui_preset_val_desc = {
        en = "Valorant ascending kill chimes & UI FX + Valorant emblem & particles + BF2042 hitmarker.",
        ["zh-cn"] = "Valorant 升调音阶与 UI 伴随音 + 徽章与粒子特效 + BF2042 击中反馈。",
    },
    ui_preset_bf4_title = {
        en = "Battlefield 4 Pure Score Feed",
        ["zh-cn"] = "战地 4 纯粹文字信息套",
    },
    ui_preset_bf4_desc = {
        en = "Clean screen without kill icons + BF4 cascading score feed & rolling tally + BF2042/BF1 SFX.",
        ["zh-cn"] = "关闭击杀图标保持极简视野 + BF4 瀑布流文字与滚分总计 + BF2042/BF1 音效。",
    },
    ui_action_bgm_play = {
        en = "Preview BGM",
        ["zh-cn"] = "试听大厅 BGM",
    },
    ui_action_bgm_stop = {
        en = "Stop BGM Preview",
        ["zh-cn"] = "停止 BGM 试听",
    },
    ui_action_bgm_desc = {
        en = "Audition built-in or UserAudio/BGM tracks directly via SimpleAudio.",
        ["zh-cn"] = "通过 SimpleAudio 直接试听内置或 UserAudio/BGM 曲目，关闭窗口自动停止。",
    },
    ui_diag_backends = {
        en = "Dependency Backends",
        ["zh-cn"] = "前置依赖后端状态",
    },
    ui_diag_backends_desc = {
        en = "Shows whether SimpleAudio and SimpleAssets are active.",
        ["zh-cn"] = "实时检测 SimpleAudio 与 SimpleAssets 前置是否已正常接管。",
    },
    ui_diag_user_audio = {
        en = "UserAudio Playlists",
        ["zh-cn"] = "UserAudio 自定义清单统计",
    },
    ui_diag_user_audio_desc = {
        en = "Counts of valid Normal/Headshot Hit, Kill and BGM files scanned from UserAudio/.",
        ["zh-cn"] = "展示当前从 UserAudio/ 目录校验通过的命中（普通/爆头）、击杀与 BGM 数量。",
    },
    ui_action_rescan = {
        en = "Rescan UserAudio",
        ["zh-cn"] = "重新扫描 UserAudio",
    },
    ui_action_rescan_desc = {
        en = "Re-read UserAudio/Hit, Kill and BGM playlists immediately without restarting the game.",
        ["zh-cn"] = "无需重启游戏，立即重新读取并校验 UserAudio 下的全部自定义清单。",
    },
    ui_action_test_custom_hit = {
        en = "Test Custom Hit",
        ["zh-cn"] = "试播自定义命中",
    },
    ui_action_test_custom_kill = {
        en = "Test Custom Kill",
        ["zh-cn"] = "试播自定义击杀",
    },
    ui_action_test_custom_desc = {
        en = "Plays a sample through the real UserAudio chain (falls back to built-in BFV if empty).",
        ["zh-cn"] = "走真实 UserAudio 播放与回退链路试播（若未配置则自动回退内置 BFV）。",
    },
    ui_action_test_custom_hit_desc = {
        en = "Auditions a clip from UserAudio/Hit/playlist.txt using the real playback & fallback chain (falls back to built-in BFV if empty).",
        ["zh-cn"] = "通过真实 UserAudio/Hit/playlist.txt 播放与回退链路试播自定义命中音效（若清单为空则自动回退内置 BFV）。",
    },
    ui_action_test_custom_kill_desc = {
        en = "Auditions a clip from UserAudio/Kill/playlist.txt using the real playback & fallback chain (falls back to built-in BFV if empty).",
        ["zh-cn"] = "通过真实 UserAudio/Kill/playlist.txt 播放与回退链路试播自定义击杀音效（若清单为空则自动回退内置 BFV）。",
    },
    -- Detailed per-option descriptions (used by both Visual Settings Inspector & DMF tooltips)
    ui_desc_hit_sound_enabled = {
        en = "Enable or disable custom Mod hit feedback sounds for ranged, melee, DoT and companion hits.",
        ["zh-cn"] = "开启或关闭 Mod 自定义命中音效（涵盖远程、近战、持续伤害与同伴命中）。",
    },
    ui_desc_hit_volume = {
        en = "Master volume for all Mod hit sounds (0%% to 100%%), scaled alongside Darktide's in-game SFX slider.",
        ["zh-cn"] = "控制所有 Mod 命中音效的音量（0%%–100%%），会与游戏内自带的音效总音量联动缩放。",
    },
    ui_desc_hit_target = {
        en = "Filter which enemy tiers trigger Mod hit sounds: All enemies, Elites only, Specialists only, or Elites + Specialists + Bosses.",
        ["zh-cn"] = "筛选触发命中音效的敌人阶层：全部敌人、仅精英、仅专家，或仅精英/专家/Boss。",
    },
    ui_desc_hit_game_normal = {
        en = "Audio source played on non-weakspot ranged hits. Supports 19 built-in game packs plus Custom (UserAudio/Hit/playlist.txt).",
        ["zh-cn"] = "远程普通命中（非弱点）时播放的音源。支持 19 款内置游戏音效包及自定义音频（UserAudio/Hit/playlist.txt）。",
    },
    ui_desc_hit_headshot_game = {
        en = "Audio source played on ranged weakspot (headshot) hits. Supports 19 built-in packs plus Custom (falls back to Custom normal, then BFV).",
        ["zh-cn"] = "远程弱点（爆头）命中时播放的音源。支持 19 款内置音效包与自定义音频（无爆头池时依次回退自定义普通与 BFV）。",
    },
    ui_desc_hit_melee = {
        en = "Enable Mod hit sounds for melee attacks. Turn off if you only want custom hit audio on ranged weapons.",
        ["zh-cn"] = "控制近战攻击是否播放 Mod 命中音效。关闭后仅远程武器触发自定义命中音。",
    },
    ui_desc_hit_melee_normal = {
        en = "Audio source played on non-weakspot melee hits when Melee Hit Sounds are enabled. Supports all built-in packs and Custom.",
        ["zh-cn"] = "开启近战命中音效后，近战普通命中播放的音源。支持全部内置游戏音效包与自定义音频。",
    },
    ui_desc_hit_melee_headshot = {
        en = "Audio source played on melee weakspot (headshot) hits when Melee Hit Sounds are enabled. Supports all built-in packs and Custom.",
        ["zh-cn"] = "开启近战命中音效后，近战弱点（爆头）命中播放的音源。支持全部内置游戏音效包与自定义音频。",
    },
    ui_desc_hit_dot = {
        en = "Allow Damage-over-Time ticks (burn, bleed, soulblaze, poison, electrocution) to trigger Mod hit sounds.",
        ["zh-cn"] = "允许持续伤害（燃烧、流血、灵火、毒素、电击等 DoT 跳伤）触发 Mod 命中音效。",
    },
    ui_desc_companion_hit_sound = {
        en = "Allow companion attacks (Cyber-Mastiff, Servo-Skull) to trigger Mod hit sounds.",
        ["zh-cn"] = "允许同伴单位（赛博猎犬、伺服颅骨）的直接攻击触发 Mod 命中音效。",
    },
    ui_desc_game_hit_sound = {
        en = "Keep or mute Darktide's native hit confirmation Wwise sounds. Automatically restored when the Mod or Master Switch is off.",
        ["zh-cn"] = "保留或静音暗潮原生命中反馈音效（Wwise）。关闭总开关或禁用 Mod 时会自动恢复原版音效。",
    },
    ui_desc_kill_sound_enabled = {
        en = "Enable or disable custom Mod kill sounds (regular, headshot, Elite/Special tier, Boss, or CF/Valorant killstreak audio).",
        ["zh-cn"] = "开启或关闭 Mod 自定义击杀音效（含常规、爆头、精英/专家独立音源、Boss 专属音与 CF/Valorant 连杀音）。",
    },
    ui_desc_kill_volume = {
        en = "Volume for normal kills, Elite/Special kills, Boss kills, and CF/Valorant killstreak audio (0%% to 100%%).",
        ["zh-cn"] = "控制普通击杀、精英/专家击杀、Boss 击杀及 CF/Valorant 连杀音效的音量（0%%–100%%）。",
    },
    ui_desc_kill_headshot_volume = {
        en = "Independent volume for headshot kill sounds (including BFV's headshot tail and CF headshot voice, 0%% to 100%%).",
        ["zh-cn"] = "爆头击杀音效的独立音量（含 BFV 爆头双层尾音与 CF 爆头语音，0%%–100%%）。",
    },
    ui_desc_kill_target = {
        en = "Filter which enemy tiers trigger Mod kill sounds and feed the killstreak sound counters.",
        ["zh-cn"] = "筛选触发击杀音效的敌人阶层，同时决定哪些击杀会计入连杀音效计数器。",
    },
    ui_desc_killstreak_sound_style = {
        en = "Choose killstreak audio mode: Off (use regular/tier/Boss kill sounds), CF (CrossFire announcer), or Valorant (ascending kill chimes). Requires Killstreak ON.",
        ["zh-cn"] = "选择连杀音效风格：关闭（使用常规/阶层/Boss 击杀音）、CF（穿越火线语音播报）或 Valorant（无畏契约升调音阶）。需开启独立连杀计数器。",
    },
    ui_desc_cf_kill_voice = {
        en = "Select CrossFire killstreak announcer voice gender (Male / Female) when Killstreak Sound Style is set to CF.",
        ["zh-cn"] = "当连杀音效风格为 CF 时，切换穿越火线连杀语音播报的男声或女声。",
    },
    ui_desc_valorant_ui_fx = {
        en = "Play Valorant's crisp metallic UI companion chime alongside the ascending killstreak audio when Killstreak Sound Style is Valorant.",
        ["zh-cn"] = "当连杀音效风格为 Valorant 时，叠加播放无畏契约清脆的 UI 伴随音效。",
    },
    ui_desc_kill_game_normal = {
        en = "Audio source for regular non-headshot kills (active when Killstreak Sound Style is Off or Killstreak is disabled). Supports Custom (UserAudio/Kill/playlist.txt).",
        ["zh-cn"] = "常规普通击杀音源（未启用连杀音效时生效）。支持内置多款游戏音效与自定义音频（UserAudio/Kill/playlist.txt）。",
    },
    ui_desc_kill_headshot_game = {
        en = "Audio source for headshot kills (BFV includes its signature dual-layer metallic tail). Active when Killstreak Sound is Off and Use Normal Sound is Off.",
        ["zh-cn"] = "爆头击杀音源（选择 BFV 时附带标志性金属共鸣尾音）。未启用连杀音效且未勾选「爆头使用普通击杀音效」时生效。",
    },
    ui_desc_kill_headshot_use_normal = {
        en = "Use the Normal Kill audio bank for headshot kills instead of a separate headshot clip (also disables BFV's extra headshot tail).",
        ["zh-cn"] = "开启后，爆头击杀改用普通击杀音源（不再单独播放爆头变体与 BFV 爆头尾音）。",
    },
    ui_desc_kill_elite_game = {
        en = "Optional dedicated kill sound for Elite enemies when Killstreak Sound is Off. Select Follow Default to inherit Normal/Headshot Kill Source.",
        ["zh-cn"] = "关闭连杀音效时为精英敌人单独指定击杀音源（默认「跟随常规击杀音效」，优先于杂兵音但低于 Boss 专属音）。",
    },
    ui_desc_kill_special_game = {
        en = "Optional dedicated kill sound for Specialist enemies when Killstreak Sound is Off. Select Follow Default to inherit Normal/Headshot Kill Source.",
        ["zh-cn"] = "关闭连杀音效时为专家敌人单独指定击杀音源（默认「跟随常规击杀音效」，优先级高于精英与普通击杀）。",
    },
    ui_desc_kill_melee_sound = {
        en = "Enable Mod kill sounds for melee kills. Turn off if you only want custom kill audio on ranged/blitz/ability kills.",
        ["zh-cn"] = "控制近战击杀是否播放 Mod 击杀音效。关闭后近战击杀不发声，但不影响击杀图标与战报显示。",
    },
    ui_desc_kill_dot = {
        en = "Allow kills caused by Damage-over-Time effects (burn, bleed, soulblaze, toxin, shock) to play Mod kill sounds.",
        ["zh-cn"] = "允许持续伤害（燃烧、流血、灵火、毒素、电击等 DoT）造成的击杀播放 Mod 击杀音效。",
    },
    ui_desc_companion_kill_sound = {
        en = "Allow kills scored by your companions (Cyber-Mastiff, Servo-Skull) to play Mod kill sounds.",
        ["zh-cn"] = "允许同伴单位（赛博猎犬、伺服颅骨）完成的击杀播放 Mod 击杀音效。",
    },
    ui_desc_game_kill_sound = {
        en = "Keep or mute Darktide's native kill confirmation Wwise sounds. Automatically restored when the Mod or Master Switch is off.",
        ["zh-cn"] = "保留或静音暗潮原生击杀反馈音效（Wwise）。关闭总开关或禁用 Mod 时会自动恢复原版音效。",
    },
    ui_desc_kill_icon_enabled = {
        en = "Master toggle for the Kill Icon HUD (BFV, BF1, CF, or Valorant). Independent of kill sounds and BF4 text feed.",
        ["zh-cn"] = "击杀图标 HUD 总开关（控制 BFV / BF1 / CF / Valorant 图标显示），独立于击杀音效与 BF4 文字战报。",
    },
    ui_desc_kill_icon_style = {
        en = "Select the active Kill Icon HUD style: Battlefield V skull queue, Battlefield 1 war banner, CrossFire streak badges, or Valorant emblems.",
        ["zh-cn"] = "切换游戏内显示的击杀图标风格：战地 V 队列骷髅、战地 1 双格战报横幅、穿越火线连杀图标或无畏契约徽章。",
    },
    ui_desc_kill_icon_target = {
        en = "Filter which enemy tiers display Kill Icons and increment CF/Valorant icon streak counters.",
        ["zh-cn"] = "筛选触发击杀图标的敌人阶层，同时决定哪些击杀会计入 CF / Valorant 图标连杀计数。",
    },
    ui_desc_kill_dot_icon = {
        en = "Allow Damage-over-Time kills (burn, bleed, soulblaze, toxin, shock) to show Kill Icons and BF4 feed entries.",
        ["zh-cn"] = "允许持续伤害（DoT）造成的击杀显示击杀图标与 BF4 文字战报，与 DoT 击杀音效独立控制。",
    },
    ui_desc_companion_kill_icon = {
        en = "Allow companion kills (Cyber-Mastiff, Servo-Skull) to show Kill Icons and BF4 feed entries.",
        ["zh-cn"] = "允许同伴单位（赛博猎犬、伺服颅骨）完成的击杀显示击杀图标与 BF4 文字战报。",
    },
    ui_desc_bf5_boss_icon = {
        en = "Show Battlefield V's 12-tooth Destroy-Vehicle gear icon with spin & shockwave when killing a Boss or Monstrosity.",
        ["zh-cn"] = "击杀 Boss 或巨兽时显示《战地 V》12 齿载具摧毁齿轮图标及专属旋转与冲击波特效。",
    },
    ui_desc_bf5_col_normal = {
        en = "RGB color for normal-enemy BFV kill skulls and their settle shockwaves (used in both Classic and Enemy Tier color modes).",
        ["zh-cn"] = "BFV 普通敌人击杀骷髅与落位冲击波的 RGB 颜色（经典模式与敌人阶层模式均生效）。",
    },
    ui_desc_bf5_col_headshot = {
        en = "RGB color for headshot BFV kill skulls and shockwaves when BFV Icon Color Mode is set to Classic.",
        ["zh-cn"] = "当 BFV 配色模式为「经典模式」时，爆头击杀骷髅与冲击波的 RGB 颜色。",
    },
    ui_desc_bf5_col_elite = {
        en = "RGB color for Elite-enemy BFV kill icons and shockwaves when BFV Icon Color Mode is set to Enemy Tier.",
        ["zh-cn"] = "当 BFV 配色模式为「敌人阶层模式」时，精英敌人击杀图标与冲击波的 RGB 颜色（默认荣耀金）。",
    },
    ui_desc_bf5_col_special = {
        en = "RGB color for Specialist-enemy BFV kill icons and shockwaves when BFV Icon Color Mode is set to Enemy Tier.",
        ["zh-cn"] = "当 BFV 配色模式为「敌人阶层模式」时，专家敌人击杀图标与冲击波的 RGB 颜色（默认霓虹紫）。",
    },
    ui_desc_bf5_col_boss = {
        en = "RGB color for Boss/Monstrosity BFV gear icons and shockwaves (active when BFV Boss Icon is ON or in Enemy Tier mode).",
        ["zh-cn"] = "BFV Boss / 巨兽击杀齿轮图标与冲击波的 RGB 颜色（开启 Boss 图标或敌人阶层模式时生效）。",
    },
    ui_desc_icon_opacity = {
        en = "Overall transparency of this Kill Icon HUD (0%% = invisible, 100%% = fully opaque).",
        ["zh-cn"] = "调整该套击杀图标 HUD 的整体不透明度（0%% 为完全透明，100%% 为完全不透明）。",
    },
    ui_desc_icon_size = {
        en = "Scale multiplier for this Kill Icon HUD (0.5x to 2.0x, combined with Darktide's account HUD scale).",
        ["zh-cn"] = "调整该套击杀图标 HUD 的显示缩放倍率（0.5x–2.0x，并与游戏账号 HUD 缩放比例联动）。",
    },
    ui_desc_bf5_duration = {
        en = "How long BFV kill skulls stay on screen before their staggered wave fade-out begins (1.0s to 4.5s).",
        ["zh-cn"] = "BFV 击杀骷髅队列在触发波浪淡出前的屏幕停留时长（1.0–4.5 秒）。",
    },
    ui_desc_icon_pos_x = {
        en = "Horizontal anchor position on screen (0%% = Left edge, 50%% = Center, 100%% = Right edge).",
        ["zh-cn"] = "图标在屏幕上的水平锚点位置（0%% 为最左侧，50%% 为正中央，100%% 为最右侧）。",
    },
    ui_desc_icon_pos_y = {
        en = "Vertical anchor position on screen (0%% = Bottom, 50%% = Center, 100%% = Top). Press [F] for fullscreen 1:1 calibration.",
        ["zh-cn"] = "图标在屏幕上的垂直锚点位置（0%% 为底部，50%% 为正中，100%% 为顶部）。可按 [F] 进入全屏 1:1 校准。",
    },
    ui_desc_bf5_text_enabled = {
        en = "Display Battlefield V's centered 3-tier text feedback below the skull queue: enemy/weapon kill line, bonus breakdown, and rolling total score.",
        ["zh-cn"] = "在 BFV 骷髅队列下方显示居中三层文字反馈：击杀敌名/武器主行、加分明细列与滚动累计总分。",
    },
    ui_desc_bf5_hit_score = {
        en = "Show live ENEMY HIT damage score (+%% HP dealt) in the BFV text stack while damaging enemies before a kill.",
        ["zh-cn"] = "在未击杀敌人前的持续输出阶段，于 BFV 文字区域实时累计显示「命中敌人」伤血得分（按造成血量百分比换算）。",
    },
    ui_desc_bf5_text_scale = {
        en = "Font scale multiplier for the BFV 3-tier text kill & hit score feedback (50%% to 150%%).",
        ["zh-cn"] = "BFV 三层文字击杀信息与击中计分的字体缩放倍率（50%%–150%%）。",
    },
    ui_desc_bf1_display_mode = {
        en = "Choose Battlefield 1 layout: Dual-Box Banner (icon + victim/weapon + score/damage card) or Icon Only (compact emblem without card).",
        ["zh-cn"] = "选择战地 1 显示模式：「双格战报横幅」（含图标、敌名/武器与分值卡片）或「仅图标」（极简无卡片模式）。",
    },
    ui_desc_bf1_value_mode = {
        en = "Metric displayed in the right cell of the BF1 banner: Combat Score (+100/200/250/500) or Final Hit Damage.",
        ["zh-cn"] = "设置 BF1 战报横幅右侧数值格显示内容：经典战斗得分（+100/200/250/500）或致死一击伤害值。",
    },
    ui_desc_bf1_victim_color = {
        en = "Victim name coloring in the BF1 banner: Classic BF1 Red or color-coded by Enemy Tier (Normal / Elite / Specialist / Boss).",
        ["zh-cn"] = "设置 BF1 战报中敌方名称的文字配色：经典战地 1 猩红，或按普通 / 精英 / 专家 / Boss 阶层自动变色。",
    },
    ui_desc_bf1_boss_icon = {
        en = "Use the dedicated BF1 Boss emblem with rotating highlight and extended hold duration on Boss/Monstrosity kills.",
        ["zh-cn"] = "击杀 Boss 或巨兽时使用 BF1 专属 Boss 徽章，附带旋转高光与更长停留保护时间。",
    },
    ui_desc_bf1_col_normal = {
        en = "RGB tint for normal-enemy BF1 kill icons, banner accent bar and light sweep.",
        ["zh-cn"] = "BF1 普通敌人击杀图标、横幅左侧高光边条与扫光基底的 RGB 颜色。",
    },
    ui_desc_bf1_col_headshot = {
        en = "RGB tint for headshot BF1 kill icons, accent bar and value flash when BF1 Icon Color Mode is Classic.",
        ["zh-cn"] = "当 BF1 配色模式为「经典模式」时，爆头击杀图标、高光边条与分值闪色的 RGB 颜色。",
    },
    ui_desc_bf1_col_elite = {
        en = "RGB tint for Elite-enemy BF1 kill icons and banner accents when BF1 Icon Color Mode is Enemy Tier.",
        ["zh-cn"] = "当 BF1 配色模式为「敌人阶层模式」时，精英敌人图标与横幅高光边条的 RGB 颜色。",
    },
    ui_desc_bf1_col_special = {
        en = "RGB tint for Specialist-enemy BF1 kill icons and banner accents when BF1 Icon Color Mode is Enemy Tier.",
        ["zh-cn"] = "当 BF1 配色模式为「敌人阶层模式」时，专家敌人图标与横幅高光边条的 RGB 颜色。",
    },
    ui_desc_bf1_col_boss = {
        en = "RGB tint for Boss/Monstrosity BF1 kill icons and banner accents (defaults to crimson if left pure white in Enemy Tier mode).",
        ["zh-cn"] = "BF1 Boss / 巨兽图标与横幅高光边条的 RGB 颜色（阶层模式下保持默认纯白时会自动改用猩红区分普通敌人）。",
    },
    ui_desc_bf1_bg_opacity = {
        en = "Dark backdrop opacity behind the BF1 war banner card (0%% = transparent, 100%% = solid dark panel; Banner mode only).",
        ["zh-cn"] = "BF1 双格战报横幅深色底板的背景不透明度（0%% 透明，100%% 全不透；仅在双格横幅模式下生效）。",
    },
    ui_desc_bf1_duration = {
        en = "How long each BF1 kill banner stays displayed before collapsing vertically (1.5s to 4.5s; Boss kills hold 1.35x longer).",
        ["zh-cn"] = "BF1 战报横幅在纵向收合退场前的停留时长（1.5–4.5 秒；Boss 击杀自动延长至 1.35 倍）。",
    },
    ui_desc_val_emblem_style = {
        en = "Switch Valorant killstreak center emblem silhouette between Skull (classic) and X-Mark (alternative).",
        ["zh-cn"] = "切换无畏契约连杀徽章中心图标造型：经典骷髅（Skull）或交叉星芒（X-Mark）。",
    },
    ui_desc_val_particle_fx = {
        en = "Enable Valorant's animated flame, spark bursts and radial light rays around the emblem (turn off for a minimal badge).",
        ["zh-cn"] = "开启或关闭无畏契约击杀徽章周围的火焰、火花爆裂与放射光效（关闭后仅保留简洁徽章与连杀弧段）。",
    },
    ui_desc_hm_style = {
        en = "Choose one of 3 built-in 512x512 dual-layer (white fill + dark outline) hitmarker styles: Tactical Modern, Battlefield 2042 Native, or Darktide Native Enhanced.",
        ["zh-cn"] = "选择 3 套内置 512x512 双层高清击中反馈样式（纯白主层 + 暗影描边）：现代战术融合风、战地 2042 原生风或暗潮原生增强风。",
    },
    ui_desc_hm_opacity = {
        en = "Overall opacity of the Custom Hitmarker and its kill echo wave (10%% to 100%%).",
        ["zh-cn"] = "控制自定义准星击中反馈本体及击杀残影波的整体不透明度（10%%–100%%）。",
    },
    ui_desc_hm_col_normal = {
        en = "Hitmarker color for standard non-weakspot damaging hits (default vanilla pure white).",
        ["zh-cn"] = "普通非弱点有效命中时的准星反馈颜色（默认原版纯白）。",
    },
    ui_desc_hm_col_weakspot = {
        en = "Hitmarker color for weakspot (headshot) hits (uses the reinforced weakspot silhouette; default vanilla white, freely customizable).",
        ["zh-cn"] = "弱点（爆头）命中时的准星反馈颜色（自动切换弱点加强造型；默认原版纯白，可自由改为金黄等醒目色）。",
    },
    ui_desc_hm_col_crit = {
        en = "Hitmarker color for critical strikes (takes priority over weakspot and normal hit colors; default orange).",
        ["zh-cn"] = "暴击命中时的准星反馈颜色（优先级高于弱点与普通命中；默认原版橙色）。",
    },
    ui_desc_hm_col_ar = {
        en = "Hitmarker color when damage is reduced by enemy armor (carapace/flak mitigation; default ice blue).",
        ["zh-cn"] = "攻击被敌人护甲减伤（如甲壳/防弹甲减免）时的准星反馈颜色（默认浅冰蓝）。",
    },
    ui_desc_hm_col_ab = {
        en = "Hitmarker color for 0-damage deflected hits, shield blocks, and Captain/Twin void shields (highest non-kill priority; default deep sky blue).",
        ["zh-cn"] = "0 伤害弹刀、盾牌格挡以及刺杀队长/双子虚空护盾吸收时的准星反馈颜色（非击杀最高优先级；默认深天蓝）。",
    },
    ui_desc_hm_col_kn = {
        en = "Hitmarker color & echo wave tint for normal-enemy kills (switches to the kill cross silhouette; default classic red).",
        ["zh-cn"] = "击杀普通敌人时的准星反馈与残影波颜色（自动切换击杀造型；默认经典红）。",
    },
    ui_desc_hm_col_ke = {
        en = "Hitmarker color & echo wave tint for Elite-enemy kills (default glory gold).",
        ["zh-cn"] = "击杀精英敌人时的准星反馈与残影波颜色（默认荣耀金）。",
    },
    ui_desc_hm_col_ks = {
        en = "Hitmarker color & echo wave tint for Specialist-enemy kills (default neon purple).",
        ["zh-cn"] = "击杀专家敌人时的准星反馈与残影波颜色（默认霓虹紫）。",
    },
    ui_desc_hm_col_kb = {
        en = "Hitmarker color & echo wave tint for Boss / Monstrosity kills with enlarged impact punch (default crimson magenta).",
        ["zh-cn"] = "击杀 Boss / 巨兽时的准星反馈与残影波颜色，附带放大冲击动效（默认烈焰玫红）。",
    },
    ui_desc_bf4_enabled = {
        en = "Enable the standalone Battlefield 4-style cascading text kill feed & cumulative score tally (works even when Killstreak is OFF).",
        ["zh-cn"] = "启用独立的《战地 4》风格瀑布流文字击杀信息与无加号累计总分（不依赖连杀开关，可单独开启）。",
    },
    ui_desc_bf4_direction = {
        en = "Scroll flow direction of the BF4 text feed: Top-Down (classic BF4 cascade) or Bottom-Up.",
        ["zh-cn"] = "BF4 文字击杀信息的瀑布流排列方向：从上往下（战地 4 原版经典）或从下往上。",
    },
    ui_desc_bf4_line_mode = {
        en = "Main kill line animation: Transform (two-stage terminal typewriter into [Weapon] + red Victim) or Classic (direct event label).",
        ["zh-cn"] = "主击杀行表现模式：「打字机变身」（先打出击杀事件，再变身为 [武器] + 亮红敌名）或「经典直出」。",
    },
    ui_desc_bf4_show_weapon = {
        en = "Display the resolved [Weapon / Blitz / Ability / DoT] tag on BF4 kill lines.",
        ["zh-cn"] = "在 BF4 击杀信息主行中显示精确解析的 [武器 / 闪击 / 技能 / DoT] 击杀方式标签。",
    },
    ui_desc_bf4_show_victim = {
        en = "Display the killed enemy's localized name in bright red on BF4 kill lines.",
        ["zh-cn"] = "在 BF4 击杀信息主行中以亮红色显示被击杀敌人的本地化名称。",
    },
    ui_desc_bf4_target = {
        en = "Filter which enemy tiers appear in the BF4 text feed and advance its Multi-Kill bonus counter.",
        ["zh-cn"] = "筛选显示在 BF4 文字信息中的敌人阶层，同时决定哪些击杀会计入多重击杀加分。",
    },
    ui_desc_bf4_duration = {
        en = "How long BF4 feed lines remain visible before staggered idle fade-out begins (1.0s to 3.0s).",
        ["zh-cn"] = "BF4 文字信息在闲置后开始错峰淡出前的屏幕停留时长（1.0–3.0 秒）。",
    },
    ui_desc_bf4_text_scale = {
        en = "Font & line-height scale multiplier for the BF4 text feed and score tally (50%% to 150%%).",
        ["zh-cn"] = "BF4 文字击杀信息与独立总分栏的整体字号和行距缩放倍率（50%%–150%%）。",
    },
    ui_desc_bf4_pos_x = {
        en = "Horizontal anchor position of the BF4 text feed on screen (0%% = Left, 50%% = Center, 100%% = Right).",
        ["zh-cn"] = "BF4 文字击杀信息在屏幕上的水平位置（0%% 最左，50%% 正中，100%% 最右）。",
    },
    ui_desc_bf4_pos_y = {
        en = "Vertical anchor position of the BF4 text feed on screen (0%% = Bottom, 50%% = Center, 100%% = Top).",
        ["zh-cn"] = "BF4 文字击杀信息在屏幕上的垂直位置（0%% 底部，50%% 正中，100%% 顶部）。",
    },
    ui_desc_lobby_bgm_volume = {
        en = "Volume for Mourningstar hub custom BGM and BGM preview audition (0%% to 100%%), scaled by Darktide's Music slider. Adjusts live in hub/gameplay without restarting; re-applies automatically in the main menu.",
        ["zh-cn"] = "控制哀星号大厅自定义 BGM 与本页试听的音量（0%%–100%%），与游戏内音乐总音量联动；大厅与局内拖动实时生效不切歌，主菜单内松手后自动按新音量重播。",
    },
    ui_sample_victim_normal = {
        en = "Scab Shooter",
        ["zh-cn"] = "血痂射手",
    },
    ui_sample_victim_elite = {
        en = "Scab Mauler",
        ["zh-cn"] = "血痂重锤兵",
    },
    ui_sample_victim_special = {
        en = "Scab Sniper",
        ["zh-cn"] = "血痂狙击手",
    },
    ui_sample_victim_boss = {
        en = "Plague Ogryn",
        ["zh-cn"] = "瘟疫欧格林",
    },
    ui_sample_weapon_normal = {
        en = "Kantrael Lasgun",
        ["zh-cn"] = "坎特雷尔激光枪",
    },
    ui_sample_weapon_elite = {
        en = "Bolter Mk II",
        ["zh-cn"] = "爆弹枪 Mk II",
    },
    ui_sample_weapon_special = {
        en = "Plasma Gun",
        ["zh-cn"] = "等离子枪",
    },
    ui_sample_weapon_boss = {
        en = "Thunder Hammer",
        ["zh-cn"] = "雷霆战锤",
    },
    -- Custom Slug Fonts (v1.6.3)
    custom_fonts_settings = {
        en = "Custom HUD Fonts",
        ["zh-cn"] = "自定义文字字体设置",
    },
    font_bf4_style = {
        en = "BF4 Score Feed Font",
        ["zh-cn"] = "战地 4 计分流字体",
    },
    font_bf4_style_tooltip = {
        en = "Select the font used for Battlefield 4 text kill feed & score tally (only affects this mod, never touches game or other mod text). Auto Match uses BF4 Tactical (Rajdhani).",
        ["zh-cn"] = "选择战地 4 文字击杀信息与总分栏使用的字体（仅影响本 Mod 自身文字，绝不修改游戏原生或其他 Mod 字体）。自动匹配默认使用战地 4 战术体（Rajdhani）。",
    },
    font_bf5_style = {
        en = "BF5 Center Text Font",
        ["zh-cn"] = "战地 5 居中文字字体",
    },
    font_bf5_style_tooltip = {
        en = "Select the font used for Battlefield V centered kill/score/bonus text (only affects this mod). Auto Match uses BF5 Geometric (Jost SemiBold + Medium dual weight).",
        ["zh-cn"] = "选择战地 5 居中三层击杀/总分/加分文字使用的字体（仅影响本 Mod）。自动匹配默认使用战地 5 几何体（Jost 双字重）。",
    },
    font_bf1_style = {
        en = "BF1 Kill Banner Font",
        ["zh-cn"] = "战地 1 战报横幅字体",
    },
    font_bf1_style_tooltip = {
        en = "Select the font used for Battlefield 1 kill banner enemy/weapon/value text (only affects this mod). Auto Match uses BF5/BF1 Geometric (Jost).",
        ["zh-cn"] = "选择战地 1 双格战报横幅中敌人名、武器名与分值使用的字体（仅影响本 Mod）。自动匹配默认使用战地 5/1 几何体（Jost）。",
    },
    font_cjk_fallback = {
        en = "Chinese / CJK Font Layer",
        ["zh-cn"] = "中文字体回退策略",
    },
    font_cjk_fallback_tooltip = {
        en = "Controls the CJK layer paired with custom Latin/digit fonts. Rare glyphs and other languages always fall back cleanly to Darktide's native locale font so missing boxes never appear.",
        ["zh-cn"] = "控制与战地英数字体混排时使用的中文字体层（未来荧黑窄体/标准体或暗潮原生黑体）。任何生僻字与其他语言始终由暗潮原生字库兜底，绝不出现方框缺字。",
    },
    font_style_auto = {
        en = "Auto Match (Recommended)",
        ["zh-cn"] = "自动匹配风格（推荐）",
    },
    font_style_game_default = {
        en = "Game Default (Proxima Nova)",
        ["zh-cn"] = "游戏默认 (Proxima Nova)",
    },
    font_style_bf4 = {
        en = "BF4 Tactical (Rajdhani)",
        ["zh-cn"] = "战地 4 战术体 (Rajdhani)",
    },
    font_style_bf5 = {
        en = "BF5 / BF1 Geometric (Jost)",
        ["zh-cn"] = "战地 5/1 几何体 (Jost)",
    },
    font_style_custom = {
        en = "Custom (UserFonts .slug)",
        ["zh-cn"] = "用户自定义 (UserFonts)",
    },
    font_cjk_auto = {
        en = "Auto Match (Glow Sans)",
        ["zh-cn"] = "跟随风格自动匹配（未来荧黑）",
    },
    font_cjk_native = {
        en = "Darktide Native (Lightweight)",
        ["zh-cn"] = "暗潮原生黑体（最轻量）",
    },
    font_cjk_glow_condensed = {
        en = "Glow Sans Condensed (BF4)",
        ["zh-cn"] = "未来荧黑·窄体（BF4 搭配）",
    },
    font_cjk_glow_normal = {
        en = "Glow Sans Normal (BF5/BF1)",
        ["zh-cn"] = "未来荧黑·标准（BF5/BF1 搭配）",
    },
    font_cjk_custom = {
        en = "Custom CJK (UserFonts .slug)",
        ["zh-cn"] = "用户自定义中文 (UserFonts)",
    },
    ui_cat_fonts = {
        en = "Custom Fonts",
        ["zh-cn"] = "自定义字体",
    },
    ui_cat_fonts_sub = {
        en = "BF4 / BF5 / BF1 Slug HUD typography & UserFonts",
        ["zh-cn"] = "BF4 / BF5 / BF1 战地风格字体与 UserFonts 扩展",
    },
    ui_sec_font_styles = {
        en = "MOD HUD FONT STYLES",
        ["zh-cn"] = "Mod 局内文字字体配置",
    },
    ui_sec_font_user_diag = {
        en = "FONT BACKEND & USERFONTS",
        ["zh-cn"] = "字体后端与 UserFonts 诊断",
    },
    ui_diag_fonts = {
        en = "Slug Font Backend",
        ["zh-cn"] = "Slug 字体后端状态",
    },
    ui_diag_fonts_desc = {
        en = "Shows whether SimpleAssets Slug font loading is active and how many built-in .slug fonts are ready.",
        ["zh-cn"] = "显示 SimpleAssets Slug 字体加载接口是否可用，以及内置 .slug 字体的异步就绪数量。",
    },
    ui_diag_user_fonts = {
        en = "UserFonts Detected",
        ["zh-cn"] = "UserFonts 检测结果",
    },
    ui_diag_user_fonts_desc = {
        en = "Shows custom .slug files detected in Hit_Kill_Sounds/UserFonts/ (via fonts.txt or custom_latin.slug / custom_cjk.slug).",
        ["zh-cn"] = "显示在 Hit_Kill_Sounds/UserFonts/ 中检测到的自定义 .slug 文件（支持 fonts.txt 清单或 custom_latin.slug / custom_cjk.slug）。",
    },
    ui_action_rescan_fonts = {
        en = "Rescan UserFonts Folder",
        ["zh-cn"] = "重新扫描 UserFonts 目录",
    },
    ui_action_rescan_fonts_desc = {
        en = "Re-reads Hit_Kill_Sounds/UserFonts/fonts.txt and probes .slug files immediately without restarting the game.",
        ["zh-cn"] = "重新读取 Hit_Kill_Sounds/UserFonts/fonts.txt 并校验 .slug 文件头，无需重启游戏即可热加载并刷新右侧预览。",
    },
    ui_font_preview_title = {
        en = "CUSTOM FONT LIVE PREVIEW",
        ["zh-cn"] = "自定义字体实时预览",
    },
    ui_font_preview_meta = {
        en = "Target: %s   |   Status: %s",
        ["zh-cn"] = "当前预览：%s   |   状态：%s",
    },
    ui_font_preview_sample = {
        en = "This is a custom font preview sample\nFor now, you can think of it that way\nYaoguang, light the way ahead!\nDarktide Kill Feedback Mod\nHit_Kill_Sounds %s\nAuthor: m4a1_death-Dawn\nHave fun and good hunting!",
        ["zh-cn"] = "这是一段自定义字体测试文本\n你暂时，可以这么理解\n瑶光，照亮前方！\n暗潮击杀反馈Mod\nHit_Kill_Sounds %s\n作者：m4a1_death-Dawn\n祝各位玩的愉快",
    },
    ui_font_preview_footer = {
        en = "Settings UI stays in Darktide native font; only this mod's HUD text uses custom fonts.",
        ["zh-cn"] = "注：/hks 设置界面保持游戏原生字体；自定义字体仅作用于本 Mod 局内文字信息。",
    },
    ui_font_prev_bf4 = {
        en = "BF4 Feed",
        ["zh-cn"] = "BF4 计分流",
    },
    ui_font_prev_bf5 = {
        en = "BF5 Text",
        ["zh-cn"] = "BF5 文字",
    },
    ui_font_prev_bf1 = {
        en = "BF1 Banner",
        ["zh-cn"] = "BF1 战报",
    },
    ui_font_state_native = {
        en = "Game Default",
        ["zh-cn"] = "游戏默认",
    },
    ui_font_state_custom = {
        en = "Custom Slug Active",
        ["zh-cn"] = "自定义 Slug 已生效",
    },
    ui_font_state_loading = {
        en = "Loading .slug...",
        ["zh-cn"] = "正在异步加载 .slug...",
    },
    ui_font_state_failed = {
        en = "Load Failed (Fallback)",
        ["zh-cn"] = "加载失败（已回退原生）",
    },
    ui_font_state_missing = {
        en = "Custom .slug Not Found (Fallback)",
        ["zh-cn"] = "未检测到自定义 .slug（已回退原生）",
    },
    ui_diag_fonts_val_ok = {
        en = "SimpleAssets Slug: OK   |   Built-in: %s/%s",
        ["zh-cn"] = "SimpleAssets Slug：正常   |   内置：%s/%s",
    },
    ui_diag_fonts_val_warn = {
        en = "SimpleAssets Slug: OK   |   Built-in: %s/%s (Failed: %s)",
        ["zh-cn"] = "SimpleAssets Slug：正常   |   内置：%s/%s（失败：%s）",
    },
    ui_diag_fonts_val_unavail = {
        en = "SimpleAssets Slug: Unavailable (Game Default)",
        ["zh-cn"] = "SimpleAssets Slug：不可用（已回退游戏默认）",
    },
    ui_diag_user_fonts_val = {
        en = "Latin: %s   |   CJK: %s",
        ["zh-cn"] = "英数：%s   |   中文：%s",
    },
    ui_diag_user_fonts_val_warn = {
        en = "Latin: %s   |   CJK: %s   |   Warnings: %s",
        ["zh-cn"] = "英数：%s   |   中文：%s   |   警告：%s",
    },
    ui_diag_user_fonts_blocked = {
        en = "Blocked by symlink / path safety check",
        ["zh-cn"] = "已被符号链接或路径安全校验拦截",
    },
    hud_draw_layer = {
        en = "HUD Overlay Layer",
        ["zh-cn"] = "HUD 显示层级",
    },
    hud_draw_layer_tooltip = {
        en = "Adjusts the render layer of all Hit/Kill Sounds icons, text feeds, and custom hitmarker in real time to prevent game HUDs or other mods' UI from covering them (never covers ESC menus or cutscene fades).",
        ["zh-cn"] = "实时调整本 Mod 全部击杀图标、文字击杀信息与自定义 Hitmarker 的渲染层级，防止被游戏自带 HUD 或其他 Mod 的界面遮盖（不会遮挡系统菜单或过场黑屏）。",
    },
    hud_draw_layer_default = {
        en = "Default (Standard)",
        ["zh-cn"] = "默认（标准层级）",
    },
    hud_draw_layer_above_hud = {
        en = "Above Game HUD (380)",
        ["zh-cn"] = "高于常规 HUD (380)",
    },
    hud_draw_layer_above_overlays = {
        en = "Above Overlays & Mods (520)",
        ["zh-cn"] = "高于面板与多数 Mod (520)",
    },
    hud_draw_layer_topmost = {
        en = "HUD Topmost (960)",
        ["zh-cn"] = "HUD 置顶 (960)",
    },
    -- v1.6.4 新增选项
    hit_sound_cooldown = {
        en = "Hit Sound Cooldown (ms)",
        ["zh-cn"] = "命中音效冷却（毫秒）",
    },
    ui_desc_hit_sound_cooldown = {
        en = "Minimum interval between Mod hit sounds (20–100 ms, default 35 ms). Lower values let high-ROF weapons like Recon Lasguns trigger on every shot; raise it if long-tail hit sounds feel busy.",
        ["zh-cn"] = "两次命中音效之间的最小触发间隔（20–100 毫秒，默认 35 毫秒）。调低可让侦察激光枪等高射速武器每发均响；若使用长尾命中音觉得偏吵可适当调高。",
    },
    kill_elite_sound_variant = {
        en = "Elite Kill Sound Variant",
        ["zh-cn"] = "精英击杀音效变体",
    },
    kill_special_sound_variant = {
        en = "Special Kill Sound Variant",
        ["zh-cn"] = "专家击杀音效变体",
    },
    kill_tier_variant_auto = {
        en = "Auto (Normal / Headshot)",
        ["zh-cn"] = "自动区分（普通/爆头）",
    },
    kill_tier_variant_normal = {
        en = "Normal Kill Only",
        ["zh-cn"] = "仅普通击杀音",
    },
    kill_tier_variant_headshot = {
        en = "Headshot Kill Only",
        ["zh-cn"] = "仅爆头击杀音",
    },
    ui_desc_kill_elite_sound_variant = {
        en = "Variant policy when a dedicated Elite Kill Sound Source is active: Auto follows normal/headshot hits, or lock it to Normal Kill Only / Headshot Kill Only (headshot mode uses Headshot Kill Volume and BFV headshot tail).",
        ["zh-cn"] = "启用精英敌人专属击杀音源时的变体策略：自动按普通/爆头区分，或固定为仅普通击杀音 / 仅爆头击杀音（仅爆头模式同步使用爆头击杀音量与 BFV 爆头尾音）。",
    },
    ui_desc_kill_special_sound_variant = {
        en = "Variant policy when a dedicated Specialist Kill Sound Source is active: Auto follows normal/headshot hits, or lock it to Normal Kill Only / Headshot Kill Only (headshot mode uses Headshot Kill Volume and BFV headshot tail).",
        ["zh-cn"] = "启用专家敌人专属击杀音源时的变体策略：自动按普通/爆头区分，或固定为仅普通击杀音 / 仅爆头击杀音（仅爆头模式同步使用爆头击杀音量与 BFV 爆头尾音）。",
    },
    bf5_icon_flow_direction = {
        en = "Icon Queue Direction",
        ["zh-cn"] = "击杀图标排列方向",
    },
    bf5_icon_flow_rtl = {
        en = "Right to Left (Default)",
        ["zh-cn"] = "从右往左（默认）",
    },
    bf5_icon_flow_ltr = {
        en = "Left to Right (BFV)",
        ["zh-cn"] = "从左往右（战地5原版）",
    },
    ui_desc_bf5_icon_flow_direction = {
        en = "Horizontal queue direction for BFV kill icons. Right to Left keeps the mod's classic layout; Left to Right restores Battlefield V's original left-to-right flow.",
        ["zh-cn"] = "战地 5 击杀图标队列的水平流动方向。默认「从右往左」保留本 Mod 经典布局；「从左往右」还原战地 5 原版从左向右推入动画。",
    },
}
