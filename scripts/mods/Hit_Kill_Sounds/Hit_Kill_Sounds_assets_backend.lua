-- luacheck: globals get_mod Mods Managers
local HKS = get_mod("Hit_Kill_Sounds")

local AssetsBackend = {}

local simple_assets = nil
local held_slot_urls = {}
local held_texture_tables = {}
local logged_simple_bf1 = false
local logged_legacy_bf1 = false
local logged_simple_bf5 = false
local logged_legacy_bf5 = false
local logged_simple_cf = false
local logged_legacy_cf = false
local logged_simple_valorant = false
local logged_legacy_valorant = false
local logged_simple_hitmarker = false
local logged_failed_hitmarker = false

local function show_backend_message(message)
    if HKS.echo then
        HKS:echo("%s", message)
    else
        HKS:info("%s", message)
    end
end

local function localize_icon_backend_message(key, style_name, fallback)
    if HKS and HKS.localize then
        local ok, text = pcall(HKS.localize, HKS, key, style_name)
        if ok and type(text) == "string" and text ~= "" then
            return text
        end
    end

    return fallback
end

-- 使用当前发布包中实际存在的图标路径。
local BF1_TEXTURE_KEYS = {
    default = "kill_default.png",
    headshot = "kill_headshot.png",
    boss = "kill_boss.png",
    default_sheen = "kill_default_sheen_atlas.png",
    headshot_sheen = "kill_headshot_sheen_atlas.png",
    boss_sheen = "kill_boss_sheen_atlas.png",
    card_sheen = "bf1_card_sheen.png",
}

local BF5_PRIMARY_PATHS = {
    normal = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_normal.png",
    headshot = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_headshot.png",
    boss = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_boss.png",
    circle_bold = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_circle_bold.png",
    circle_thin = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_circle_thin.png",
}

local BF5_EXISTING_PATHS = {
    normal = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_normal.png",
    headshot = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_headshot.png",
    boss = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_boss.png",
    circle = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BFV/kill_circle.png",
}

local function get_simple_assets()
    if simple_assets == nil and get_mod then
        simple_assets = get_mod("SimpleAssets")
    end

    return simple_assets
end

local function log_bf1_simple()
    if logged_simple_bf1 then return end
    logged_simple_bf1 = true
    show_backend_message(localize_icon_backend_message(
        "backend_icon_simple_assets", "BF1", "[Hit_Kill_Sounds] BF1 icon backend: SimpleAssets"
    ))
end

local function log_bf1_legacy()
    if logged_legacy_bf1 then return end
    logged_legacy_bf1 = true

    if HKS.HitKillSoundsPlayer and HKS.HitKillSoundsPlayer.host then
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_http", "BF1", "[Hit_Kill_Sounds] BF1 icon backend: legacy HTTP image loader"
        ))
    else
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_unavailable", "BF1", "[Hit_Kill_Sounds] BF1 icon backend: legacy HTTP unavailable"
        ))
    end
end

local function log_bf5_simple()
    if logged_simple_bf5 then return end
    logged_simple_bf5 = true
    show_backend_message(localize_icon_backend_message(
        "backend_icon_simple_assets", "BF5", "[Hit_Kill_Sounds] BF5 icon backend: SimpleAssets"
    ))
end

local function log_bf5_legacy()
    if logged_legacy_bf5 then return end
    logged_legacy_bf5 = true

    if HKS.HitKillSoundsPlayer and HKS.HitKillSoundsPlayer.host then
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_http", "BF5", "[Hit_Kill_Sounds] BF5 icon backend: legacy HTTP image loader"
        ))
    else
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_unavailable", "BF5", "[Hit_Kill_Sounds] BF5 icon backend: legacy HTTP unavailable"
        ))
    end
end

local function log_cf_simple()
    if logged_simple_cf then return end
    logged_simple_cf = true
    show_backend_message(localize_icon_backend_message(
        "backend_icon_simple_assets", "CF", "[Hit_Kill_Sounds] CF icon backend: SimpleAssets"
    ))
end

local function log_cf_legacy()
    if logged_legacy_cf then return end
    logged_legacy_cf = true

    if HKS.HitKillSoundsPlayer and HKS.HitKillSoundsPlayer.host then
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_http", "CF", "[Hit_Kill_Sounds] CF icon backend: legacy HTTP image loader"
        ))
    else
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_unavailable", "CF", "[Hit_Kill_Sounds] CF icon backend: legacy HTTP unavailable"
        ))
    end
end

local VALORANT_TEXTURE_KEYS = {
    vignette = "vignette.png",
    base_ring = "base_ring.png",
    base_pip = "base_pip.png",
    base_pip_hover = "base_pip_hover.png",
    base_frame = "base_frame.png",
    emblem_skull = "emblem_skull.png",
    emblem_x = "emblem_x.png",
    headshot = "headshot.png",
    fx_base_t1 = "fx_base_t1_atlas.png",
    fx_base_t2 = "fx_base_t2_atlas.png",
    fx_base_t3 = "fx_base_t3_atlas.png",
    fx_hero_flame = "fx_hero_flame_atlas.png",
    fx_large_sparks = "fx_large_sparks_atlas.png",
    fx_x_sparks = "fx_x_sparks_atlas.png",
}

local function log_valorant_simple()
    if logged_simple_valorant then return end
    logged_simple_valorant = true
    show_backend_message(localize_icon_backend_message(
        "backend_icon_simple_assets", "Valorant", "[Hit_Kill_Sounds] Valorant icon backend: SimpleAssets"
    ))
end

local function log_valorant_legacy()
    if logged_legacy_valorant then return end
    logged_legacy_valorant = true

    if HKS.HitKillSoundsPlayer and HKS.HitKillSoundsPlayer.host then
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_http", "Valorant", "[Hit_Kill_Sounds] Valorant icon backend: legacy HTTP image loader"
        ))
    else
        show_backend_message(localize_icon_backend_message(
            "backend_icon_legacy_unavailable",
            "Valorant",
            "[Hit_Kill_Sounds] Valorant icon backend: legacy HTTP unavailable"
        ))
    end
end

local function promise_catch(promise, callback)
    if promise and promise.catch then
        promise:catch(callback)
    end
end

local function load_textures(paths, on_done, on_failed)
    local SimpleAssets = get_simple_assets()

    if not SimpleAssets or not SimpleAssets.load_textures then
        if on_failed then on_failed() end
        return
    end

    local ok, promise = pcall(function()
        return SimpleAssets.load_textures(paths)
    end)
    if not ok or not promise or not promise.next then
        if on_failed then on_failed() end
        return
    end

    promise:next(function(results)
        local ok_done = pcall(on_done, results)
        if not ok_done and on_failed then
            on_failed()
        end
    end)
    promise_catch(promise, function()
        if on_failed then on_failed() end
    end)
end

local function bf5_path_list(path_map)
    local paths = {}
    if path_map.normal then paths[#paths + 1] = path_map.normal end
    if path_map.headshot then paths[#paths + 1] = path_map.headshot end
    if path_map.boss then paths[#paths + 1] = path_map.boss end
    if path_map.circle_bold then paths[#paths + 1] = path_map.circle_bold end
    if path_map.circle_thin then paths[#paths + 1] = path_map.circle_thin end
    if path_map.circle then paths[#paths + 1] = path_map.circle end
    return paths
end

local function safe_unload_url(url)
    if type(url) ~= "string" or url == "" then
        return
    end
    if Managers and Managers.url_loader and Managers.url_loader.unload_texture then
        pcall(Managers.url_loader.unload_texture, Managers.url_loader, url)
    end
end

local function release_batch_url_textures(results)
    if type(results) ~= "table" then
        return
    end
    for _, data in pairs(results) do
        if type(data) == "table" and type(data.url) == "string" and data.url ~= "" then
            safe_unload_url(data.url)
        end
    end
end

-- 每个逻辑槽位最多持有 1 份 UrlLoaderManager 引用：
-- 若本批加载了已持有的同一 URL，则立即归还本次多余引用；若替换旧 URL，则释放旧引用。
local function adopt_slot_url(slot_id, url, adopted_urls)
    if type(url) ~= "string" or url == "" then
        return
    end
    local prev = held_slot_urls[slot_id]
    if prev == url then
        return
    end
    if prev then
        safe_unload_url(prev)
    end
    held_slot_urls[slot_id] = url
    adopted_urls[url] = (adopted_urls[url] or 0) + 1
end

-- 归还批次中所有未被槽位接管的 URL（包括失败项、已持有重复项或目录多余文件），
-- 防止 UrlLoaderManager 引用计数泄漏以及失败缓存永久滞留。
local function release_unadopted_batch_urls(results, adopted_urls)
    if type(results) ~= "table" then
        return
    end
    for _, data in pairs(results) do
        if type(data) == "table" and type(data.url) == "string" and data.url ~= "" then
            local keep = adopted_urls and adopted_urls[data.url] or 0
            if keep > 0 then
                adopted_urls[data.url] = keep - 1
            else
                safe_unload_url(data.url)
            end
        end
    end
end

local function register_texture_table(textures)
    if type(textures) == "table" then
        held_texture_tables[textures] = true
    end
end

local function apply_bf5_results(path_map, results, textures)
    results = results or {}
    register_texture_table(textures)
    local adopted_urls = {}

    local keys = {"normal", "headshot", "boss", "circle_bold", "circle_thin", "circle"}
    for i = 1, #keys do
        local key = keys[i]
        local path = path_map[key]
        local data = path and results[path]
        if data and data.is_ok == true and data.texture then
            textures[key] = data.texture
            adopt_slot_url("bf5:" .. key, data.url, adopted_urls)
        end
    end

    release_unadopted_batch_urls(results, adopted_urls)

    textures.circle_bold = textures.circle_bold or textures.circle_thin or textures.circle
    textures.circle_thin = textures.circle_thin or textures.circle or textures.circle_bold
    textures.circle = textures.circle_thin or textures.circle_bold

    return textures.normal ~= nil and textures.headshot ~= nil and textures.circle ~= nil
end

local function load_bf5_with_paths(path_map, textures, try_existing_paths, on_settled)
    load_textures(bf5_path_list(path_map), function(results)
        if apply_bf5_results(path_map, results, textures) then
            log_bf5_simple()
            if on_settled then on_settled(true) end
            return
        end

        if try_existing_paths then
            load_bf5_with_paths(BF5_EXISTING_PATHS, textures, false, on_settled)
        else
            if on_settled then on_settled(false) end
        end
    end, function()
        if try_existing_paths then
            load_bf5_with_paths(BF5_EXISTING_PATHS, textures, false, on_settled)
        else
            if on_settled then on_settled(false) end
        end
    end)
end

AssetsBackend.BF1_TEXTURE_KEYS = BF1_TEXTURE_KEYS
AssetsBackend.load_bf1_icons = function(textures, fallback, on_settled)
    local base_path = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/BF1/"
    local paths = {}
    local path_by_key = {}

    for key, filename in pairs(BF1_TEXTURE_KEYS) do
        local path = base_path .. filename
        path_by_key[key] = path
        paths[#paths + 1] = path
    end

    local function apply(results)
        register_texture_table(textures)
        local adopted_urls = {}
        local loaded = 0
        for key, path in pairs(path_by_key) do
            local data = results and (results[path] or results[BF1_TEXTURE_KEYS[key]])
            if data and data.is_ok == true and data.texture then
                textures[key] = data.texture
                adopt_slot_url("bf1:" .. key, data.url, adopted_urls)
                loaded = loaded + 1
            end
        end
        release_unadopted_batch_urls(results, adopted_urls)
        return textures.default ~= nil and textures.headshot ~= nil and textures.boss ~= nil and loaded > 0
    end

    if not get_simple_assets() then
        log_bf1_legacy()
        if fallback then
            fallback()
        elseif on_settled then
            on_settled(false)
        end
        return
    end

    -- SimpleAssets 已安装时，瞬时失败仅通过 on_settled(false) 通知调用方冷却重试，不再拉起外部 .bat。
    load_textures(paths, function(results)
        if apply(results) then
            log_bf1_simple()
            if on_settled then on_settled(true) end
        else
            if on_settled then on_settled(false) end
        end
    end, function()
        if on_settled then on_settled(false) end
    end)
end

AssetsBackend.load_bf5_icons = function(textures, fallback, on_settled)
    if not get_simple_assets() then
        log_bf5_legacy()
        if fallback then
            fallback()
        elseif on_settled then
            on_settled(false)
        end
        return
    end

    load_bf5_with_paths(BF5_PRIMARY_PATHS, textures, true, on_settled)
end

local CF_ICON_SCAN_MAX = 30
local CF_ICON_FALLBACK_MAX = 6

local function file_exists(path)
    local lua_mods = Mods and Mods.lua
    local lua_io = lua_mods and lua_mods.io

    if not lua_io or not lua_io.open then
        return false
    end

    local handle = lua_io.open(path, "rb")
    if not handle then
        return false
    end

    handle:close()
    return true
end

local function build_cf_paths(base_path)
    local paths = {}
    local found_count = 0

    -- 只请求实际存在的文件；扫描失败时回退到当前发布包的 1-6。
    for i = 1, CF_ICON_SCAN_MAX do
        local relative_path = "../mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/cf/kill" .. i .. ".png"
        if file_exists(relative_path) then
            paths[#paths + 1] = base_path .. "kill" .. i .. ".png"
            found_count = found_count + 1
        end
    end

    if found_count == 0 then
        for i = 1, CF_ICON_FALLBACK_MAX do
            paths[#paths + 1] = base_path .. "kill" .. i .. ".png"
        end
    end

    paths[#paths + 1] = base_path .. "headshot_gold.png"

    return paths
end

local function apply_cf_results(base_path, results, textures, on_loaded)
    results = results or {}
    register_texture_table(textures)
    local adopted_urls = {}

    local max_loaded = 0
    local had_failure = false

    for i = 1, 30 do
        local filename = "kill" .. i .. ".png"
        local path = base_path .. filename
        local data = results[path] or results[filename]

        if data and data.is_ok == true and data.texture then
            textures[i] = data.texture
            adopt_slot_url("cf:" .. i, data.url, adopted_urls)
            max_loaded = i
        elseif data and data.is_ok == false then
            had_failure = true
        end
    end

    local headshot_filename = "headshot_gold.png"
    local headshot_path = base_path .. headshot_filename
    local headshot = results[headshot_path] or results[headshot_filename]

    if headshot and headshot.is_ok == true and headshot.texture then
        textures["headshot_gold"] = headshot.texture
        adopt_slot_url("cf:headshot_gold", headshot.url, adopted_urls)
    elseif headshot and headshot.is_ok == false then
        had_failure = true
    end

    release_unadopted_batch_urls(results, adopted_urls)

    if on_loaded and max_loaded > 0 then
        on_loaded(max_loaded)
    end

    return (max_loaded > 0 or textures["headshot_gold"] ~= nil), not had_failure
end

local function load_cf_with_base(base_path, textures, on_loaded, fallback, try_existing_paths, on_settled)
    local existing_base_path = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/cf/"

    load_textures(build_cf_paths(base_path), function(results)
        local has_any, all_ok = apply_cf_results(base_path, results, textures, on_loaded)
        if has_any then
            log_cf_simple()
            if on_settled then on_settled(all_ok) end
            return
        end

        if try_existing_paths then
            load_cf_with_base(existing_base_path, textures, on_loaded, fallback, false, on_settled)
        elseif fallback then
            fallback()
        elseif on_settled then
            on_settled(false)
        end
    end, function()
        if try_existing_paths then
            load_cf_with_base(existing_base_path, textures, on_loaded, fallback, false, on_settled)
        elseif fallback then
            fallback()
        elseif on_settled then
            on_settled(false)
        end
    end)
end

AssetsBackend.load_cf_icons = function(textures, on_loaded, fallback, on_settled)
    local function fallback_with_log()
        log_cf_legacy()
        if fallback then fallback() end
    end

    local SimpleAssets = get_simple_assets()
    if not SimpleAssets then
        fallback_with_log()
        return
    end

    local base_path = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/cf/"

    if type(SimpleAssets.load_textures_from_dir) == "function" then
        local ok, promise = pcall(function()
            return SimpleAssets.load_textures_from_dir("mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/cf", false)
        end)
        if ok and promise and promise.next then
            promise:next(function(results)
                local has_any, all_ok = apply_cf_results(base_path, results, textures, on_loaded)
                if has_any then
                    log_cf_simple()
                    if on_settled then on_settled(all_ok) end
                    return
                end
                load_cf_with_base(base_path, textures, on_loaded, nil, false, on_settled)
            end)
            promise_catch(promise, function()
                load_cf_with_base(base_path, textures, on_loaded, nil, false, on_settled)
            end)
            return
        end
    end

    load_cf_with_base(
        base_path,
        textures,
        on_loaded,
        nil,
        false,
        on_settled
    )
end

AssetsBackend.VALORANT_TEXTURE_KEYS = VALORANT_TEXTURE_KEYS
AssetsBackend.load_valorant_icons = function(textures, fallback, on_settled)
    local base_path = "mods/Hit_Kill_Sounds/cartoon_preview/kill_icon/valorant/"
    local paths = {}
    local path_by_key = {}

    for key, filename in pairs(VALORANT_TEXTURE_KEYS) do
        local path = base_path .. filename
        path_by_key[key] = path
        paths[#paths + 1] = path
    end

    local function apply(results)
        register_texture_table(textures)
        local adopted_urls = {}
        local loaded = 0
        for key, path in pairs(path_by_key) do
            local data = results and (results[path] or results[VALORANT_TEXTURE_KEYS[key]])
            if data and data.is_ok == true and data.texture then
                textures[key] = data.texture
                adopt_slot_url("valorant:" .. key, data.url, adopted_urls)
                loaded = loaded + 1
            end
        end
        release_unadopted_batch_urls(results, adopted_urls)
        return loaded == #paths
    end

    if not get_simple_assets() then
        log_valorant_legacy()
        if fallback then
            fallback()
        elseif on_settled then
            on_settled(false)
        end
        return
    end

    load_textures(paths, function(results)
        if apply(results) then
            log_valorant_simple()
            if on_settled then on_settled(true) end
        else
            if on_settled then on_settled(false) end
        end
    end, function()
        if on_settled then on_settled(false) end
    end)
end

local HITMARKER_STYLES = {
    tactical = true,
    bf2042 = true,
    darktide_enhanced = true,
}

local HITMARKER_TEXTURE_KEYS = {
    normal_fill = "normal_fill.png",
    normal_outline = "normal_outline.png",
    weakspot_fill = "weakspot_fill.png",
    weakspot_outline = "weakspot_outline.png",
    kill_normal_fill = "kill_normal_fill.png",
    kill_normal_outline = "kill_normal_outline.png",
    kill_headshot_fill = "kill_headshot_fill.png",
    kill_headshot_outline = "kill_headshot_outline.png",
}

local function log_hitmarker_simple()
    if logged_simple_hitmarker then return end
    logged_simple_hitmarker = true
    show_backend_message(localize_icon_backend_message(
        "backend_icon_simple_assets", "Hitmarker", "[Hit_Kill_Sounds] Hitmarker icon backend: SimpleAssets"
    ))
end

local function log_hitmarker_failed(reason)
    if logged_failed_hitmarker then return end
    logged_failed_hitmarker = true
    if HKS and HKS.info then
        HKS:info("%s", "[Hit_Kill_Sounds] Hitmarker texture load failed (" .. tostring(reason) .. "), will retry.")
    end
end

AssetsBackend.HITMARKER_STYLES = HITMARKER_STYLES
AssetsBackend.HITMARKER_TEXTURE_KEYS = HITMARKER_TEXTURE_KEYS
AssetsBackend.load_hitmarker_icons = function(style_id, textures, on_settled, is_stale_fn)
    local resolved_style = HITMARKER_STYLES[style_id] and style_id or "tactical"
    local base_path = "mods/Hit_Kill_Sounds/cartoon_preview/hitmarker/" .. resolved_style .. "/"
    local paths = {}
    local path_by_key = {}

    for key, filename in pairs(HITMARKER_TEXTURE_KEYS) do
        local path = base_path .. filename
        path_by_key[key] = path
        paths[#paths + 1] = path
    end

    local function fail(reason)
        if reason then
            log_hitmarker_failed(reason)
        end
        if on_settled then on_settled(false) end
    end

    if not get_simple_assets() then
        fail("SimpleAssets unavailable")
        return
    end

    load_textures(paths, function(results)
        if type(is_stale_fn) == "function" and is_stale_fn() then
            release_batch_url_textures(results)
            return
        end
        local loaded = 0
        local staged = {}
        local staged_urls = {}
        for key, path in pairs(path_by_key) do
            local data = results and (results[path] or results[HITMARKER_TEXTURE_KEYS[key]])
            if data and data.is_ok == true and data.texture then
                staged[key] = data.texture
                staged_urls[key] = data.url
                loaded = loaded + 1
            end
        end

        if loaded == #paths then
            register_texture_table(textures)
            local adopted_urls = {}
            for key, tex in pairs(staged) do
                textures[key] = tex
                adopt_slot_url("hitmarker:" .. resolved_style .. ":" .. key, staged_urls[key], adopted_urls)
            end
            release_unadopted_batch_urls(results, adopted_urls)
            logged_failed_hitmarker = false
            log_hitmarker_simple()
            if on_settled then on_settled(true) end
        else
            release_batch_url_textures(results)
            fail(string.format("%s: %d/%d", resolved_style, loaded, #paths))
        end
    end, function()
        if type(is_stale_fn) == "function" and is_stale_fn() then
            return
        end
        fail(resolved_style .. ": promise rejected")
    end)
end

AssetsBackend.track_legacy_url = function(slot_id, url, textures)
    if type(slot_id) ~= "string" or type(url) ~= "string" or url == "" then
        return
    end
    register_texture_table(textures)
    local adopted_urls = {}
    adopt_slot_url(slot_id, url, adopted_urls)
end

AssetsBackend.unload_all = function()
    for slot_id, url in pairs(held_slot_urls) do
        safe_unload_url(url)
        held_slot_urls[slot_id] = nil
    end
    for tbl in pairs(held_texture_tables) do
        for k in pairs(tbl) do
            tbl[k] = nil
        end
        held_texture_tables[tbl] = nil
    end
end

AssetsBackend.init = function()
    simple_assets = get_mod and get_mod("SimpleAssets") or nil

    if simple_assets and simple_assets.load_textures then
        HKS:info("Hit_Kill_Sounds assets backend: SimpleAssets")
    else
        HKS:info("Hit_Kill_Sounds assets backend: legacy HTTP image loader")
    end
end

HKS.HitKillSoundsAssetsBackend = AssetsBackend

return AssetsBackend
