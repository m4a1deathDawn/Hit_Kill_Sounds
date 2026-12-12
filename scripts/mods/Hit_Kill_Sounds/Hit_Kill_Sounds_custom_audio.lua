-- luacheck: globals get_mod Mods bit
-- User manifests are DATA, never Lua. Only init()/rescan() touches disk.
local HKS = get_mod("Hit_Kill_Sounds")
local Custom = {}
local FILESYSTEM_ROOT = "../mods/Hit_Kill_Sounds/UserAudio/"
local FILESYSTEM_PARENT_CHAIN = {
    "../mods",
    "../mods/Hit_Kill_Sounds",
    "../mods/Hit_Kill_Sounds/UserAudio",
}
local FILESYSTEM_ROOT_DIR = "../mods/Hit_Kill_Sounds/UserAudio"
local PLAYBACK_ROOT = "mods/Hit_Kill_Sounds/UserAudio/"
local MAX_ENTRIES = 20
local MAX_MANIFEST_BYTES = 65536
local FILE_ATTRIBUTE_REPARSE_POINT = 0x0400
local INVALID_FILE_ATTRIBUTES = 0xFFFFFFFF
local CP_UTF8 = 65001
local initialized = false
local cache = {}
local warnings = {}
local win32_ffi_checked = false
local win32_ffi = nil

local function get_win32_ffi()
    if win32_ffi_checked then
        return win32_ffi
    end
    win32_ffi_checked = true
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
        win32_ffi = f
    end
    return win32_ffi
end

local function is_reparse_point_path(fs_path)
    local f = get_win32_ffi()
    -- Fail-closed: 若 Win32 FFI 或 bit.band 不可用，无法安全校验重解析点，拒绝自定义音频路径。
    if not f or not bit or type(bit.band) ~= "function" then
        return true
    end
    local ok, flagged = pcall(function()
        local wpath = fs_path:gsub("/", "\\")
        local needed = f.C.MultiByteToWideChar(CP_UTF8, 0, wpath, -1, nil, 0)
        if needed <= 0 then
            return true
        end
        local buf = f.new("wchar_t[?]", needed)
        if f.C.MultiByteToWideChar(CP_UTF8, 0, wpath, -1, buf, needed) <= 0 then
            return true
        end
        local attrs = tonumber(f.C.GetFileAttributesW(buf))
        if not attrs or attrs == INVALID_FILE_ATTRIBUTES then
            return true
        end
        return bit.band(attrs, FILE_ATTRIBUTE_REPARSE_POINT) ~= 0
    end)
    return (not ok) or flagged == true
end

local function has_reparse_point_component(relative)
    for i = 1, #FILESYSTEM_PARENT_CHAIN do
        if is_reparse_point_path(FILESYSTEM_PARENT_CHAIN[i]) then
            return true
        end
    end
    local acc = FILESYSTEM_ROOT_DIR
    for part in relative:gmatch("[^/]+") do
        acc = acc .. "/" .. part
        if is_reparse_point_path(acc) then
            return true
        end
    end
    return false
end

local function loc_custom(key, fallback, ...)
    if HKS and type(HKS.localize) == "function" then
        local ok, text = pcall(HKS.localize, HKS, key, ...)
        if ok and type(text) == "string" and text ~= "" and text ~= "<" .. key .. ">" then
            return text
        end
    end
    if select("#", ...) > 0 then
        local ok_fmt, formatted = pcall(string.format, fallback, ...)
        if ok_fmt then
            return formatted
        end
    end
    return fallback
end

local function warn_once(key, message)
    if not warnings[key] then
        warnings[key] = true
        HKS:warning("%s", message)
    end
end

local function trim(value)
    return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- Lexical containment, including Windows drive/UNC/ADS/device-name rules.
-- Junctions/symlinks are not a supported way of populating UserAudio.
Custom.validate_path = function(path, extension)
    if type(path) ~= "string" then
        return nil, "path"
    end
    path = trim(path):gsub("\\", "/")
    if path == "" or path:sub(1, 1) == "/" or path:find("..", 1, true)
        or path:find('[%c:*?"\'<>|;`$%%(){}=%[%]]') or path:find("//", 1, true)
        or path:sub(-1) == "/" then
        return nil, "path"
    end
    for part in path:gmatch("[^/]+") do
        local stem = (part:match("^([^.]+)") or part):upper()
        if part == "." or part:match("[%.%s]$") or part:match("^%s")
            or stem == "CON" or stem == "PRN" or stem == "AUX" or stem == "NUL"
            or stem:match("^COM%d$") or stem:match("^LPT%d$") then
            return nil, "path"
        end
    end
    if path:lower():sub(-#extension) ~= extension then
        return nil, "extension"
    end
    return path
end

-- Pure parser: probe is injected, receives only already-validated relative paths.
-- Deduplication is case-insensitive within each explicit category (Windows).
Custom.parse_manifest = function(text, kind, probe, report)
    local pools = {normal = {}, headshot = {}, bgm = {}}
    local seen = {normal = {}, headshot = {}, bgm = {}}
    report = report or function() end
    if type(text) ~= "string" then
        return pools
    end
    if #text > MAX_MANIFEST_BYTES then
        report("size", loc_custom("user_audio_warn_size", "manifest exceeds 64 KiB; ignored"))
        return pools
    end
    text = text:gsub("^\239\187\191", "")
    local line_number = 0
    for raw_line in (text .. "\n"):gmatch("([^\n]*)\n") do
        line_number = line_number + 1
        local line = trim(raw_line)
        if line ~= "" and line:sub(1, 1) ~= "#" then
            local category, path
            if kind == "bgm" then
                category, path = "bgm", line
            else
                category, path = line:match("^([^|]+)|([^|]+)$")
                category = category and trim(category)
            end
            local line_str = tostring(line_number)
            if not category or not pools[category] or (kind ~= "bgm" and category == "bgm") then
                report(
                    "category",
                    loc_custom(
                        "user_audio_warn_category",
                        "line %s: expected normal|path or headshot|path",
                        line_str
                    )
                )
            else
                local relative, reason = Custom.validate_path(path, kind == "bgm" and ".mp3" or ".wav")
                if not relative then
                    report(
                        reason,
                        loc_custom(
                            "user_audio_warn_invalid_path",
                            "line %s: invalid relative path or unsupported extension",
                            line_str
                        )
                    )
                elseif not seen[category][relative:lower()] then
                    if #pools[category] >= MAX_ENTRIES then
                        report(
                            "limit_" .. category,
                            loc_custom(
                                "user_audio_warn_limit",
                                "line %s: %s limit is 20; later entries ignored",
                                line_str,
                                tostring(category)
                            )
                        )
                    else
                        local ok, readable = pcall(probe, relative)
                        if ok and readable == true then
                            seen[category][relative:lower()] = true
                            pools[category][#pools[category] + 1] = PLAYBACK_ROOT .. relative
                        else
                            report(
                                "file",
                                loc_custom(
                                    "user_audio_warn_bad_file",
                                    "line %s: missing, unreadable or invalid audio header: %s",
                                    line_str,
                                    tostring(relative)
                                )
                            )
                        end
                    end
                end
            end
        end
    end
    return pools
end

local function read_file(path, size)
    local lua_io = Mods and Mods.lua and Mods.lua.io
    if not lua_io or type(lua_io.open) ~= "function" then
        return nil
    end
    local ok, handle = pcall(lua_io.open, path, "rb")
    if not ok or not handle then
        return nil
    end
    local read_ok, data = pcall(function()
        return handle:read(size)
    end)
    local close_ok, closed = pcall(function()
        return handle:close()
    end)
    if read_ok and close_ok and closed and type(data) == "string" then
        return data
    end
    return nil
end

local function probe_audio(relative)
    if has_reparse_point_component(relative) then
        return false
    end
    local header = read_file(FILESYSTEM_ROOT .. relative, 12)
    if not header then
        return false
    end
    if relative:lower():sub(-4) == ".wav" then
        return header:sub(1, 4) == "RIFF" and header:sub(9, 12) == "WAVE"
    end
    -- Header sanity only, NOT a promise that every codec variant can be decoded.
    return header:sub(1, 3) == "ID3"
        or (header:byte(1) == 255 and (header:byte(2) or 0) >= 224)
end

Custom.init = function()
    if initialized then
        return
    end
    initialized = true
    for kind, manifest in pairs({hit = "Hit/playlist.txt", kill = "Kill/playlist.txt", bgm = "BGM/tracks.txt"}) do
        local text = (not has_reparse_point_component(manifest))
            and read_file(FILESYSTEM_ROOT .. manifest, MAX_MANIFEST_BYTES + 1)
            or nil
        if not text then
            warn_once(
                kind .. "_manifest",
                loc_custom(
                    "user_audio_warn_manifest_missing",
                    "[Hit_Kill_Sounds] UserAudio: %s missing/unreadable; using built-in fallback",
                    manifest
                )
            )
        end
        cache[kind] = Custom.parse_manifest(text, kind, probe_audio, function(reason, message)
            warn_once(
                kind .. "_" .. reason,
                loc_custom(
                    "user_audio_warn_manifest_detail",
                    "[Hit_Kill_Sounds] UserAudio: %s %s",
                    manifest,
                    tostring(message)
                )
            )
        end)
    end
end

local function random_path(pool)
    return pool and #pool > 0 and pool[math.random(#pool)] or nil
end

Custom.sample = function(kind, is_headshot, fallback)
    local pools = cache[kind] or {}
    local path = is_headshot and random_path(pools.headshot) or nil
    if not path then
        if is_headshot then
            warn_once(
                kind .. "_headshot_empty",
                loc_custom(
                    "user_audio_warn_headshot_empty",
                    "[Hit_Kill_Sounds] UserAudio: %s headshot pool empty; trying Custom normal",
                    tostring(kind)
                )
            )
        end
        path = random_path(pools.normal)
    end
    if path then
        return path
    end
    warn_once(
        kind .. "_normal_empty",
        loc_custom(
            "user_audio_warn_normal_empty",
            "[Hit_Kill_Sounds] UserAudio: %s normal pool empty; using built-in BFV (without extra tail)",
            tostring(kind)
        )
    )
    fallback = fallback or {}
    return (is_headshot and random_path(fallback.headshot)) or random_path(fallback.normal)
end

Custom.get_bgm_paths = function()
    return cache.bgm and cache.bgm.bgm or {}
end

Custom.get_summary = function()
    return {
        hit_normal = cache.hit and cache.hit.normal and #cache.hit.normal or 0,
        hit_headshot = cache.hit and cache.hit.headshot and #cache.hit.headshot or 0,
        kill_normal = cache.kill and cache.kill.normal and #cache.kill.normal or 0,
        kill_headshot = cache.kill and cache.kill.headshot and #cache.kill.headshot or 0,
        bgm = cache.bgm and cache.bgm.bgm and #cache.bgm.bgm or 0,
    }
end

Custom.rescan = function()
    cache = {}
    warnings = {}
    initialized = false
    Custom.init()
    if HKS.HitKillSoundsBGM and HKS.HitKillSoundsBGM.refresh_playlist then
        HKS.HitKillSoundsBGM.refresh_playlist()
    end
end

Custom.clear = function()
    cache = {}
    initialized = false
end

HKS.HitKillSoundsCustomAudio = Custom
return Custom
