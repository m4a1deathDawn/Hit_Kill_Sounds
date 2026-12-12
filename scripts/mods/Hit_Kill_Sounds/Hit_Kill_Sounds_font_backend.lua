-- luacheck: globals get_mod Managers Mods bit pcall pairs ipairs tostring tonumber math type string table os Gui
-- Custom Slug font loader, 4-layer CJK fallback chain, retry scheduler, and UserFonts scanner.
local HKS = get_mod("Hit_Kill_Sounds")

local FontBackend = {}

local CFG = {
    DEFAULT_FONT = "proxima_nova_bold",
    BUILTIN_ROOT = "mods/Hit_Kill_Sounds/assets/fonts/",
    USER_REL_SUBDIR = "mods/Hit_Kill_Sounds/UserFonts",
    GAME_USER_FS_DIR = "../mods/Hit_Kill_Sounds/UserFonts",
    USER_ASSET_ROOT = "mods/Hit_Kill_Sounds/UserFonts/",
    MAX_MANIFEST_BYTES = 65536,
    MAX_USER_FONT_SLOTS = 16,
    LOAD_TIMEOUT = 35.0,
    RETRY_COOLDOWN = 6.0,
    MAX_AUTO_RETRIES = 3,
    UPDATE_INTERVAL = 0.5,
    FILE_ATTRIBUTE_REPARSE_POINT = 0x0400,
    INVALID_FILE_ATTRIBUTES = 0xFFFFFFFF,
    CP_UTF8 = 65001,
    VARIANT_SUFFIXES = {"", "_no_render_flags", "_masked", "_write_mask"},
    BUILTIN_ASSETS = {
        bf4_semibold = {alias = "hks_font_bf4_semibold", file = "hks_bf4_semibold.slug"},
        bf4_bold = {alias = "hks_font_bf4_bold", file = "hks_bf4_bold.slug"},
        bf5_semibold = {alias = "hks_font_bf5_semibold", file = "hks_bf5_semibold.slug"},
        bf5_medium = {alias = "hks_font_bf5_medium", file = "hks_bf5_medium.slug"},
        cjk_bf4 = {alias = "hks_font_cjk_bf4", file = "hks_cjk_bf4.slug"},
        cjk_bf5 = {alias = "hks_font_cjk_bf5", file = "hks_cjk_bf5.slug"},
    },
    -- Note: Darktide's character_spacing is in em units (relative to font_size; vanilla uses nil/0 or 0.1).
    PROFILES = {
        default = {size_scale = 1.00, character_spacing = 0.00, y_offset_ratio = 0.0},
        bf4_main = {size_scale = 1.06, character_spacing = 0.02, y_offset_ratio = 0.0},
        bf4_tally = {size_scale = 1.08, character_spacing = 0.03, y_offset_ratio = 0.0},
        bf5_main = {size_scale = 1.00, character_spacing = 0.06, y_offset_ratio = 0.0},
        bf5_total = {size_scale = 1.02, character_spacing = 0.04, y_offset_ratio = 0.0},
        bf1_main = {size_scale = 1.00, character_spacing = 0.04, y_offset_ratio = 0.0},
        custom = {size_scale = 1.00, character_spacing = 0.00, y_offset_ratio = 0.0},
    },
    MODULE_DEFAULTS = {
        bf4 = {setting = "font_bf4_style", auto_style = "bf4", num_role = "tally"},
        bf5 = {setting = "font_bf5_style", auto_style = "bf5", num_role = "total"},
        bf1 = {setting = "font_bf1_style", auto_style = "bf5", num_role = "main"},
    },
}

local state = {
    initialized = false,
    locale_hooked = false,
    revision = 1,
    update_acc = 0,
    simple_assets = nil,
    assets = {},            -- asset_key -> entry
    user_path_to_key = {},  -- canonical lower asset_path -> asset_key
    user_alias_used = {},   -- alias -> canonical lower asset_path (collision guard)
    registered_user_aliases = {}, -- canonical lower asset_path -> alias actually submitted to SimpleAssets
    user_slot_count = 0,    -- count of distinct user paths actually submitted to SimpleAssets.load_font
    combos = {},            -- combo_name -> {latin_key, cjk_key}
    user_fonts = {
        latin_rel = nil,
        latin_asset_key = nil,
        cjk_rel = nil,
        cjk_asset_key = nil,
        source = "none",
        warnings_count = 0,
        security_blocked = false,
    },
    logged_failures = {},
    win32_checked = false,
    win32_ffi = nil,
}

local function now_time()
    if Managers and Managers.time and Managers.time.time then
        local ok, t = pcall(Managers.time.time, Managers.time, "main")
        if ok and tonumber(t) then
            return tonumber(t)
        end
    end
    return os.clock()
end

local function bump_revision()
    state.revision = state.revision + 1
end

local function trim(value)
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function get_simple_assets()
    if not state.simple_assets and get_mod then
        state.simple_assets = get_mod("SimpleAssets")
    end
    return state.simple_assets
end

local function can_load_slug_fonts()
    local sa = get_simple_assets()
    return sa ~= nil and type(sa.load_font) == "function"
end

-- Dual 32-bit hash (64-bit hex) paired with exact-path collision guard.
local function hash64_hex(text)
    local h1 = 5381
    local h2 = 2166136261
    for i = 1, #text do
        local b = text:byte(i)
        h1 = (h1 * 33 + b) % 4294967296
        h2 = ((h2 + b) * 16777619) % 4294967296
    end
    return string.format("%08x%08x", h1, h2)
end

local function get_win32_ffi()
    if state.win32_checked then
        return state.win32_ffi
    end
    state.win32_checked = true
    local f = Mods and Mods.lua and Mods.lua.ffi
    if not f or type(f.cdef) ~= "function" or type(f.new) ~= "function" then
        return nil
    end
    pcall(f.cdef, [[
        unsigned long __stdcall GetFileAttributesW(const wchar_t* lpFileName);
        int __stdcall MultiByteToWideChar(unsigned int CodePage, unsigned long dwFlags,
            const char* lpMultiByteStr, int cbMultiByte, wchar_t* lpWideCharStr, int cchWideChar);
    ]])
    local ok = pcall(function()
        return f.C.GetFileAttributesW and f.C.MultiByteToWideChar
    end)
    if ok then
        state.win32_ffi = f
    end
    return state.win32_ffi
end

local function can_verify_reparse_points()
    return get_win32_ffi() ~= nil and bit ~= nil and type(bit.band) == "function"
end

-- Returns (exists: boolean, is_reparse_or_error: boolean).
-- Fail-closed if Win32 FFI or bit.band is unavailable.
local function query_path_attributes(fs_path)
    if not can_verify_reparse_points() then
        return false, true
    end
    local f = get_win32_ffi()
    local ok, exists, flagged = pcall(function()
        local wpath = fs_path:gsub("/", "\\")
        local needed = f.C.MultiByteToWideChar(CFG.CP_UTF8, 0, wpath, -1, nil, 0)
        if needed <= 0 then
            return false, true
        end
        local buf = f.new("wchar_t[?]", needed)
        if f.C.MultiByteToWideChar(CFG.CP_UTF8, 0, wpath, -1, buf, needed) <= 0 then
            return false, true
        end
        local attrs = tonumber(f.C.GetFileAttributesW(buf))
        if not attrs or attrs == CFG.INVALID_FILE_ATTRIBUTES then
            return false, false
        end
        return true, bit.band(attrs, CFG.FILE_ATTRIBUTE_REPARSE_POINT) ~= 0
    end)
    if not ok then
        return false, true
    end
    return exists == true, flagged == true
end

local function check_dir_chain_safe(base_dir, prefix_rel, relative)
    local acc = base_dir
    local full_rel = prefix_rel
    if relative and relative ~= "" then
        full_rel = (full_rel and full_rel ~= "") and (full_rel .. "/" .. relative) or relative
    end
    if not full_rel or full_rel == "" then
        local root_exists, root_bad = query_path_attributes(acc)
        if root_bad then
            return false, false
        end
        return root_exists, true
    end
    for part in full_rel:gmatch("[^/]+") do
        acc = acc .. "/" .. part
        local ex, bad = query_path_attributes(acc)
        if bad then
            return false, false
        end
        if not ex then
            return false, true
        end
    end
    return true, true
end

-- Matches SimpleAssets resolution order: <user_dir>/mods/... first, then <game_dir>/mods/...
-- Returns (appdata_base, user_prefix, game_base, game_prefix) so every intermediate component
-- from the constrained root down to UserFonts/<file> is checked for reparse points.
local function get_user_font_roots()
    local os_lib = Mods and Mods.lua and Mods.lua.os
    local appdata = os_lib and type(os_lib.getenv) == "function" and os_lib.getenv("APPDATA") or nil
    if type(appdata) ~= "string" or appdata == "" then
        return nil, nil, nil, nil
    end
    local norm_app = appdata:gsub("\\", "/"):gsub("/+$", "")
    return norm_app, "Fatshark/Darktide/" .. CFG.USER_REL_SUBDIR, "..", CFG.USER_REL_SUBDIR
end

local function resolve_physical_user_file(relative)
    if not can_verify_reparse_points() then
        return nil, "ffi_unavailable"
    end
    local user_base, user_prefix, game_base, game_prefix = get_user_font_roots()
    if not user_base or not game_base then
        return nil, "appdata_unavailable"
    end

    -- Check user_dir first (SimpleAssets priority #1). If any symlink/junction is present, fail closed.
    local user_exists, user_safe = check_dir_chain_safe(user_base, user_prefix, relative)
    if not user_safe then
        return nil, "reparse_point"
    end
    if user_exists then
        return user_base .. "/" .. user_prefix .. "/" .. relative, nil
    end

    -- Fall back to game_dir (SimpleAssets priority #2).
    local game_exists, game_safe = check_dir_chain_safe(game_base, game_prefix, relative)
    if not game_safe then
        return nil, "reparse_point"
    end
    if game_exists then
        return game_base .. "/" .. game_prefix .. "/" .. relative, nil
    end

    return nil, "missing"
end

local function validate_slug_rel_path(path)
    if type(path) ~= "string" then
        return nil
    end
    path = trim(path):gsub("\\", "/")
    if path == "" or path:sub(1, 1) == "/" or path:find("..", 1, true)
        or path:find('[%c:*?"\'<>|;`$%%(){}=%[%]]') or path:find("//", 1, true)
        or path:sub(-1) == "/" then
        return nil
    end
    for part in path:gmatch("[^/]+") do
        local stem = (part:match("^([^.]+)") or part):upper()
        if part == "." or part:match("[%.%s]$") or part:match("^%s")
            or stem == "CON" or stem == "PRN" or stem == "AUX" or stem == "NUL"
            or stem:match("^COM%d$") or stem:match("^LPT%d$") then
            return nil
        end
    end
    if path:lower():sub(-5) ~= ".slug" then
        return nil
    end
    return path
end

-- Returns (ok: boolean, fingerprint: string|nil, reason: string|nil).
local function probe_user_slug(relative)
    local io_lib = Mods and Mods.lua and Mods.lua.io
    if not io_lib or type(io_lib.open) ~= "function" then
        return false, nil, "io_unavailable"
    end
    local phys_path, err_reason = resolve_physical_user_file(relative)
    if not phys_path then
        return false, nil, err_reason
    end
    local f = io_lib.open(phys_path, "rb")
    if not f then
        return false, nil, "open_failed"
    end
    local head = f:read(64)
    local size = f:seek("end") or 0
    local tail = ""
    if size > 64 then
        f:seek("set", math.max(0, size - 64))
        tail = f:read(64) or ""
    end
    f:close()
    if type(head) ~= "string" or #head < 12 then
        return false, nil, "invalid_header"
    end
    if head:sub(1, 4) ~= "guls" or head:sub(9, 12) ~= "fnt\0" then
        return false, nil, "invalid_magic"
    end
    local fp = tostring(size) .. ":" .. hash64_hex(head .. "|" .. tail)
    return true, fp, nil
end

local function register_asset_entry(asset_key, alias, asset_path, is_user, fingerprint)
    local existing = state.assets[asset_key]
    if existing and existing.path == asset_path then
        if is_user and fingerprint then
            existing.fingerprint = fingerprint
            if existing.applied_fingerprint and existing.applied_fingerprint ~= fingerprint
                and existing.resource_name ~= nil then
                existing.needs_replace = true
            elseif existing.applied_fingerprint and existing.applied_fingerprint == fingerprint then
                existing.needs_replace = false
            end
            if existing.status == "failed" then
                if not existing.needs_replace then
                    existing.status = "idle"
                end
                existing.next_retry_at = 0
                existing.retry_count = 0
            end
        end
        return existing
    end
    local entry = {
        key = asset_key,
        alias = alias,
        path = asset_path,
        is_user = is_user == true,
        fingerprint = fingerprint,
        applied_fingerprint = nil,
        needs_replace = false,
        status = "idle",
        resource_name = nil,
        loading_since = 0,
        next_retry_at = 0,
        retry_count = 0,
        err = nil,
        gen = 0,
    }
    state.assets[asset_key] = entry
    return entry
end

local function allocate_user_asset(rel_path, fingerprint)
    local asset_path = CFG.USER_ASSET_ROOT .. rel_path
    local canon = asset_path:lower()
    local existing_key = state.user_path_to_key[canon]
    if existing_key then
        local existing = state.assets[existing_key]
        if existing then
            register_asset_entry(existing_key, existing.alias, asset_path, true, fingerprint)
            return existing_key
        end
    end

    local alias = state.registered_user_aliases[canon]
    if not alias then
        local base_hex = hash64_hex(canon)
        alias = "hks_uf_" .. base_hex
        local suffix = 1
        while state.user_alias_used[alias] and state.user_alias_used[alias] ~= canon do
            suffix = suffix + 1
            alias = "hks_uf_" .. base_hex .. "_" .. tostring(suffix)
        end
        state.user_alias_used[alias] = canon
    end

    local key = alias
    state.user_path_to_key[canon] = key
    register_asset_entry(key, alias, asset_path, true, fingerprint)
    return key
end

local function prune_unregistered_user_assets(keep_latin_key, keep_cjk_key)
    for canon, key in pairs(state.user_path_to_key) do
        if key ~= keep_latin_key and key ~= keep_cjk_key and not state.registered_user_aliases[canon] then
            local entry = state.assets[key]
            if not entry or entry.status ~= "loading" then
                if entry and state.user_alias_used[entry.alias] == canon then
                    state.user_alias_used[entry.alias] = nil
                end
                state.assets[key] = nil
                state.user_path_to_key[canon] = nil
            end
        end
    end
end

local function ensure_builtin_entries()
    for key, def in pairs(CFG.BUILTIN_ASSETS) do
        register_asset_entry(key, def.alias, CFG.BUILTIN_ROOT .. def.file, false, nil)
    end
end

local function scan_user_fonts()
    local uf = state.user_fonts
    uf.latin_rel = nil
    uf.latin_asset_key = nil
    uf.cjk_rel = nil
    uf.cjk_asset_key = nil
    uf.source = "none"
    uf.warnings_count = 0
    uf.security_blocked = false

    local io_lib = Mods and Mods.lua and Mods.lua.io
    if not io_lib or type(io_lib.open) ~= "function" then
        return
    end
    if not can_verify_reparse_points() then
        uf.security_blocked = true
        uf.warnings_count = uf.warnings_count + 1
        return
    end
    local user_root, game_root = get_user_font_roots()
    if not user_root or not game_root then
        uf.security_blocked = true
        uf.warnings_count = uf.warnings_count + 1
        return
    end

    local latin_fp, cjk_fp = nil, nil
    local manifest_phys, manifest_err = resolve_physical_user_file("fonts.txt")
    if manifest_err == "reparse_point" then
        uf.security_blocked = true
        uf.warnings_count = uf.warnings_count + 1
        return
    end

    if manifest_phys then
        local mf = io_lib.open(manifest_phys, "rb")
        if mf then
            local content = mf:read(CFG.MAX_MANIFEST_BYTES + 1)
            mf:close()
            if type(content) == "string" and #content <= CFG.MAX_MANIFEST_BYTES then
                content = content:gsub("^\239\187\191", "")
                for raw_line in (content .. "\n"):gmatch("([^\n]*)\n") do
                    local line = trim(raw_line)
                    if line ~= "" and line:sub(1, 1) ~= "#" then
                        local kind, rel = line:match("^([^|]+)|([^|]+)$")
                        kind = kind and trim(kind):lower()
                        local clean_rel = rel and validate_slug_rel_path(rel)
                        if (kind == "latin" or kind == "cjk") and clean_rel then
                            local ok_probe, fp = probe_user_slug(clean_rel)
                            if ok_probe then
                                if kind == "latin" and not uf.latin_rel then
                                    uf.latin_rel = clean_rel
                                    latin_fp = fp
                                    uf.source = "manifest"
                                elseif kind == "cjk" and not uf.cjk_rel then
                                    uf.cjk_rel = clean_rel
                                    cjk_fp = fp
                                    uf.source = "manifest"
                                end
                            else
                                uf.warnings_count = uf.warnings_count + 1
                            end
                        else
                            uf.warnings_count = uf.warnings_count + 1
                        end
                    end
                end
            elseif type(content) == "string" then
                uf.warnings_count = uf.warnings_count + 1
            end
        end
    end

    if not uf.latin_rel then
        local ok_probe, fp, err_r = probe_user_slug("custom_latin.slug")
        if ok_probe then
            uf.latin_rel = "custom_latin.slug"
            latin_fp = fp
            if uf.source == "none" then
                uf.source = "shortcut"
            end
        elseif err_r == "reparse_point" then
            uf.security_blocked = true
            uf.warnings_count = uf.warnings_count + 1
        end
    end
    if not uf.cjk_rel then
        local ok_probe, fp, err_r = probe_user_slug("custom_cjk.slug")
        if ok_probe then
            uf.cjk_rel = "custom_cjk.slug"
            cjk_fp = fp
            if uf.source == "none" then
                uf.source = "shortcut"
            end
        elseif err_r == "reparse_point" then
            uf.security_blocked = true
            uf.warnings_count = uf.warnings_count + 1
        end
    end

    if uf.latin_rel then
        uf.latin_asset_key = allocate_user_asset(uf.latin_rel, latin_fp)
        if not uf.latin_asset_key then
            uf.warnings_count = uf.warnings_count + 1
            uf.latin_rel = nil
        end
    end
    if uf.cjk_rel then
        uf.cjk_asset_key = allocate_user_asset(uf.cjk_rel, cjk_fp)
        if not uf.cjk_asset_key then
            uf.warnings_count = uf.warnings_count + 1
            uf.cjk_rel = nil
        end
    end
    prune_unregistered_user_assets(uf.latin_asset_key, uf.cjk_asset_key)
end

local function collect_native_fallback_paths(out_paths, include_primary)
    local defs = Managers and Managers.font and Managers.font._font_definitions
    local base_def = defs and defs[CFG.DEFAULT_FONT]
    local base_paths = base_def and base_def.path
    local start_idx = include_primary and 1 or 2
    if type(base_paths) == "table" and #base_paths >= start_idx then
        for i = start_idx, #base_paths do
            out_paths[#out_paths + 1] = base_paths[i]
        end
        return
    end
    if include_primary then
        out_paths[#out_paths + 1] = "content/ui/fonts/proxima_nova_bold"
    end
    out_paths[#out_paths + 1] = "content/ui/fonts/darktide_custom_regular"
end

local function get_variant_render_flags(suffix)
    if not Gui then
        return nil
    end
    if suffix == "" then
        return Gui.MultiLine + Gui.FormatDirectives
    elseif suffix == "_masked" then
        return Gui.MultiLine + Gui.Masked + Gui.FormatDirectives
    elseif suffix == "_write_mask" then
        return Gui.MultiLine + Gui.WriteMask + Gui.FormatDirectives
    end
    return nil
end

local function remove_combo_definitions(combo_name)
    local defs = Managers and Managers.font and Managers.font._font_definitions
    if defs then
        local fallback_def = defs[CFG.DEFAULT_FONT]
        local fallback_paths = (fallback_def and type(fallback_def.path) == "table" and fallback_def.path)
            or {"content/ui/fonts/proxima_nova_bold", "content/ui/fonts/darktide_custom_regular"}
        for i = 1, #CFG.VARIANT_SUFFIXES do
            local suffix = CFG.VARIANT_SUFFIXES[i]
            local full_name = combo_name .. suffix
            local existing = defs[full_name]
            if existing then
                -- Redirect stale alias safely to game default instead of nil-ing it out,
                -- preventing nil-index crashes if any widget draws before its next update.
                existing.path = fallback_paths
                existing.render_flags = get_variant_render_flags(suffix)
            end
        end
    end
    state.combos[combo_name] = nil
end

local function clear_all_combo_definitions()
    local names = {}
    for combo_name in pairs(state.combos) do
        names[#names + 1] = combo_name
    end
    for i = 1, #names do
        remove_combo_definitions(names[i])
    end
end

local function apply_combo_definition(combo_name, spec)
    local defs = Managers and Managers.font and Managers.font._font_definitions
    if not defs then
        return false
    end

    local latin_path
    local include_native_primary = false
    if spec.latin_key == "game_default" then
        local base_def = defs[CFG.DEFAULT_FONT]
        latin_path = (base_def and type(base_def.path) == "table" and base_def.path[1])
            or "content/ui/fonts/proxima_nova_bold"
    else
        local latin_entry = state.assets[spec.latin_key]
        if not latin_entry or latin_entry.status ~= "ready" or not latin_entry.resource_name then
            return false
        end
        latin_path = latin_entry.resource_name
        include_native_primary = true
    end

    local paths = {latin_path}
    if spec.cjk_key and spec.cjk_key ~= "native" then
        local cjk_entry = state.assets[spec.cjk_key]
        if cjk_entry and cjk_entry.status == "ready" and cjk_entry.resource_name then
            paths[#paths + 1] = cjk_entry.resource_name
        end
    end
    -- Keep native primary (proxima_nova_bold) + locale CJK + darktide_custom_regular as final safety net.
    collect_native_fallback_paths(paths, include_native_primary)

    for i = 1, #CFG.VARIANT_SUFFIXES do
        local suffix = CFG.VARIANT_SUFFIXES[i]
        local full_name = combo_name .. suffix
        local existing = defs[full_name]
        if existing then
            existing.path = paths
            existing.render_flags = get_variant_render_flags(suffix)
        else
            defs[full_name] = {
                path = paths,
                render_flags = get_variant_render_flags(suffix),
            }
        end
    end
    return true
end

local function rebuild_all_combos()
    local any_updated = false
    for combo_name, spec in pairs(state.combos) do
        if apply_combo_definition(combo_name, spec) then
            any_updated = true
        end
    end
    if any_updated then
        bump_revision()
    end
end

local function log_load_failure_once(asset_key, message)
    if state.logged_failures[asset_key] then
        return
    end
    state.logged_failures[asset_key] = true
    HKS:info("%s", string.format("[Hit_Kill_Sounds] Custom font '%s' load failed (%s); falling back to game font.",
        tostring(asset_key), tostring(message)))
end

local function request_asset_load(asset_key)
    local entry = state.assets[asset_key]
    if not entry or not can_load_slug_fonts() then
        return false
    end

    local sa = get_simple_assets()
    local now = now_time()

    if entry.status == "ready" and entry.resource_name and not entry.needs_replace then
        return true
    end

    if entry.status == "loading" then
        if (now - (entry.loading_since or 0)) < CFG.LOAD_TIMEOUT then
            return false
        end
        entry.status = "idle"
    end
    if entry.status == "failed" then
        if (entry.retry_count or 0) >= CFG.MAX_AUTO_RETRIES or now < (entry.next_retry_at or 0) then
            return false
        end
    end

    if entry.needs_replace and entry.resource_name then
        if type(sa.replace_font) ~= "function" then
            entry.status = "failed"
            entry.retry_count = CFG.MAX_AUTO_RETRIES
            entry.err = "replace_font_unavailable"
            log_load_failure_once(asset_key, entry.err)
            bump_revision()
            return false
        end
        local target_fp = entry.fingerprint
        entry.status = "loading"
        entry.loading_since = now
        entry.gen = (entry.gen or 0) + 1
        local rep_gen = entry.gen
        local ok_rep, rep_promise = pcall(function()
            return sa.replace_font(entry.path, entry.path)
        end)
        if ok_rep and type(rep_promise) == "table" and type(rep_promise.next) == "function" then
            rep_promise
                :next(function(result)
                    if entry.gen ~= rep_gen then
                        return
                    end
                    if type(result) == "table" and result.is_ok == true then
                        entry.status = "ready"
                        entry.resource_name = result.source_resource_name or entry.resource_name
                        entry.applied_fingerprint = target_fp
                        entry.needs_replace = (entry.fingerprint ~= target_fp)
                        entry.retry_count = 0
                        entry.err = nil
                        rebuild_all_combos()
                        bump_revision()
                    else
                        entry.status = "failed"
                        entry.retry_count = (entry.retry_count or 0) + 1
                        entry.err = type(result) == "table"
                            and tostring(result.error or "replace_not_ok") or "replace_invalid_result"
                        entry.next_retry_at = now_time() + CFG.RETRY_COOLDOWN
                        log_load_failure_once(asset_key, entry.err)
                        bump_revision()
                    end
                end)
                :catch(function(err)
                    if entry.gen ~= rep_gen then
                        return
                    end
                    entry.status = "failed"
                    entry.retry_count = (entry.retry_count or 0) + 1
                    entry.err = type(err) == "table"
                        and tostring(err.error or err.message or "replace_rejected") or tostring(err)
                    entry.next_retry_at = now_time() + CFG.RETRY_COOLDOWN
                    log_load_failure_once(asset_key, entry.err)
                    bump_revision()
                end)
            return false
        end
        entry.status = "failed"
        entry.retry_count = (entry.retry_count or 0) + 1
        entry.err = tostring(rep_promise or "replace_call_failed")
        entry.next_retry_at = now_time() + CFG.RETRY_COOLDOWN
        log_load_failure_once(asset_key, entry.err)
        bump_revision()
        return false
    end

    if entry.is_user then
        local canon = entry.path:lower()
        if not state.registered_user_aliases[canon] then
            if state.user_slot_count >= CFG.MAX_USER_FONT_SLOTS then
                entry.status = "failed"
                entry.retry_count = CFG.MAX_AUTO_RETRIES
                entry.err = "user_slot_limit_reached"
                log_load_failure_once(asset_key, entry.err)
                bump_revision()
                return false
            end
            state.registered_user_aliases[canon] = entry.alias
            state.user_slot_count = state.user_slot_count + 1
        end
    end

    local target_fp = entry.fingerprint
    entry.status = "loading"
    entry.loading_since = now
    entry.gen = (entry.gen or 0) + 1
    local my_gen = entry.gen

    local ok_call, promise_or_err = pcall(function()
        return sa.load_font(entry.alias, entry.path)
    end)
    if not ok_call or type(promise_or_err) ~= "table" or type(promise_or_err.next) ~= "function" then
        entry.status = "failed"
        entry.retry_count = (entry.retry_count or 0) + 1
        entry.err = tostring(promise_or_err)
        entry.next_retry_at = now_time() + CFG.RETRY_COOLDOWN
        log_load_failure_once(asset_key, entry.err)
        bump_revision()
        return false
    end

    promise_or_err
        :next(function(result)
            if entry.gen ~= my_gen then
                return
            end
            if type(result) == "table" and result.is_ok == true and type(result.resource_name) == "string" then
                entry.status = "ready"
                entry.resource_name = result.resource_name
                entry.applied_fingerprint = target_fp
                entry.needs_replace = entry.is_user and entry.fingerprint ~= nil and entry.fingerprint ~= target_fp
                entry.retry_count = 0
                entry.err = nil
                rebuild_all_combos()
                bump_revision()
            else
                entry.status = "failed"
                entry.retry_count = (entry.retry_count or 0) + 1
                entry.err = type(result) == "table" and tostring(result.error or "not_ok") or "invalid_result"
                entry.next_retry_at = now_time() + CFG.RETRY_COOLDOWN
                log_load_failure_once(asset_key, entry.err)
                bump_revision()
            end
        end)
        :catch(function(err)
            if entry.gen ~= my_gen then
                return
            end
            entry.status = "failed"
            entry.retry_count = (entry.retry_count or 0) + 1
            entry.err = type(err) == "table" and tostring(err.error or err.message or "rejected") or tostring(err)
            entry.next_retry_at = now_time() + CFG.RETRY_COOLDOWN
            log_load_failure_once(asset_key, entry.err)
            bump_revision()
        end)

    return false
end

local function resolve_latin_key(style_mode, role, module_id)
    local effective = style_mode
    if effective == nil or effective == "auto" then
        local mdef = CFG.MODULE_DEFAULTS[module_id]
        effective = mdef and mdef.auto_style or "bf5"
    end

    if effective == "game_default" then
        return "game_default", "default", false
    elseif effective == "bf4" then
        if role == "tally" or role == "number" then
            return "bf4_bold", "bf4_tally", false
        end
        return "bf4_semibold", "bf4_main", false
    elseif effective == "bf5" then
        if role == "total" or role == "number" then
            return "bf5_medium", "bf5_total", false
        end
        if module_id == "bf1" then
            return "bf5_semibold", "bf1_main", false
        end
        return "bf5_semibold", "bf5_main", false
    elseif effective == "custom" then
        local uf_key = state.user_fonts.latin_asset_key
        if uf_key then
            return uf_key, "custom", false
        end
        return "game_default", "default", true
    end

    return "game_default", "default", false
end

local function resolve_cjk_key(cjk_mode, style_mode, module_id)
    local mode = cjk_mode or "auto"
    if mode == "native" then
        return "native", false
    elseif mode == "glow_condensed" then
        return "cjk_bf4", false
    elseif mode == "glow_normal" then
        return "cjk_bf5", false
    elseif mode == "custom" then
        if state.user_fonts.cjk_asset_key then
            return state.user_fonts.cjk_asset_key, false
        end
        return "native", true
    end

    -- mode == "auto"
    local effective = style_mode
    if effective == nil or effective == "auto" then
        local mdef = CFG.MODULE_DEFAULTS[module_id]
        effective = mdef and mdef.auto_style or "bf5"
    end
    if effective == "game_default" then
        return "native", false
    elseif effective == "bf4" then
        return "cjk_bf4", false
    elseif effective == "bf5" then
        return "cjk_bf5", false
    elseif effective == "custom" then
        if state.user_fonts.cjk_asset_key then
            return state.user_fonts.cjk_asset_key, false
        end
        return "native", false
    end
    return "native", false
end

local function ensure_combo_ready(latin_key, cjk_key)
    if latin_key == "game_default" and cjk_key == "native" then
        return CFG.DEFAULT_FONT, true
    end
    if not can_load_slug_fonts() then
        return CFG.DEFAULT_FONT, false
    end

    local latin_ready = (latin_key == "game_default") or request_asset_load(latin_key)
    if cjk_key ~= "native" then
        request_asset_load(cjk_key)
    end
    if not latin_ready then
        return CFG.DEFAULT_FONT, false
    end

    local active_cjk = "native"
    if cjk_key ~= "native" then
        local cjk_entry = state.assets[cjk_key]
        if cjk_entry and cjk_entry.status == "ready" and cjk_entry.resource_name then
            active_cjk = cjk_key
        end
    end

    if latin_key == "game_default" and active_cjk == "native" then
        return CFG.DEFAULT_FONT, true
    end

    local combo_name = "hks_combo_" .. latin_key .. "__" .. active_cjk
    local spec = state.combos[combo_name]
    if not spec then
        spec = {latin_key = latin_key, cjk_key = active_cjk}
        state.combos[combo_name] = spec
        if not apply_combo_definition(combo_name, spec) then
            state.combos[combo_name] = nil
            return CFG.DEFAULT_FONT, false
        end
    else
        local defs = Managers and Managers.font and Managers.font._font_definitions
        if not defs or not defs[combo_name] then
            if not apply_combo_definition(combo_name, spec) then
                return CFG.DEFAULT_FONT, false
            end
        end
    end

    return combo_name, true
end

local function collect_active_asset_keys()
    local needed = {}
    local cjk_mode = HKS:get("font_cjk_fallback") or "auto"
    for module_id, mdef in pairs(CFG.MODULE_DEFAULTS) do
        local style_mode = HKS:get(mdef.setting) or "auto"
        local k_main = resolve_latin_key(style_mode, "main", module_id)
        local k_num = resolve_latin_key(style_mode, mdef.num_role, module_id)
        local k_cjk = resolve_cjk_key(cjk_mode, style_mode, module_id)
        if k_main ~= "game_default" then needed[k_main] = true end
        if k_num ~= "game_default" then needed[k_num] = true end
        if k_cjk ~= "native" then needed[k_cjk] = true end
    end
    return needed
end

FontBackend.get_revision = function()
    return state.revision
end

FontBackend.is_backend_available = function()
    return can_load_slug_fonts()
end

FontBackend.resolve_font = function(module_id, role)
    if not state.initialized then
        if can_load_slug_fonts() then
            FontBackend.init()
        else
            ensure_builtin_entries()
        end
    end
    local mdef = CFG.MODULE_DEFAULTS[module_id]
    local style_mode = mdef and HKS:get(mdef.setting) or "auto"
    local cjk_mode = HKS:get("font_cjk_fallback") or "auto"

    local latin_key, profile_key = resolve_latin_key(style_mode, role or "main", module_id)
    local cjk_key = resolve_cjk_key(cjk_mode, style_mode, module_id)
    local font_type, used_custom = ensure_combo_ready(latin_key, cjk_key)
    local profile = used_custom and CFG.PROFILES[profile_key] or CFG.PROFILES.default
    return font_type, profile
end

FontBackend.preload_active = function()
    if not can_load_slug_fonts() then
        return
    end
    for module_id, mdef in pairs(CFG.MODULE_DEFAULTS) do
        FontBackend.resolve_font(module_id, "main")
        FontBackend.resolve_font(module_id, mdef.num_role)
    end
end

-- Periodic scheduler driving 35s load-timeout recovery & 6s retry cooldown for active fonts.
FontBackend.update = function(dt)
    if not state.initialized or not can_load_slug_fonts() then
        return
    end
    state.update_acc = state.update_acc + math.max(tonumber(dt) or 0, 0)
    if state.update_acc < CFG.UPDATE_INTERVAL then
        return
    end
    state.update_acc = 0

    local now = now_time()
    local needed = collect_active_asset_keys()
    for asset_key in pairs(needed) do
        local entry = state.assets[asset_key]
        if entry then
            local timed_out = entry.status == "loading"
                and (now - (entry.loading_since or 0)) >= CFG.LOAD_TIMEOUT
            local retry_due = entry.status == "failed"
                and (entry.retry_count or 0) < CFG.MAX_AUTO_RETRIES
                and now >= (entry.next_retry_at or 0)
            if timed_out or retry_due then
                request_asset_load(asset_key)
            end
        end
    end
end

FontBackend.rescan_user_fonts = function()
    ensure_builtin_entries()
    scan_user_fonts()
    state.logged_failures = {}
    clear_all_combo_definitions()

    local active_keys = collect_active_asset_keys()
    for key, entry in pairs(state.assets) do
        if entry.status == "failed" then
            entry.next_retry_at = 0
            entry.retry_count = 0
            if not entry.needs_replace then
                entry.status = "idle"
            end
        end
        if entry.is_user and entry.needs_replace and active_keys[key] then
            request_asset_load(key)
        end
    end

    FontBackend.preload_active()
    bump_revision()
    return FontBackend.get_diagnostics()
end

FontBackend.on_setting_changed = function(setting_id)
    if setting_id == "font_bf4_style"
        or setting_id == "font_bf5_style"
        or setting_id == "font_bf1_style"
        or setting_id == "font_cjk_fallback" then
        for _, entry in pairs(state.assets) do
            if entry.status == "failed" then
                entry.retry_count = 0
                entry.next_retry_at = 0
            end
        end
        FontBackend.preload_active()
        bump_revision()
    end
end

FontBackend.get_diagnostics = function()
    local ready_builtin = 0
    local total_builtin = 0
    local failed_builtin = 0
    for key in pairs(CFG.BUILTIN_ASSETS) do
        total_builtin = total_builtin + 1
        local entry = state.assets[key]
        if entry and entry.status == "ready" then
            ready_builtin = ready_builtin + 1
        elseif entry and entry.status == "failed" then
            failed_builtin = failed_builtin + 1
        end
    end

    local uf = state.user_fonts
    local uf_latin_entry = uf.latin_asset_key and state.assets[uf.latin_asset_key]
    local uf_cjk_entry = uf.cjk_asset_key and state.assets[uf.cjk_asset_key]

    return {
        backend_ok = can_load_slug_fonts(),
        ready_builtin = ready_builtin,
        total_builtin = total_builtin,
        failed_builtin = failed_builtin,
        user_latin = uf.latin_rel,
        user_latin_status = uf_latin_entry and uf_latin_entry.status or "none",
        user_cjk = uf.cjk_rel,
        user_cjk_status = uf_cjk_entry and uf_cjk_entry.status or "none",
        user_warnings = uf.warnings_count,
        user_security_blocked = uf.security_blocked,
        user_slots_used = state.user_slot_count,
        user_slots_max = CFG.MAX_USER_FONT_SLOTS,
    }
end

FontBackend.get_active_label_info = function(module_id)
    local mdef = CFG.MODULE_DEFAULTS[module_id]
    local style_mode = mdef and HKS:get(mdef.setting) or "auto"
    local cjk_mode = HKS:get("font_cjk_fallback") or "auto"
    local num_role = mdef and mdef.num_role or "main"

    local latin_key, _, latin_missing = resolve_latin_key(style_mode, "main", module_id)
    local num_key, _, num_missing = resolve_latin_key(style_mode, num_role, module_id)
    local cjk_key, cjk_missing = resolve_cjk_key(cjk_mode, style_mode, module_id)
    local font_type = FontBackend.resolve_font(module_id, "main")
    local num_font_type = FontBackend.resolve_font(module_id, num_role)

    local latin_entry = latin_key ~= "game_default" and state.assets[latin_key] or nil
    local num_entry = num_key ~= "game_default" and state.assets[num_key] or nil
    local cjk_entry = cjk_key ~= "native" and state.assets[cjk_key] or nil
    local l_st = latin_entry and latin_entry.status or "native"
    local n_st = num_entry and num_entry.status or "native"
    local c_st = cjk_entry and cjk_entry.status or "native"

    local overall = "native"
    if not can_load_slug_fonts() and (latin_key ~= "game_default" or cjk_key ~= "native") then
        overall = "failed"
    elseif l_st == "loading" or n_st == "loading" or c_st == "loading" then
        overall = "loading"
    elseif l_st == "failed" or n_st == "failed" or c_st == "failed" then
        overall = "failed"
    elseif latin_missing or num_missing or cjk_missing then
        overall = "custom_missing"
    elseif font_type ~= CFG.DEFAULT_FONT or num_font_type ~= CFG.DEFAULT_FONT then
        overall = "custom"
    end

    return {
        font_type = font_type,
        num_font_type = num_font_type,
        overall_status = overall,
        latin_key = latin_key,
        latin_status = l_st,
        num_status = n_st,
        cjk_key = cjk_key,
        cjk_status = c_st,
        custom_missing = latin_missing or num_missing or cjk_missing,
        user_latin = state.user_fonts.latin_rel,
        user_cjk = state.user_fonts.cjk_rel,
    }
end

FontBackend.init = function()
    if not state.locale_hooked then
        state.locale_hooked = true
        pcall(function()
            HKS:hook_safe("UIFontManager", "_setup_font_definitions", function()
                rebuild_all_combos()
            end)
        end)
    end
    state.simple_assets = get_mod and get_mod("SimpleAssets") or nil
    ensure_builtin_entries()
    scan_user_fonts()
    state.initialized = true
    FontBackend.preload_active()
end

FontBackend.clear = function()
    state.logged_failures = {}
    for _, entry in pairs(state.assets) do
        entry.gen = (entry.gen or 0) + 1
        if entry.status == "loading" then
            entry.status = "idle"
        end
    end
    clear_all_combo_definitions()
end

HKS.HitKillSoundsFontBackend = FontBackend
return FontBackend
