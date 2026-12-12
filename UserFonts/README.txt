========================================================================
Hit_Kill_Sounds - UserFonts (Custom .slug Font Guide / 自定义字体指南)
========================================================================

[中文说明]
1. 暗潮原生字体引擎与前置 Mod SimpleAssets 使用编译后的 .slug 矢量字体格式
   （无法直接加载原始 .ttf / .otf 文件）。
2. 编译方式：
   - 从 https://sluglibrary.com/ 下载官方 Slug Demo（内含 slugfont.exe）。
   - 编译英数字体示例：
     slugfont.exe YourFont.ttf -o custom_latin.slug -range(0x0020,0x00FF) -range(0x0100,0x024F)
   - 编译中文字体示例（排除 ASCII 以便与英数字体混排）：
     slugfont.exe YourCJK.otf -o custom_cjk.slug -no-range(0x0020,0x00FF) -range(0x3000,0x303F) -range(0x4E00,0x9FFF) -range(0xFF00,0xFFEF)
3. 放入文件：
   - 方式 A：直接重命名为 custom_latin.slug（主字体）或 custom_cjk.slug（中文回退）
     放入 Hit_Kill_Sounds/UserFonts/ 目录。
   - 方式 B：编辑同目录 fonts.txt，使用 latin|文件名.slug 或 cjk|文件名.slug 指定。
4. 在游戏内打开 /hks ->「08 自定义字体」选择「用户自定义 (UserFonts)」，
   点击「重新扫描 UserFonts」即可热重载预览。
   注意：若要更换已加载过的字体，建议赋予新的文件名并更新 fonts.txt 后点重扫；
   若直接覆盖同名 .slug 文件，如因引擎缓存未即时切换，重启游戏即可生效。
5. 安全限制：仅支持 UserFonts/ 下的相对路径 .slug 文件，不支持绝对路径、.. 或符号链接。

[English Guide]
1. Darktide and SimpleAssets require compiled .slug vector fonts (raw .ttf/.otf cannot be loaded directly).
2. Convert your font with slugfont.exe from the official Slug Demo (https://sluglibrary.com/):
   - Latin/Digits:
     slugfont.exe YourFont.ttf -o custom_latin.slug -range(0x0020,0x00FF) -range(0x0100,0x024F)
   - Optional CJK fallback (excluding ASCII so Layer-1 Latin glyphs stay intact):
     slugfont.exe YourCJK.otf -o custom_cjk.slug -no-range(0x0020,0x00FF) -range(0x3000,0x303F) -range(0x4E00,0x9FFF) -range(0xFF00,0xFFEF)
3. Place the compiled file in Hit_Kill_Sounds/UserFonts/ as custom_latin.slug / custom_cjk.slug,
   or register it in fonts.txt using "latin|<file>.slug" / "cjk|<file>.slug".
4. Open /hks -> "08 Custom Fonts", select "Custom (UserFonts)", and click Rescan UserFonts.
   Note: To swap an already-loaded custom font immediately, prefer giving the new .slug a new filename
   in fonts.txt before rescanning; overwriting an identical filename may require a game restart if cached.
5. Security: Only relative .slug paths inside UserFonts/ are accepted (no absolute paths, "..", or symlinks).
