# Hit/Kill Sounds

[English](README_en.md) | [简体中文](README.md)

**Current version: v1.6.4**

Adds multi-game **hit and kill sounds**, a **custom crosshair hitmarker**, **kill icon & banner HUDs** (BFV / BF1 / CF / Valorant), a **Battlefield 4-style text kill feed and score tally**, **Battlefield-style custom HUD fonts (UserFonts)**, **custom audio packs (UserAudio)**, and **custom Mourningstar hub BGM** to Warhammer 40,000: Darktide.

### Highlights

- **19 Built-in Game Sound Sources + Custom Audio Pack**: Mix and match independent slots for normal hit, weakspot hit, normal/weakspot melee hit, normal kill, and headshot kill—plus independent Elite/Special kill sound sources (with per-tier Auto / Normal Only / Headshot Only variant policies), dedicated Boss kill sound when killstreak sounds are inactive, an adjustable hit cooldown (`20–100 ms`), and optional native game hit/kill sound muting.
- **4 Distinct Kill Icon HUD Styles**: Battlefield V HD queued skulls (with a 12-tooth destroy-vehicle Boss gear, adaptive staggered spawning, settle-triggered thinning shockwave, staggered fade wave, and centered 3-tier BFV text kill/hit score feedback), Battlefield 1 dual-box kill banner (with vertical center-outward unfold/collapse & synchronized text compression, a unified full-card 45° left-to-right light sweep, exact all-class weapon/blitz/ability/DoT/companion attribution, and a horde-safe priority queue), CrossFire killstreak badges, and Valorant killstreak emblems with particle effects.
- **Battlefield 4-Style Text Kill Feed**: Works standalone (no killstreak toggle required), featuring a top-down cascade, two-stage terminal typewriter transform (`[Weapon / Kill Method]` + bright red victim name), and authentic no-plus-sign cumulative tally.
- **Custom Crosshair Hitmarker**: Opt-in lossless replacement for Darktide's native hit indicator (preserving crosshairs and third-party crosshair mods), featuring 3 built-in `512×512` dual-layer styles (Tactical Modern / Battlefield 2042 Native / Darktide Native Enhanced), 3 animation modes (default Mechanical Spread with 4-quadrant 45° radial recoil, kill echo wave, damage-scaled punch, and blocked recoil), 4 distinct shapes (normal hit, weakspot hit, normal kill, headshot kill), 5 customizable hit colors + 4 enemy-tier kill colors, `0.5–3.0x` size scaling, and live rendered crosshair tracking (compatible with third-person and dynamic crosshair mods).
- **Battlefield-Style Custom Slug HUD Fonts (Bilingual & Zero Missing Glyphs)**: Powered by `SimpleAssets` GPU `.slug` vector fonts and Darktide's native 4-layer fallback chain, ships SIL OFL built-in **BF4 Tactical** (`Rajdhani` dual-weight + `Glow Sans Condensed`) and **BF5 / BF1 Geometric** (`Jost` dual-weight + `Glow Sans Normal`) fonts scoped strictly to this mod's BF4 Feed, BF5 Center Text, and BF1 Banner (never altering game or other mods' text), plus a `UserFonts/` drop-in folder and dedicated `/hks` **08 Custom Fonts** live preview card.
- **Standalone Visual Settings UI (with Live 1:1 Preview)**: Open via the **Open** button at the top of DMF Mod Options (automatically closing the DMF options menu so nothing obscures the panel) or `/hks` in chat (no keybind required). Displays version & author info in the top bar and includes 8 organized categories, 4 dedicated kill-icon sub-tabs, 100% bilingual option descriptions, collapsible 12-color presets + RGB sliders, a 2-column auditionable audio source picker, 5 one-click style presets, a live custom font preview card, and a true 1:1 live engine HUD & audio preview with fullscreen calibration (natively adaptive across 1080p / 2K / 4K / ultrawide).
- **Zero-Lua Custom Audio**: Drop in WAV or MP3 files and edit plain-text playlists to customize hit sounds, kill sounds, and Mourningstar hub BGM without touching Lua.

### Table of Contents

- [Installation and Quick Start](#installation-and-quick-start)
- [Features and Common Settings](#features-and-common-settings)
- [Kill Icons and HUD Feedback](#kill-icons-and-hud-feedback)
- [Supported Sound Sources](#supported-sound-sources)
- [Custom Hit and Kill Sounds (UserAudio)](#custom-hit-and-kill-sounds-useraudio)
- [Custom HUD Fonts (UserFonts)](#custom-hud-fonts-userfonts)
- [Mourningstar Hub BGM](#mourningstar-hub-bgm)
- [Troubleshooting and Update Backups](#troubleshooting-and-update-backups)
- [Backend and Technical Notes](#backend-and-technical-notes)
- [Asset Sources and Acknowledgments](#asset-sources-and-acknowledgments)
- [Usage and Copyright](#usage-and-copyright)
- [Changelog](#changelog)

---

## Installation and Quick Start

1. Make sure **DML** (Darktide Mod Loader) and **DMF** (Darktide Mod Framework) are installed and enabled.
2. Install and enable both required dependencies: **SimpleAudio** (audio playback) and **SimpleAssets** (icon textures & custom `.slug` font loading).
3. Place the entire `Hit_Kill_Sounds` folder inside the game's `mods/` directory alongside `SimpleAudio` and `SimpleAssets`. **Watch out for double-nested folders after extracting**: the exact path must be `mods/Hit_Kill_Sounds/Hit_Kill_Sounds.mod` (NOT `mods/Hit_Kill_Sounds/Hit_Kill_Sounds/Hit_Kill_Sounds.mod`).
4. Enable these mods in `mods/mod_load_order.txt`, placing `SimpleAudio` and `SimpleAssets` **before** `Hit_Kill_Sounds` (**Windows 11 Notepad users: press `Ctrl+S` to actually save to disk and verify the unsaved dot on the tab disappears before closing**):
   ```text
   SimpleAudio
   SimpleAssets
   Hit_Kill_Sounds
   ```
5. Launch the game, open **Hit/Kill Sounds** in Mod Settings, and click the top **Open** button (or type `/hks` in chat) to launch the standalone Visual Settings UI with live 1:1 preview for tuning audio, Hitmarker, and HUD styles.

> **First-time tip**: Keep the default BF1 audio sources first to confirm hit and kill sounds work cleanly. Both the **Battlefield 4 Text Kill Feed** and **Mourningstar Hub BGM** are disabled by default—enable them whenever you want.

---

## Features and Common Settings

| What you want to adjust | Settings group | Notes |
| --- | --- | --- |
| Visual settings & 1:1 live preview | Standalone Visual Settings UI | Click the top **Open** button in DMF Mod Options or type `/hks` in chat for live preview, 5 style presets, and fullscreen calibration |
| Master toggle, killstreak & HUD layer | General Settings | Controls the master switch, independent killstreak counters, reset window (`1.0–3.0s`), streak cap (`10–30`), and 4 live **HUD Overlay Layer** tiers to stay above other HUDs/mods |
| BF4 text kill feed & score tally | Battlefield 4-style Text Kill Feed | Off by default; runs standalone (no killstreak needed), with cascade direction, kill-line transform mode, weapon/victim toggles, and layout |
| Ranged & melee hit sounds | Hit Sound Settings | Independent selectors for normal/weakspot and melee normal/weakspot hits, sharing hit volume and adjustable cooldown (`20–100 ms`, default `35 ms`) |
| Normal, headshot, Elite/Special & Boss kill sounds | Kill Sound Settings | Separate normal/headshot sources and volumes, melee kill toggle, independent Elite & Special kill sound sources with per-tier variant policies (Auto / Normal Only / Headshot Only), dedicated BFV vehicle-destroyed Boss kill sound when killstreak sounds are inactive (Boss on by default, follows kill volume), and CF / Valorant killstreak announcements |
| Original game hit/kill sounds | Hit / Kill Sound Settings | Independently keep or mute Darktide's built-in hit and kill sounds |
| DoT, companion & target filters | Matching Sound / Icon / BF4 groups | Separate controls for damage-over-time, companions (Cyber-Mastiff / Servo-Skull including flame DoT), and eligible enemy tiers |
| BFV / BF1 / CF / Valorant icons | Kill Icon Settings | Switch icon style and tune opacity, size, position, colors, duration, and visual effects |
| Custom crosshair hitmarker | Custom Hitmarker Settings | Off by default; cleanly replaces Darktide's native hit indicator with 3 styles, 3 animation modes, `0.5–3.0x` scaling, crosshair tracking, and 9 customizable hit/kill colors |
| Battlefield-style custom HUD fonts | Custom Font Settings | Independently switch BF4 Feed, BF5 Center Text, and BF1 Banner between BF4 Tactical (`Rajdhani`), BF5/BF1 Geometric (`Jost`), CJK fallback (`Glow Sans` / game native), or `UserFonts/` custom `.slug` fonts |
| Mourningstar hub BGM | Custom Mourningstar BGM | Off by default; plays only in the regular Mourningstar hub (`hub`) |
| Your own hit/kill sounds | Sound source dropdowns | Choose **Custom Audio Pack** and place WAV files and playlists in `UserAudio/` |

Hit sounds, kill sounds, kill icons, and the BF4 text feed can all be toggled independently, and every setting includes a detailed bilingual description/tooltip in both the standalone Visual Settings UI and standard DMF Mod Options. Ranged and melee hits share one global hit cooldown (default `35 ms`, configurable from `20–100 ms` to fit rapid-fire weapons like Recon Lasguns). Choosing Custom Audio Pack does not bypass target, DoT, companion, melee, or volume settings.

---

## Kill Icons and HUD Feedback

### Battlefield V (BFV) Kill Icons and Text Kill Feedback

Recreates Battlefield V's horizontal kill-icon queue and centered 3-tier score feedback with `512×512` fringe-free Lanczos-3 HD textures (V-notch normal skull, lightning-crack headshot skull, and a dedicated 12-tooth destroy-vehicle gear icon for Boss / Monster / Captain kills).

- **High-impact kinetics & adaptive queue**: 10 main slots + 8 leaving-transition slots + 4 detached shockwave slots, powered by an adaptive staggered multi-kill queue (`0ms` first-kill response, `0.095s → 0.035s` dynamic cadence during horde bursts, priority protection for `Boss > Special > Elite > Normal` with headshot tie-break). Features translucent high-scale entry slams (`0.15 → 1.0` scale-coupled opacity + peak micro-hold), headshot (`1.12x`) and Boss (`1.16x` + `45°` spin settle) two-stage micro-rebound, a **settle-triggered single-ring morphing shockwave** (outer-radius-locked bold/thin alpha-preserving cross-fade expanding to `4.15x`, finishing cleanly in place via the detached ripple pool on eviction or handoff), staggered fade-out waves with seamless handoff on new kills, and `54%` max-row-width dynamic spacing compression.
- **Centered 3-tier BFV text kill feedback (on by default, independently toggleable)**: Automatically anchors below the BFV kill icons following their position, scale, opacity, duration, and target filters with screen-edge safety clamping, styled in authentic BFV crisp white with drop shadows:
  1. **Kill main line**: Displays `Victim [Kill Method] +Score` (reusing exact all-class weapon/blitz/ability/DoT/companion attribution; Normal `+100`, Elite `+200`, Special `+250`, Boss `+500`) with horde-adaptive fast-switching.
  2. **Rolling total score**: Large thousand-separated total with smooth rolling catch-up and graceful idle fade-out.
  3. **Bonus lines stack (up to 3 rows)**: Includes **Headshot (`+50`)**, an independent `5.0s` **multi-kill streak bonus** (Double / Triple / Quad / Five / Multi Kill), and an optional **Enemy Hit Score** (`ENEMY HIT +N` scaled by `% max HP` dealt across both non-lethal hits and killing blows, with per-unit credit capping and overkill subtraction so each enemy sums cleanly to `+100` plus a fractional remainder accumulator so light hits on high-HP Bosses never round away; pins at row 1 while firing, drops into the fading stack after `1.5s`, and is fully decoupled from hit-sound toggles).
- **Customization**: Icon Color Mode (Classic / Enemy Tier), Icon Queue Direction (Right to Left default / Left to Right BFV original), opacity, separate Normal/Headshot/Elite/Special/Boss RGB sliders, Boss gear toggle, horizontal/vertical position, icon scale (`0.5–2.0x`), display duration (`1.0–3.0s`), plus BFV text kill feedback toggle, enemy hit score toggle, and text size (`50%–150%`).

### Battlefield 1 (BF1) Kill Icons and Dual-Box Kill Banner

Recreates Battlefield 1's iconic lower-center dual-box kill banner with three `256×256` luminance-normalized pure-white Lanczos-3 textures (classic skull & crossbones, cracked headshot skull, and an 8-tooth rotating Boss gear) for lossless custom RGB tinting.

- **Dual-box banner & all-class kill attribution**: A darker square icon box on the left (with a side status accent bar) pairs seamlessly with a dynamically sized info box on the right displaying the localized victim name, kill method, and right-hand value (defaults to BF1 classic kill score; switchable to target max health, killing blow damage, or hidden). Kill attribution routes by exact `damage_profile` across melee/ranged weapons, weapon-specific explosions (Rumbler, Bolters, Plasma, Force Staffs, Power Mauls, etc.), all classes' blitzes and combat abilities (resolved via native `ArchetypeTalents` localization), DoT types (Bleed/Burn/Soulblaze/Toxin/Electrocution/Corruption/Holy), environmental barrels, and Cyber-Mastiff/Servo-Skull companions.
- **Authentic BF1 kinetics & horde-safe priority queue**: Recreates Battlefield 1's signature **vertical center-outward unfold** (`0.13s` `EaseOutQuart`) and **vertical center-inward collapse** (`0.20s`, with font sizes and row spacing compressing into the centerline alongside the card without overflowing, plus smooth mid-exit reopen on chained kills). Right after opening (and on multi-kill refreshes), a **unified 45° left-to-right light sweep** glides cleanly across the entire card—emblem, divider, victim name, weapon, and score—analytically clipped to the card edges at a true 45° angle regardless of banner width and pixel-locked to 3 silhouette-masked emblem sheen atlases with adaptive contrast for pure-white/gold/custom colors (transparent `icon_only` mode automatically shows emblem-silhouette sheen only). Includes headshot two-stage slam with warm-white glow, Boss 8-tooth gear vertical unfold followed by `45°` spin settle and `1.35x` extended hold, plus a cap-4 priority short queue (`Boss > Special > Elite > Headshot > Normal`) that merges rapid low-tier horde kills into an `xN` badge while supporting urgent preemption (`0.08s`) and Boss hold protection (`0.65s`).
- **Customization**: Full Kill Banner / Icon Box Only modes, victim color mode (Classic BF1 Red or enemy tier), Icon Color Mode (Classic / Enemy Tier), Boss gear toggle, banner background opacity, Normal/Headshot/Elite/Special/Boss RGB sliders, plus BFV-aligned opacity, horizontal/vertical position, size (`0.5–2.0x`), and display duration (`1.0–4.5s`).

### Battlefield 4 (BF4)-Style Text Kill Feed and Score Tally

Enable directly under **Battlefield 4-style Text Kill Feed**—**no killstreak switch, sound switch, or icon switch is required**. Recreates Battlefield 4's borderless top-down cascading feed, two-stage terminal typewriter transform, and large frost-white cumulative score tally.

- **Top-down cascade (default)**: Newest kills appear at the top anchor, same-batch bonuses (Headshot Bonus, Multi Kill) cascade underneath, and older batches smoothly slide downward with positional depth fade (`3.5–5.8` lines). On idle expiry, rows peel off bottom-up with staggered timing; a `Bottom-Up` direction option is also available.
- **Authentic two-stage typewriter transform (default)**: Kill main lines type out the event confirmation first (e.g., `SPECIAL KILLED 250`, with Elite in gold and Special in neon purple matching the default Hitmarker palette; held for `0.60s`), rapidly backspace-erase over `0.08s`, and then continuously type left-to-right into cool frost-white `[Weapon / Kill Method]` + bright BF4 red `Victim Name` (`~0.22s`, while the right-hand score stays rock solid). Also supports typewriter-enabled `Direct` and `Classic` modes plus independent weapon/victim toggles, sharing BF1's exact all-class blitz/ability/weapon-explosion/DoT/companion attribution.
- **No-plus-sign scores & optional multikill bonus**: Single-row and cumulative values remain authentic plain integers without `+` (Normal `100`, Elite `200`, Special `250`, Boss `500`, Headshot Bonus `50`). Turning on **Independent Killstreak Counters** appends `MULTI KILL` rows; turning it off keeps the base kill feed, weapon/victim details, and headshot bonuses running normally. The tally features a subtle cyan glow, two-stage elastic punch (`1.0 → 1.24 → 1.0`), dynamic horizontal clearance, and synchronized exit with the final row.
- **Note**: Displayed points are HUD-only and do not alter official mission rewards or results. If the game's own combat feed is enabled, duplicate notifications may appear.

### CrossFire (CF) Killstreak Announcements and Icons

Turn on **Enable Independent Killstreak Counters** under **General Settings**. In **Kill Sound Settings**, set **Killstreak Sound Style** to `CF` (with kill sounds enabled) and pick **Male** or **Female** under **CF Kill Voice**. For CF icons, set **Kill Icon Style** to `CF` under **Kill Icon Settings**. Sounds and icons can be mixed freely (e.g. CF announcements + BFV/BF1 icons).

- **Male & Female voices**: Male plays kills 1–9 sequentially and repeats kill 9 from kill 10 onward; Female plays kills 1–8 and repeats its normal first-kill clip from kill 9 onward. Switching voices carries over the current streak count.
- **Headshots & Bosses**: A first-kill headshot plays the selected voice's dedicated headshot clip (falling back to normal kill 1 if missing or if "Use Normal Sound for Headshots" is enabled). Boss kills play the Boss clip without interrupting the ordinary streak count.
- **Icons & limits**: Displays kill 1–6 icons (plus gold headshot on first-kill headshots), repeating the highest tier beyond that. Streak limit defaults to `13` (`10–30`) and reset window defaults to `2.0s` (`1.0–3.0s`). Active CF announcements take priority over ordinary kill sound sources, including Custom Audio Pack.

### Valorant Killstreak Sounds and HUD

Turn on **Enable Independent Killstreak Counters** under **General Settings**, set **Killstreak Sound Style** to `Valorant` in **Kill Sound Settings**, and/or set **Kill Icon Style** to `Valorant` in **Kill Icon Settings**.

- **Audio & HUD**: Includes kill 1–5 sounds, first-kill appearance audio, streak transitions, and an independently toggleable UI accompaniment layer. Past kill 5, resources repeat kill 5 while the counter continues to the general `cf_killstreak_max` limit; Boss kills count normally.
- **Visual options**: Classic Skull and Standard X-Wing emblem styles, tangent kill 1–5 arc segments, headshot particle toggle, plus opacity, size, and horizontal/vertical position sliders.

> **Independent counters**: BF4 multikills, CF sounds, CF icons, Valorant sounds, and Valorant icons each maintain separate counters and target filters—they do not need to stay synchronized.

### Custom Crosshair Hitmarker

Enable under **Custom Hitmarker Settings** to seamlessly replace Darktide's native crosshair hit indicator without disturbing the crosshair itself or third-party crosshair mods (turning it off or disabling the mod immediately restores the native indicator). Works completely independently of sound and kill-icon toggles.

- **3 Built-in HD Styles & 4 Distinct Shapes**: Includes **Tactical Modern (Default)**, **Battlefield 2042 Native**, and **Darktide Native Enhanced**, each shipped as `512×512` pure-white fill + dark outline dual-layer PNGs distinguishing **Normal Hit**, **Weakspot (Headshot) Hit**, **Normal Kill**, and **Headshot Kill**.
- **9 Customizable RGB Colors**:
  - **5 Hit Colors**: Normal Hit (vanilla white), Weakspot Hit (vanilla white, independently customizable), Critical Hit (vanilla orange), Armor Reduced (vanilla ice blue), and Blocked / Negated (vanilla deep blue, covering 0-damage carapace deflection, Bulwark shields, and Captain/Twin void shields), evaluated as `Blocked/Negated > Critical > Weakspot > Armor Reduced > Normal` with tiered high-priority lock windows (`0.08s` hits / `0.16s` kills / `0.22s` Boss kills).
  - **4 Enemy-Tier Kill Colors**: Normal Enemy (classic red), Elite Enemy (gold), Specialist Enemy (neon purple), and Boss Enemy (crimson magenta), all fully customizable via RGB sliders.
- **Tuning**: 3 animation modes (**Mechanical Spread (Default)** with 4-quadrant 45° radial kick, zero-rotation kill outward drift & echo wave, damage-scaled punch, blocked recoil, and rapid-fire cadence pulse; **Classic Scale**; **Static Fade**), `50%–300%` (`0.5–3.0x`) size scaling, opacity, display duration (`0.15–1.00s`), and live rendered crosshair tracking (`use_hud_scale = false`, reading `HudElementCrosshair`'s actual rendered offset so it stays locked to recoil/sway across all HUD scales, the Mourningstar hub, and third-person/dynamic crosshair mods).

---

## Supported Sound Sources

| Game source | Normal hit | Weakspot / Headshot hit | Normal kill | Headshot kill |
| --- | :---: | :---: | :---: | :---: |
| Battlefield 1 (default) | 5 variants | 5 variants | 1 | 1 |
| Battlefield 2042 | 24 variants | 13 variants | 6 variants | 13 variants |
| Battlefield 6 | 28 variants | 8 variants | 6 variants | 8 variants |
| Battlefield V | 12 variants | 5 variants | 1 | 10 variants |
| Call of Duty: Black Ops 4 (BO4) | 1 | 1 | 3 variants | 5 variants |
| Call of Duty: Black Ops 6 | 2 variants | 1 | 1 | 3 variants |
| Call of Duty: Black Ops 7 (BO7) | 3 variants | 3 variants | 3 variants | 1 |
| Call of Duty: Black Ops Classic (BO Classic) | 1 | Shared with normal hit | — | — |
| Call of Duty: Black Ops Cold War | 4 variants | 4 variants | 2 | 3 variants |
| Call of Duty: Vanguard | 13 variants | 4 variants | 3 | 2 variants |
| Call of Duty: MW 2019 | 1 | 1 | 1 | 1 |
| Call of Duty: MW 3 | 1 | 1 | 1 | 1 |
| Call of Duty: MW 4 | 1 | Shared with normal hit | 1 | 1 |
| The Finals | 6 variants | 17 variants | 2 variants | 1 |
| Overwatch | 1 | 1 | 2 variants | 1 |
| Call of Duty: Warzone | 2 variants | → normal | 1 | → normal |
| Call of Duty: Warzone 2 | 1 | → normal | 2 variants | → normal |
| Delta Force | 1 | → normal | 1 | 1 |
| Apex Legends | 8 variants | → normal | 1 | → normal |
| Custom Audio Pack (Custom) | Up to 20 | Up to 20 | Up to 20 | Up to 20 |

Notes: `→ normal` falls back to that source's normal pool for headshots; `—` marks an unavailable category. Multi-variant pools pick one clip at random. **BO4 / BO7 / BO Classic** work for both ranged and melee hits; **BO4 / BO7** also support normal and headshot kills.

---

## Custom Hit and Kill Sounds (UserAudio)

**No Lua editing is needed.** Replace a default WAV for a quick setup, or edit a playlist to randomize multiple clips (plain-text guides are also bundled in `UserAudio/README_Custom_Audio.txt`). All paths below are relative to `Hit_Kill_Sounds/`:

```text
UserAudio/
├─ README_自定义音频.txt      Chinese plain-text guide (v1.6.4)
├─ README_Custom_Audio.txt  English plain-text guide (v1.6.4)
├─ BGM/
│  └─ tracks.txt            BGM playlist (comments only by default)
├─ Hit/
│  ├─ Normal.wav            Default normal hit (built-in BFV copy)
│  ├─ Headshot.wav          Default weakspot hit (built-in BFV copy)
│  ├─ normal/               Optional extra normal hit WAVs
│  ├─ headshot/             Optional extra weakspot hit WAVs
│  └─ playlist.txt          Hit playlist
└─ Kill/
   ├─ Normal.wav            Default normal kill (built-in BFV copy)
   ├─ Headshot.wav          Default headshot kill (built-in BFV copy)
   ├─ normal/               Optional extra normal kill WAVs
   ├─ headshot/             Optional extra headshot kill WAVs
   └─ playlist.txt          Kill playlist
```

### Method 1: Replace a Default WAV (Recommended for Beginners)

1. **Fully exit the game** and back up the original `Normal.wav` / `Headshot.wav`.
2. Export your sound as a real **WAV** file (PCM 16-bit, 48 kHz, mono or stereo recommended; renaming an MP3 to `.wav` does not convert it).
3. Overwrite the matching file under `UserAudio/Hit/` or `UserAudio/Kill/`, keeping the filename and location unchanged (default playlists are already configured).
4. Start the game and choose **Custom Audio Pack** in any of the 6 audio source dropdowns, verifying switches and volume.

> Enable **View → Show → File name extensions** in Windows Explorer to avoid double extensions such as `Normal.wav.wav` or `playlist.txt.txt`.

### Method 2: Add Multiple Randomized Sounds via Playlist

Place WAV files inside `UserAudio`, then edit `UserAudio/Hit/playlist.txt` or `UserAudio/Kill/playlist.txt` in Notepad using `category|relative path from UserAudio` (category must be `normal` or `headshot`; folder names do not determine category):

```text
# Hit playlist example: UserAudio/Hit/playlist.txt
normal|Hit/Normal.wav
normal|Hit/normal/metal_01.wav
headshot|Hit/Headshot.wav
headshot|Hit/headshot/headshot_soft.wav
```

```text
# Kill playlist example: UserAudio/Kill/playlist.txt
normal|Kill/Normal.wav
normal|Kill/normal/kill_01.wav
headshot|Kill/Headshot.wav
headshot|Kill/headshot/headshot_01.wav
```

| Common task | How to do it |
| --- | --- |
| Add a sound | Place a real WAV inside `UserAudio` and append a `normal\|...` or `headshot\|...` line |
| Temporarily disable | Prefix the whole line with `#` (e.g. `# normal\|Hit/Normal.wav`) |
| Delete permanently | Remove or comment out the playlist line first, then delete the audio file |

### Playlist Rules and Fallback

- Save playlists as **UTF-8 plain text** (BOM allowed). Blank lines and whole-line `#` comments are ignored; inline comments are not supported; max file size is 64 KiB.
- Use `/` without quotes. Only paths relative to `UserAudio` are accepted—absolute paths, drive letters, `..`, wildcards, and symlinks/junctions are rejected.
- Each SFX category loads up to the first **20 valid paths**, deduplicated case-insensitively (duplicates do not increase probability).
- **Fallback chain**: Empty Custom weakspot/headshot pool → Custom normal pool of the same type → built-in BFV pool (hit and kill pools never mix, and Custom fallback never adds BFV's extra headshot tail).
- After editing playlists or adding new audio files, click **Rescan UserAudio** inside the Visual Settings UI (`/hks` → **Hub BGM & Custom Audio**) to hot-reload immediately, or fully exit and restart the game (exiting first is still recommended when overwriting existing WAV files).

---

## Custom HUD Fonts (UserFonts)

Starting in `v1.6.3`, the mod bundles Battlefield-inspired GPU vector `.slug` fonts that work out of the box and apply strictly to this mod's **BF4 Score Feed**, **BF5 Center Text**, and **BF1 Kill Banner**—never modifying vanilla Darktide UI or other mods' text. The `/hks` Visual Settings UI itself stays in Darktide's native font for crisp readability.

- **Built-in Open-Source Font Sets (SIL OFL 1.1)**:
  - **BF4 Tactical**: `Rajdhani` (`SemiBold` + `Bold` dual-weight) paired with `Glow Sans SC Condensed` CJK fallback.
  - **BF5 / BF1 Geometric**: `Jost` (`SemiBold` + `Medium` dual-weight) paired with `Glow Sans SC Normal` CJK fallback.
  - **4-Layer Zero-Missing-Glyph Fallback**: Latin/digits primary → stylized CJK subset → Darktide's active locale native fallback → `darktide_custom_regular` (automatically rebuilt on language switches), preventing missing-glyph boxes across EN, ZH, CJK, Cyrillic, and special symbols.
- **Drop-In Custom `.slug` Fonts (Advanced, see `UserFonts/README.txt`)**:
  1. Compile your `.ttf`/`.otf` into `.slug` using the official Slug toolchain (`slugfont.exe`; raw `.ttf`/`.otf` files cannot be loaded directly).
  2. Place compiled files in `Hit_Kill_Sounds/UserFonts/` named `custom_latin.slug` (primary) / `custom_cjk.slug` (optional CJK fallback), or declare them in `UserFonts/fonts.txt` using `latin|<file>.slug` / `cjk|<file>.slug`.
  3. Open `/hks` → **08 Custom Fonts**, pick **Custom (UserFonts)**, and click **Rescan UserFonts** to hot-preview on the bilingual test card (up to 16 distinct loaded user font aliases per game session; only relative `.slug` paths with valid headers are accepted—absolute paths, `..`, and symlinks/junctions are rejected).

---

## Mourningstar Hub BGM

Turn on the toggle under **Custom Mourningstar BGM** (off by default). Volume ranges from `0–100`, updates live without restarting the current track, and follows the game's master and music volume. BGM plays **only in the regular Mourningstar hub (`hub`)**—never in missions, menus, the Psykhanium, or `prologue_hub`.

- **Default tracks**: `UserAudio/BGM/tracks.txt` contains comments only by default, so the original six `audio/BGM/Lobby_BGM1.mp3`–`Lobby_BGM6.mp3` tracks play randomly.
- **Use your own MP3s**:
  1. Fully exit the game and place real MP3 files into `UserAudio/BGM/`.
  2. Edit `UserAudio/BGM/tracks.txt` with one path relative to `UserAudio` per line (no `normal|`/`headshot|` label):
     ```text
     # Relative to UserAudio
     BGM/My_Lobby_Track.mp3
     BGM/Another_Track.mp3
     ```
  3. Save as UTF-8, restart the game, and enable the BGM switch (no need to select Custom in any SFX dropdown). Loads up to 20 tracks and avoids immediate repeats.

| Playlist / runtime condition | Behavior |
| --- | --- |
| At least 1 valid custom MP3 | UserAudio playlist takes priority (not mixed with the default six) |
| Missing, empty, or all-invalid manifest | Falls back to the default six hub tracks |
| One custom track fails to start | Automatically tries another valid track in the playlist |
| Every custom track fails or playback unavailable | Restores official hub music automatically—never stays muted |

Leaving the hub, starting a mission, disabling BGM/master switches, or unloading the Mod smoothly fades out custom BGM and restores official music. To return to the default six tracks, clear or comment out `tracks.txt` and restart the game.

---

## Troubleshooting and Update Backups

| Problem | Check these first |
| --- | --- |
| Mod does not load or is missing in game (**most common**) | 1. **Double-nested folder after extracting**: Verify the exact path is `mods/Hit_Kill_Sounds/Hit_Kill_Sounds.mod`, **NOT** `mods/Hit_Kill_Sounds/Hit_Kill_Sounds/Hit_Kill_Sounds.mod` (same applies to `SimpleAudio` and `SimpleAssets`).<br>2. **`mod_load_order.txt` not saved to disk**: Windows 11's tabbed Notepad keeps unsaved drafts when you click `×` without writing the file! Always press **`Ctrl+S`** until the unsaved dot disappears, and check exact spelling/casing with no leading `--` comment.<br>3. **All mods stopped working after a Darktide update**: Game patches overwrite `bundle_database.data`—re-run DML's `toggle_darktide_mods.bat` in the game folder. |
| Edits to `mod_load_order.txt` / `playlist.txt` / `tracks.txt` / `fonts.txt` do nothing | **Windows 11 Notepad trap**: Closing the window via `×` only caches an unsaved session tab and leaves the file on disk untouched (reopening Notepad still shows your draft!). Always press **`Ctrl+S`** (or File → Save) until the tab dot disappears, then click the matching **Rescan** button in `/hks` or **fully exit and restart the game**; also verify UTF-8 encoding and hidden double extensions like `.wav.wav` / `.txt.txt`. |
| No hit or kill sounds | Check master/sound toggles, volume, target/DoT/companion/melee filters, and Darktide's in-game Master/SFX volume; confirm `SimpleAudio` (`v1.4.4+` recommended) is installed and listed **above** `Hit_Kill_Sounds` in `mod_load_order.txt` |
| High-ROF weapons (e.g. Recon Lasgun) skip hit sounds, or long-tail hit sounds feel busy | Tune **Hit Sound Cooldown (ms)** under Hit Sound Settings: default `35 ms` covers every Recon Lasgun shot (configurable down to `20 ms`); raise it to `60–100 ms` if long-tail hit clips overlap too much |
| Custom sounds like built-in audio | Invalid playlist entry, label, or real file format triggered BFV fallback (renaming a non-WAV file to `.wav` will fail)—check chat/log warnings, confirm `Ctrl+S` saved the playlist, and verify real WAV encoding |
| Custom kill sound or Elite/Special dedicated sound does not play as expected | **Killstreak Sound Style** (CF / Valorant) overrides regular and Elite/Special kill sources—set it back to `Off`; for Elite/Special sources, check the **Kill Sound Variant** setting (`Auto` / `Normal Kill Only` / `Headshot Kill Only`) beneath each selector; Boss Kill Sound still takes highest priority |
| No kill icons | Verify `SimpleAssets` (`v2.0.2+` recommended) is installed with no double-nested folder and listed above `Hit_Kill_Sounds`, then check the Kill Icon toggle and target filter |
| Custom Hitmarker not showing or still vanilla | Confirm the **Custom Hitmarker Settings** toggle is on, you are in a mission or Psykhanium (disabled in hub), and `SimpleAssets` is loaded (falls back to native until textures finish loading) |
| CF / Valorant killstreak features inactive | Enable **Independent Killstreak Counters** in General Settings, then check style and target filters |
| BF4 text feed does not appear | Check master toggle, BF4 text feed toggle, and BF4 target filter (**no killstreak required**; only Multi Kill rows use it) |
| Custom HUD font does not apply or stays vanilla | Verify `SimpleAssets` load order & version (`v2.0.2+`); for `UserFonts/`, ensure valid `slugfont.exe`-compiled `.slug` files (raw `.ttf`/`.otf` cannot load), no symlinks/junctions, and click **Rescan UserFonts** under `/hks` → **08 Custom Fonts** |
| Icons or text covered by game UI or other mods | Increase **HUD Overlay Layer** under General Settings (`380` / `520` / `960`); applies live without covering system menus |
| Cannot open the Visual Settings UI (`/hks`) | Ensure the mod is loaded and enabled in DMF, then click the top **Open** button inside DMF Mod Options → **Hit/Kill Sounds**, or type `/hks` in chat |
| Hub BGM plays old six tracks or official music | Confirm regular `hub` (not main menu, Psykhanium, or prologue hub), `tracks.txt` is saved via `Ctrl+S` with valid MP3 entries, and `SimpleAudio` is active; playback failures intentionally restore official music |

> **Attach logs when reporting bugs**: Please include the latest log file from `%APPDATA%\Fatshark\Darktide\console_logs\`, your `mod_load_order.txt`, and what triggered the issue.
>
> **Back up your personal assets before updating**: Fully exit the game and copy `UserAudio/` and `UserFonts/` outside the game directory before updating or using a mod manager, then copy them back afterward. Never store personal assets inside `scripts/`.

---

## Backend and Technical Notes

- **Dependencies**: Audio uses **SimpleAudio** (verified compatible with `v1.4.4`) and icons/custom `.slug` fonts use **SimpleAssets** (`v2.0.2+`). The legacy HTTP player remains only as an SFX compatibility fallback; release packages with SimpleAudio + SimpleAssets do not need `bin/`. Hub BGM always uses SimpleAudio.
- **Concurrency & queue**: HKS caps its own short-sound concurrency at 10 hit, 10 kill, and 20 total active voices (pending queue 16, max wait `0.12s`, up to 3 dispatches per frame, `0.02s` min interval) without limiting SimpleAudio globally or BGM.
- **v1.6.4 validation**: Audited and verified against Darktide `1.14.3` decompiled source plus `SimpleAudio 1.4.4` and `SimpleAssets 2.0.2`; all 23 Lua files pass `luacheck` with 0 errors and 0 warnings, alongside full 614-key bilingual localization/format-specifier verification and 153-setting default-value parity checks.

---

## Asset Sources and Acknowledgments

Built-in sounds and icons remain the property of their respective rights holders. The four default UserAudio WAVs are copies of built-in BFV sounds; no UserAudio BGM placeholder is bundled.

- **Battlefield sounds & BFV kill icons**: EA / DICE
- **Call of Duty sounds**: Activision
- **The Finals sounds**: Embark Studios
- **Overwatch sounds**: Blizzard Entertainment
- **BF1 kill icons/banner, BFV destroy-vehicle Boss icon/sound & Valorant icon/animation references**: [gd656killicon](https://github.com/MinecraftGD656/gd656killicon)
- **Multi-game hit & kill sounds**: Extracted from [Custom Hitmarker](https://mod.io/g/drg/m/custom-hitmarker)
- **CF killstreak concept**: Ported from EBuyToDeep_KillFeedBack
- **Built-in open-source fonts (SIL OFL 1.1, see `assets/fonts/LICENSES.txt`)**: `Rajdhani` (BF4 Tactical), `Jost` (BF5/BF1 Geometric), `Glow Sans SC` (CJK fallback layer)
- **Special thanks**:
  - **BiliBili UP EBuyToDeep** ([Profile](https://space.bilibili.com/1273948298)): For the original external audio player concept and killstreak inspiration that made this mod possible.
  - **deluxghost** ([Profile](https://space.bilibili.com/4712698)): For **SimpleAudio + SimpleAssets**, allowing this mod since v1.2 to remove external executable dependencies.
  - **BiliBili UP 博学橘耄** ([Profile](https://space.bilibili.com/321884781)): Special thanks for graciously granting permission to reference the BFV kill feedback animation and text kill feedback code from their Helldivers 2 mod [BFV Hit and Kill Feedback](https://www.nexusmods.com/helldivers2/mods/16927).

---

## Usage and Copyright

This Mod is provided for educational and personal use. Before replacing, sharing, or redistributing personal audio, verify that you hold the appropriate permissions—do not redistribute unauthorized commercial audio with the Mod.

---

## Changelog

### v1.6.4

- **Added `Call of Duty: MW 4` (CODMW4) Sound Pack & Full 48kHz Upgrade for `The Finals`**:
  - Added **Call of Duty: MW 4 (CODMW4)** 48kHz hit and normal/headshot kill sounds (bringing built-in game packs to 19).
  - Replaced the legacy 22kHz / duplicated **The Finals** clips with full 48kHz multi-variant core packs (6 normal hits + 17 headshot hits + 2 normal kills + 1 headshot kill) with trailing silence trimmed for faster voice release and seamless upgrade for existing users; hardened `/hks` audition fallback for packs with empty headshot pools.
- **Added Per-Tier Variant Policy for Elite / Special Dedicated Kill Sounds**:
  - Added independent **Elite Kill Sound Variant** and **Special Kill Sound Variant** options (`Auto (Normal / Headshot)`, `Normal Kill Only`, `Headshot Kill Only`) right beneath their source selectors. Headshot-only mode routes through Headshot Kill Volume and BFV's dual-layer headshot tail, and `/hks` audition buttons automatically preview the configured variant.
- **Added Battlefield V Kill Icon "Left to Right" Queue Direction Option**:
  - Added **Icon Queue Direction** under BFV icon settings (`Right to Left (Default)` / `Left to Right (BFV Original)`), cleanly mirroring centered queue layout, entry slide-in, overflow slide-out, and fade-wave order with instant live preview in `/hks`.
- **Expanded Short-SFX Concurrency to 10+10 & Added Adjustable Hit Sound Cooldown**:
  - Raised active voice limits from 5 hit / 5 kill / 10 total to **10 hit / 10 kill / 20 total** (`MAX_PENDING_QUEUE = 16`, `MAX_DISPATCH_PER_UPDATE = 3`, `MIN_DISPATCH_INTERVAL = 0.02s`).
  - Added a **Hit Sound Cooldown (ms)** slider (`20–100 ms`, step `5 ms`, default `35 ms`) so high-ROF weapons such as Recon Lasguns trigger hit audio on every shot while staying bounded for `SimpleAudio`'s event queue; verified full compatibility with Darktide `1.14.3`.

### v1.6.3

- **New Battlefield-Style Custom Slug HUD Fonts (Full Bilingual Support & Strict Isolation)**:
  - **Authentic open-source font sets (SIL OFL 1.1)**: Uses `SimpleAssets.load_font` GPU vector `.slug` rendering to bundle **BF4 Tactical** (`Rajdhani SemiBold` + `Bold` dual-weight paired with `Glow Sans Condensed` CJK) and **BF5 / BF1 Geometric** (`Jost SemiBold` + `Medium` dual-weight paired with `Glow Sans Normal` CJK), complete with tailored character spacing and optical size compensation across **BF4 Score Feed**, **BF5 Center Text**, and **BF1 Kill Banner**.
  - **4-layer fallback chain & zero global footprint**: Registers strictly mod-scoped logical font aliases (never replacing global game fonts) and appends Darktide's active locale CJK fallback + `darktide_custom_regular` (hooking `UIFontManager._setup_font_definitions` for seamless language switches) so rare glyphs and all locales never show missing boxes; updated BF4/BF1 text-measurement cache keys to include `font_type` and `character_spacing`.
  - **`/hks` Category 08 "Custom Fonts" & live preview card**: Keeps `/hks` panel chrome crisp in Darktide's native font while displaying a dedicated bilingual custom-font sample card + score digits in the center stage with instant BF4 / BF5 / BF1 target switching, plus `UserFonts/` hot-rescan support (with Windows FFI reparse-point & `.slug` header validation) for drop-in user `.slug` fonts.
- **New HUD Overlay Layer Control, Visual Polish & BF5 Text Fade Fix**:
  - Added a live **HUD Overlay Layer** option under General Settings (`Default` / `Above Game HUD (380)` / `Above Overlays & Mods (520)` / `HUD Topmost (960)`) so players can keep this mod's icons, text feeds, and hitmarker above vanilla HUDs or third-party mod overlays in real time without covering menus or cutscene fades.
  - Unified Battlefield 4 score-feed Elite (gold) and Special (neon purple) colors with the default Hitmarker palette, and upgraded `/hks` audio audition buttons from `>` to Darktide's native speaker icon.
  - Fixed Battlefield V center text (score tally, bonuses, hit holds) being prematurely wiped `0.5s` after icons finished fading out due to a stale `_last_kill_time` trigger.
- **Custom Hitmarker Reliability & `/hks` Preview Teardown Fixes**:
  - Fixed Custom Hitmarker potentially stopping after opening/closing `/hks`: added `Managers.ui:view_active`-backed preview self-healing, ensured `Preview.start()` loads HUD classes before taking preview snapshots, and hardened `Preview.stop()` / `on_exit()` / `destroy()` with `pcall` and idempotent cleanup.
  - Elevated live Hitmarker `draw_layer` above `HudElementCrosshair` (`355 > 351`), added async texture load timeout/retry with `UrlLoaderManager` failed-cache eviction, and aligned hit-event mapping with vanilla `HudElementCrosshair.hit_indicator` (including zero-damage deaths, toughness absorption/breaks, and golden health hits).
- **Full-Mod Latent Bug Audit & Stability Hardening (14 P1/P2 Fixes)**:
  - **Mid-mission re-enable HUD recovery**: `UIHud.init` now always registers all 6 HUD elements (idling cleanly while disabled) and `on_enabled` adds an idempotent live-HUD installer, fixing missing HUD elements when enabling the mod mid-mission after loading in disabled.
  - **Complete `UrlLoaderManager` texture lifecycle & partial-load retries**: Unified per-slot URL refcount tracking across BFV, BF1, CF, Valorant, and Hitmarker loaders—immediately unloading failed, stale, duplicate, and unused batch URLs so failures never stay sticky-cached, and releasing all held textures on `on_unload`; fixed Valorant partial-load retry gating to check full texture set readiness and added CF numbered texture gap fallback + cooldown retry.
  - **Per-report Custom Hitmarker suppression & Servo-Skull burn DoT attribution**: `push_hit` now returns an explicit acceptance boolean, and suppression binds per accepted report across `AttackReportManager` and `HudElementCrosshair.event_crosshair_hit_report` so unhandled native reports are never hidden; added per-unit Servo-Skull flame direct-hit → `burning` DoT tracking so companion kill toggles and Servo-Skull attribution cover flame DoT kills accurately.
  - **Security, UserFonts, BF5 tally, BGM, legacy HTTP & calibration polish**: Extended `UserAudio` / `UserFonts` reparse-point checks to cover parent directories (`mods/`, `Hit_Kill_Sounds/`) with fail-closed behavior when FFI is unavailable; fixed `replace_font` failure/retry state tracking and changed the 16-slot user font quota to count only actually loaded aliases; credited BF5 kill & bonus points immediately on acceptance so animation queue saturation never drops score; added `0.5s` async-stop polling to `/hks` BGM preview, debounced main-menu preview volume re-apply, and per-track unexpected-stop circuit breaking in Hub BGM; handled rejected Promises in the legacy HTTP player; and centralized preview context syncing so fullscreen calibration slider drags never switch away from the calibrated HUD.

### v1.6.2

- **New Standalone Visual Settings UI (with Live 1:1 Preview & Fullscreen Calibration)**:
  - **Clean, unobstructed access (no keybind required)**: Added a native DMF **Open** button (`type = "button"`) at the top of Mod Options that automatically closes the DMF options / system menu before opening the standalone Visual Settings UI so nothing covers the panel; also accessible via `/hks` in chat. Displays version & author info (`v1.6.2 | Author: m4a1_death-Dawn`) in the top bar while syncing every edit directly to DMF settings in real time with full standard DMF menu compatibility.
  - **7 organized categories, 4 kill-icon sub-tabs & 100% bilingual option descriptions**: Covers all 144 settings across General, Hit Sound, Kill Sound, Kill Icons (dedicated BF5 / BF1 / CF / Valorant sub-tabs), Custom Hitmarker, Battlefield 4 Text Feed, and Hub BGM / Custom Audio—complete with collapsible 12-color tactical presets + RGB sliders, a 2-column auditionable audio source picker modal, dependency banners, and **5 one-click style presets** (Battlefield V Classic / Battlefield 1 Banner / CrossFire Streak / Valorant Agent / Battlefield 4 Feed). Every single item across the Visual Settings UI (**112 / 112** inspector descriptions) and standard DMF Mod Options (**145 / 145** non-group tooltips) now carries unified, detailed English and Simplified Chinese explanations (`547` localization keys total).
  - **True 1:1 in-engine live preview**: Directly instantiates and drives the mod's 6 real HUD classes and real audio backend, matching each element's live scaling policy (`Hud.hud_scale()` for icons/feeds, screen scale locked cleanly to stage crosshair center for Hitmarker), with 6 hit + 6 kill simulator triggers, auto-loop demo, stage contrast modes, crosshair reference toggle, and **`F` fullscreen 1:1 position/scale calibration** (natively adaptive across 1080p / 2K / 4K / 21:9 ultrawide / 16:10 with native `render_target` list clipping).
  - **Full preview/gameplay state isolation**: Uses 5 isolated preview killstreak counters and `begin_preview` / `end_preview` snapshots across all 6 HUD/feed managers so opening `/hks` or simulating kills mid-mission never mutates live streaks or feedback; live attack reports are cleanly gated while preview is open, and native hit-indicator suppression now verifies live HUD visibility and non-preview state.
- **Custom Hitmarker Alignment Fix for Hub & Third-Person Mods**:
  - Fixed Custom Hitmarker drifting away from the rendered crosshair in the Mourningstar hub or when using third-person / dynamic crosshair mods (such as `Perspectives` or `DynamicCrosshair`): live gameplay now reads sibling `HudElementCrosshair`'s actual rendered screen offset (`_widget.offset` + `pivot` delta, falling back to `_crosshair_position_x/y`) instead of independently re-invoking `Crosshair.position`, while preview mode stays locked accurately to the preview crosshair center `(0, 0)`.
- **UserAudio Hot Rescan, Hub BGM Audition & Security Hardening**:
  - Added **Audition / Stop Hub BGM** (cleanly suspends/resumes automatic hub BGM with guaranteed official `music_zone` restoration and live volume adjustment) and **Rescan UserAudio** (refreshes both audition pools and the active Mourningstar hub BGM playlist immediately) in the Hub BGM & Custom Audio tab.
  - Hardened `UserAudio` path validation with Windows FFI reparse-point detection (`GetFileAttributesW`), strictly rejecting symlinks and NTFS junctions at `UserAudio`, manifest paths, and audio entries.

### v1.6.1

- **Full Custom Enemy-Tier Icon Coloring for Battlefield V (BF5) & Battlefield 1 (BF1)**:
  - Added independent **Icon Color Mode** (`Classic` default / `Enemy Tier`) plus customizable **Elite RGB** (default gold `255, 210, 55`) and **Special RGB** (default neon purple `220, 70, 255`, aligned with Custom Hitmarker defaults) sliders to both `icon_settings_bf5` and `icon_settings_bf1`.
  - **Orthogonal dual-channel feedback**: In `Enemy Tier` mode, texture silhouettes continue to distinguish Normal / Headshot / Boss kills while icon colors (including BF5 settle shockwaves, BF1 accent bars / sweep tint / headshot value flash) follow custom Normal / Elite / Special / Boss RGB values (BF1's default white Boss color automatically falls back to crimson in Enemy Tier mode to stand apart from normal enemies).
  - Upgraded BF5's kill queue priority (`Boss > Special > Elite > Normal`, headshot tie-break) with subtle tier scale emphasis in Enemy Tier mode so Specialist and Elite icons stay protected during horde bursts.
- **Independent Elite & Special Kill Sound Sources (when Killstreak Sound is Off)**:
  - Added **Elite Kill Sound Source** and **Special Kill Sound Source** dropdowns under **Kill Sound Settings** (default `Follow Default Kill Sound`, supporting all built-in game sources and `Custom` with automatic headshot/normal variant selection while keeping Boss Kill Sound at top priority).
  - Refined `AudioBackend` dispatch priority to `BOSS > SPECIAL_KILL > ELITE_KILL > HEADSHOT_KILL / Streak > KILL > Hit` (with BFV's headshot tail inheriting the kill's priority), protecting high-value kill cues from being crowded out by horde fodder kills in the same burst.
- **Darktide 1.14.2 Weapon & Blitz Attribution Fixes**:
  - Fixed Hive Scum Chem Grenade gas death explosions (`toxin_death_explosion` -> `primer_explosion` / `primer_explosion_close`) being misattributed to the equipped ranged weapon (e.g. Needle Pistol): resolution now verifies actual loadout (`broker_tox_grenade` vs `needlepistol_p1_m1`) and tracks local throw / special-ammo activity windows.
  - Fixed cross-class misattribution on shared canister impacts (`fire_grenade_impact`, `frag_grenade_impact`, `adamant_grenade_impact`, etc.) and shared multi-source profiles (`chain_lightning_killing_blow`, `shock_grenade_stun_interval`, `psyker_heavy_swings_shock`, `plasma_overheat`, `ogryn_charge_finish`, `default_grenade`, Mortis Hordes buff explosions); added 8 Darktide 1.14.2 Expedition explosion profiles and fixed `primer_stun` DoT labeling as Electrocution.
- **Audio Muting, Hit Filtering, HUD & Backend Stability Fixes**:
  - Fixed `enabled = false` / disabled mod leaving native game hit/kill Wwise sounds muted; aligned hit-sound exclusions with kill/hitmarker paths (excluding self/friendly damage, destructible props, and scripted-death bosses); moved 6 kill-only native Wwise events to the kill mute group and excluded enemy large-caliber bullet surface impacts (`play_bullet_hits_gen_minion`).
  - Guarded Custom Hitmarker `is_ready_for_override()` on mounted HUD instances and overrode `set_visible(false)` across Custom Hitmarker, BF5, and BF1 HUDs to prevent frozen/stale animations from replaying after death, menus, overlays, or cutscenes.
  - Fixed BF5 `ENEMY HIT` freeze causing lower bonus rows to jump/overlap, replaced ineffective weak-key `_unit_hit_credits` tracking with bounded/pruned storage, added pre-kill damage observation to fix official multiplayer BF5 overkill clamping, and fixed CF first-kill slam vertical jumping.
  - Switched `UIHud.init` hook to shallow-copy `elements` (never mutating Darktide's cached HUD element tables or injecting into `spectator_hud`); fixed BF1 texture reload storm & partial-load deadlock, Valorant load deadlock & `is_ok` checks, and legacy HTTP loader guards; hardened Mourningstar Hub BGM against premature `UserAudio` blacklisting during `SimpleAudio` startup, silent stream drops (`is_file_playing` polling), and state-transition track handoffs; synced `bf4_feed_counter` resets, DMF disabled guards, dynamic `AudioBackend` legacy detection & `replace_group` order, `ScoreFeed` idle short-circuiting, and bilingual localization for all BGM / UserAudio warnings.

### v1.6.0

- **New Custom Crosshair Hitmarker**:
  - **Lossless native replacement**: Opt-in under **Custom Hitmarker Settings** (off by default); hooks `HudElementCrosshair.hit_indicator` to cleanly suppress Darktide's native hit indicator without disturbing crosshairs or third-party crosshair mods, automatically falling back to native whenever textures are not yet ready or the toggle is turned off.
  - **3 built-in `512×512` dual-layer styles & 4 distinct shapes**: Ships with **Tactical Modern (Default)**, **Battlefield 2042 Native**, and **Darktide Native Enhanced**, rendered via pure-white fill + dark-outline dual passes with distinct shapes for **Normal Hit**, **Weakspot (Headshot) Hit**, **Normal Kill**, and **Headshot Kill**; default **Mechanical Spread** mode uses 9-pass zero-rotation 4-quadrant UV 45° radial recoil (razor-sharp constant stroke weight with faster high-stiffness kill springs), kill outward drift + decoupled translucent echo wave, damage-scaled impact weight, subtle crit/kill micro-shake, inward clamp + horizontal recoil on blocked hits, and continuous rapid-fire cadence pulse (zero scale creep or release-fade pop), plus **Classic Scale** and **Static Fade** modes.
  - **9 customizable RGB colors & tiered priority lock**:
    - 5 hit colors: Normal (vanilla white), Weakspot (vanilla white, independently customizable), Critical (vanilla orange), Armor Reduced (vanilla ice blue), and Blocked / Negated (vanilla deep blue, covering 0-damage carapace deflection, Bulwark shields, and Captain/Twin void shields via `toughness_absorbed`), evaluated as `Blocked/Negated > Critical > Weakspot > Armor Reduced > Normal` with native push & scripted-death parity.
    - 4 enemy-tier kill colors: Normal (classic red), Elite (gold), Specialist (neon purple), and Boss (crimson magenta), protected by tiered high-priority lock windows (`0.08s` hits / `0.16s` kills / `0.22s` Boss kills).
  - **Full tuning, recoil tracking & edge-case hardening**: Supports `50%–300%` (`0.5–3.0x`) size scaling, opacity, display duration (`0.15–1.00s`), and live crosshair tracking (`use_hud_scale = false` + guarded `Crosshair.position`, staying locked to recoil/sway at any HUD scale); hardened with DMF enable/disable state syncing, instant state reset on live animation-mode switches, atomic texture cache commits, and clock-safe retry cooldowns.
- **New Battlefield V Vehicle-Destroyed Boss Kill Sound**:
  - Added an independent **BFV Boss Kill Sound (Vehicle Destroy)** toggle under **Kill Sound Settings** (on by default): whenever no CF / Valorant killstreak sound is active, killing a Boss (normal or headshot) plays only Battlefield V's vehicle-destroyed sound (`KillSounds/BFV/killsound_bfv_boss.wav`) at top `BOSS` audio priority, following your existing Kill Sound Volume setting.

### v1.5.10

- **English client startup error & full localization hotfix**:
  - **Fixed unescaped `%` startup error**: Escaped `%` in `bf5_hit_score_enabled.en` (`(% HP)` → `(%% HP)`) in `Hit_Kill_Sounds_localization.lua`, fixing the `[ERROR] (localize) "Enable Enemy Hit Score (% HP)": invalid option '% H' to 'format'` error on English clients since v1.5.8.
  - **Proper DMF dropdown localization (eliminates `<...>` double-wrapping)**: Updated all dropdown definitions in `Hit_Kill_Sounds_data.lua` to pass localization keys directly to DMF (with per-dropdown shallow copies via `copy_options` to isolate DMF's in-place option localization) and added `duration_1_0s`–`duration_4_5s` keys so options no longer get double-localized or wrapped in `<...>`.
  - **Localized runtime chat/warning notices & safe printf formatting**: Replaced hardcoded Chinese chat/warning messages in `Hit_Kill_Sounds_assets_backend.lua`, `Hit_Kill_Sounds_audio_backend.lua`, and `Hit_Kill_Sounds_events.lua` with bilingual localization entries; hardened `HKS:echo` / `HKS:info` / `HKS:warning` calls (including `warn_once` in `Hit_Kill_Sounds_bgm.lua`) with `"%s"` format guards so custom BGM paths containing `%` cannot trigger `string.format` errors.
  - **English copy polish**: Added `(0 = Bottom)` to `bf4_feed_vertical_position.en`, clarified `lobby_bgm_enabled_tooltip.en` (`6 built-in tracks`), unified English `Battlefield V` / `BFV` naming, and updated `kill_icon_enabled` to note both CF and Valorant styles.
- **Multiplayer nil-unit kill report fix**:
  - Fixed `is_kill_feedback_target_excluded` in `Hit_Kill_Sounds_events.lua` unconditionally excluding reports whenever `breed_or_nil == nil`: on official multiplayer servers, `AttackReportManager._process_attack_result` nulls `attacked_unit` in `rpc_add_attack_result` once a killed minion is despawned or handed to `death_manager`. Exclusion now only applies when `attacked_unit ~= nil` has no breed (e.g. destructible props), while nil-unit enemy kill reports pass through cleanly to kill sounds, icons, and feeds.

### v1.5.9

- **Darktide 1.14.0 major update compatibility (backward-compatible with earlier patches)**:
  - **New Dauntless class abilities & Holy DoT support**: Added exact kill attribution in `Hit_Kill_Sounds_events.lua` for Dauntless blitzes (`holy_grenade_explosion`, `holy_grenade_explosion_close`, `dauntless_whip`, `dauntless_whip_flay`, `dauntless_whip_electrocution`) and combat abilities (`hordes_dauntless_banner_ogryn_instakill`, `dauntless_buff_drone`, `hordes_buff_dauntless_prayer_explodes_on_expire`), and registered `dauntless_whip_electrocution` as an electrocution DoT; added nil-guarded Holy DoT (`damage_types.holy` / `dauntless_holy_damage`) detection and localization (`bf1_weapon_dot_holy`: `Holy` / `神圣`); hardened `get_ability_display_name_map()` to skip `is_dummy_ability` entries and deterministically prioritize base talents over `_upgraded`/`_improved` variants.
  - **New weapon direct-hit DoT misclassification fixes**: Added all four Flamer Pistol direct-hit profiles (`default_flamer_pistol_assault*`) and the Combat Sword & Shield perfect-block proc (`dauntless_holy_stun`) to `NON_DOT_DAMAGE_PROFILES` so disabling DoT hit sounds never suppresses direct hits; mapped `dauntless_holy_stun` to `slot_primary` for accurate weapon kill attribution.
  - **Native Wwise hit-muting fixes**: Added `play_indicator_perfect_block` to `NON_HIT_WWISE_FAMILIES` so muting native hit sounds no longer mutes the perfect-block audio cue; added `play_crossbow_p1_impact_special` and `play_ability_dauntless_whip_impact` exact events plus previously unmuted hit families (`play_crowbar_hit`, `play_saw_hit`, `play_psyker_throwing_knife_hit`, `play_combat_weapon_shovel_hit`, `play_shovel_ogryn_hit`).
- **High-fire-rate weapon hit-sound voice stealing fix**: Fixed `Hit_Kill_Sounds_audio_backend.lua` dropping same-priority hits whenever the 5-voice hit cap was saturated by trailing tails (causing rapid-tick weapons such as the Melta Gun to play the first few hits and go temporarily silent). Active voice eviction now smoothly fades out (`25ms`) the oldest voice within the group (`hit` prefers lower/equal priority oldest and falls back to oldest hit voice; `kill` allows lower/equal priority replacement while protecting Boss/headshot/streak voices from normal kills), and a full pending queue now replaces the oldest same-priority entry instead of dropping the newest hit.
- **Stability & Boss detection consistency**:
  - Added `filter_supported_visibility_groups()` to the `UIHud.init` hook in `Hit_Kill_Sounds.lua` so registered HUD elements only reference visibility groups present in the active game mode, preventing `UIHud._verify_elements` crashes on future group changes.
  - Unified Boss detection across `Hit_Kill_Sounds_events.lua` (target filtering, BFV/BF1, and CF Boss routing) and `Hit_Kill_Sounds_score_feed.lua` (BF4 feed) to include `tags.cultist_captain` and `tags.lord`; hardened `resolve_victim_name` to handle table-form `breed.display_name`.

### v1.5.8

- **Battlefield V (BFV) kill icon animation overhaul**:
  - **High-impact translucent entry kinetics**: Upgraded normal (`2.60x`), headshot (`3.15x`, steady `1.12x`, `0.92x` rebound), and Boss (`3.45x`, steady `1.16x`, `0.89x` rebound + preserved `-45°` spin settle) entry curves with peak micro-hold and `0.15 → 1.0` scale-coupled opacity, removing redundant impact white flash.
  - **Settle-triggered single-ring thinning shockwave + detached ripple pool**: Shockwaves now ignite at the exact landing settle frame; bold and thin ring textures share the identical real-time scale (`0.96x → 4.15x`) with exact alpha-preserving cross-fade so they read as one continuously thinning shockwave rather than two separate rings; added a 4-slot detached ripple pool so evicted/handed-off rings finish smoothly in place.
  - **Adaptive staggered multi-kill queue & fade wave**: Added a 24-slot priority-protected adaptive stagger queue (`0ms` first-kill spawn, `0.095s → 0.035s` cadence under horde bursts, protecting `Boss > Headshot > Normal`) while keeping `SimpleAudio` dispatch zero-delay; idle exit now peels left-to-right in a staggered fade wave, an expanded 8-slot leaving pool hands off fading rows cleanly without pop-out when new kills arrive, and dynamic row spacing compresses safely within `54%` screen width.
- **Battlefield V (BFV) centered 3-tier text kill feedback & enemy hit score**:
  - Added `Hit_Kill_Sounds_bf5_text.lua` and integrated 5 native `text` widgets directly into `HudHitKillICON`, locked to BFV icon position, scale, opacity, and duration with horizontal/bottom edge clamping; added `bf5_text_feedback_enabled` (on by default), `bf5_hit_score_enabled` (on by default), and `bf5_text_scale` (`50%–150%`) under `icon_settings_bf5`.
  - Recreated BFV's crisp white 3-tier layout: **Kill main line** (`Victim [Kill Method] +Score` reusing all-class attribution and horde-adaptive fast-switching), **thousand-separated rolling total score**, and a **3-row bonus stack** (Headshot `+50`, independent `5.0s` Double/Triple/Quad/Five/Multi Kill streaks, plus an optional `% max HP` enemy hit score covering both non-lethal hits and killing blows / one-shots with overkill subtraction and a fractional remainder accumulator for high-HP Bosses, decoupled from hit-sound toggles).
- **Battlefield 1 (BF1) kill icon & banner animation authenticity upgrade**:
  - **Vertical center-outward unfold/collapse & synchronized exit text compression**: Rebuilt entry and exit kinetics in `Hit_Kill_Sounds_bf1_hud.lua`, replacing uniform box scaling, downward exit drift, and full-box entry flash with center-anchored vertical scale unfolding (`0.13s`, `EaseOutQuart`) and vertical collapsing (`0.20s`, `open_y = 1 - t^2.4`). Banner text and combo badge font sizes and row spacing compress smoothly into the centerline alongside the closing card before fading out cleanly, mid-exit kills smoothly reopen from the current aperture height, and the 8-tooth Boss gear unfolds/collapses cleanly along the vertical axis (`0°`) before spinning `-45°`.
  - **Unified full-card 45° left-to-right light sweep**: Added `BF1/bf1_card_sheen.png` and three 16-frame silhouette-masked sheen atlases (`kill_default_sheen_atlas.png`, `kill_headshot_sheen_atlas.png`, `kill_boss_sheen_atlas.png`). Analytically clipped `texture_uv` sweeping maintains a true 45° angle across any banner width with zero border overflow, sweeping continuously across both the emblem and text while adaptive base contrast keeps pure-white skulls gleaming; transparent `icon_only` mode automatically displays emblem-silhouette sheen only.
- **Darktide UI optimizations & cross-match leak fix**: Eliminated per-frame Lua table allocations in `Hit_Kill_Sounds_hud.lua`, gated `_update_scenegraph` to dirty frames only, unified 3-state async texture loading (with `on_settled` callback & `is_ok` check in `Hit_Kill_Sounds_assets_backend.lua`) plus `destroy` & hub cleanup across both BFV and BF1, and consolidated BF1 constants into a `CFG` table to stay well within LuaJIT's 60-upvalue per-function limit; fixed `HKS.on_game_state_changed` to handle Darktide's real state names (`StateGameplay` / `GameplayStateRun` / `StateLoading` / `StateVictoryDefeat` / `StateGameScore`, etc.) and added `clear_kill_state()` to `HKS.on_disabled`, preventing leftover kill text from carrying over into the next mission.
- **Cross-type weapon special attack kill attribution fix (shared by BF1 / BF4 / BF5)**: Fixed `resolve_kill_weapon_name` in `Hit_Kill_Sounds_events.lua` unconditionally overriding the weapon slot based solely on `attack_type`—kills now first match `damage_profile.name` directly against the equipped primary and secondary `weapon_template`s (weak-key cached across `actions`, `shotshell`, `hit_scan_template`, `projectile_template`, `explosion_template`, and `weapon_special_tweak_data`), with fallback preserving the active weapon slot when inconclusive. Fixes ranged weapons' melee special attacks (e.g. Double-Barreled Shotgun bash, bayonets, Ogryn Grenadier Gauntlet melee punches, Force Staff/Bolter bashes) displaying the melee weapon in kill text, while also handling melee weapons' non-melee specials (Dual Shivs throw, Blaze Force Greatsword warp slash, Shock Maul/Shield `weapon_shout`) and quick weapon-swaps after firing.

<details>
<summary>Expand older version history (v1.5.7 – v0.9)</summary>

### v1.5.7

- **Battlefield 1 (BF1) kill icon style & dual-box kill banner HUD**: Added `Hit_Kill_Sounds_bf1_hud.lua` and three `256×256` luminance-normalized pure-white Lanczos-3 textures (`BF1/kill_default.png`, `BF1/kill_headshot.png`, `BF1/kill_boss.png`) for lossless custom RGB tinting; implemented elastic icon-box pop-in + horizontal info-box reveal, headshot two-stage slam with warm-white flash and glow, Boss 8-tooth gear `45°` spin with `1.35x` extended hold, a cap-4 high-value priority queue (`Boss > Special > Elite > Headshot > Normal`) with `xN` horde merging and Boss hold protection, plus Full Banner / Icon Only modes and full BFV-aligned customization.
- **Battlefield V (BFV) Boss destroy-vehicle gear icon**: Added `512×512` pure-white flat 12-tooth gear texture `BFV/kill_boss.png` and upgraded BFV's main icon pass to `rotated_texture`; Boss / Monster / Captain kills trigger a `1.06x` heavy slam rebound, `45°` spin settle, warm-white flash, and Boss-tinted dual shockwave rings, configurable via `bf5_boss_icon_enabled` and Boss RGB sliders (default crimson `220, 46, 38`).
- **Battlefield 4 (BF4) text kill feed overhaul**:
  - Switched default layout to `top_down` cascade (`bottom_up` kept as an option) with newest kills at the top anchor, same-batch bonuses cascading below, older batches sliding down with positional depth fade (`3.5–5.8` lines), and bottom-up staggered idle clear. Upgraded the cumulative tally with a dual-pass cyan glow, two-stage elastic punch (`1.0 → 1.24 → 1.0`), dynamic horizontal clearance, and synchronized exit with the final row.
  - Upgraded each row to 3 independent text passes (`prefix`, `victim`, `score`) and implemented BF4's authentic two-stage typewriter transform (`0.00–0.60s` event typewriter reveal → `0.60–0.68s` rapid backspace-erase → `~0.22s` continuous left-to-right typewriter reveal of cool-white `[Weapon / Kill Method]` + bright BF4 red `Victim Name` with rock-solid score), alongside typewriter-enabled `Direct` and `Classic` modes and independent weapon/victim toggles; scores remain authentic plain integers without `+`.
  - Decoupled from `killstreak_enabled`: runs standalone when killstreak is off (omitting `MULTI KILL` rows), with tally hold driven directly by `bf4_feed_duration`.
- **Accurate all-class blitz & combat ability kill attribution (shared by BF1 & BF4)**: Built a native `ArchetypeTalents` ability-name lookup in `Hit_Kill_Sounds_events.lua` and routed kill attribution by exact `damage_profile.name` across all classes' grenades/blitzes, combat abilities, weapon-specific explosions (Bolters, Rumbler, Plasma, Force Staffs, Power Mauls, etc.), and map barrels—fixing grenade and ability kills showing the currently held or equipped ranged weapon.
- **Backend & documentation updates**: Added `load_bf1_icons` and optional BFV `kill_boss.png` loading to `Hit_Kill_Sounds_assets_backend.lua`; refreshed both README files and bumped both `UserAudio` plain-text guides to `v1.5.7`.

### v1.5.6

- **BFV HD kill icon upgrade**: Replaced BFV icons with Lanczos-3 resampled `512×512` fringe-free HD textures (`kill_normal.png`, `kill_headshot.png`, `kill_circle_bold.png`, `kill_circle_thin.png`, plus a `kill_circle.png` compatibility copy) with unified silhouettes and `16px` safety padding.
- **Dual-ring morphing headshot shockwave**: Upgraded `circle_icon` to a concentric dual-pass widget handing off from an inner bold ring (`0.00–0.24s`) to an outer thin ring (`0.00–0.40s`) to recreate BFV's stroke-thinning shockwave.
- **Impact kinetics & sub-pixel centering**: Tuned normal (`0.16s`) and headshot (`+4%`, `0.18s` micro-rebound + warm-white flash) animations, switched to floating-point sub-pixel centering to eliminate 1px jitter, and fixed fade-out queue contraction.

### v1.5.5

- **Valorant kill feedback**: Added Valorant kill sounds, HUD icons, particle effects, and UI-layer accompaniment sounds (7 audio files, 14 icon assets).
- **Independent counters & customization**: Separate Valorant sound/icon counters sharing `cf_killstreak_max`, Classic Skull & Standard X-Wing emblem styles, tangent kill 1–5 arc segments, and legacy CF config migration.

### v1.5.4

- **BO4 / BO7 / BO Classic**: Added BO4 hit/kill variants, BO7 hit/headshot kill updates, and BO Classic shared hit audio.
- **CF female voice**: Added a female announcer option (Male default) that preserves streak count on switch and repeats kill 1 from kill 9 onward.

### v1.5.3

- **Native hit-sound muting**: Fixed missing coverage for prefix-less `melee_hits` / `melee_hits_*` events.
- **BGM unload & reload recovery**: Persisted failed official `music_zone` restoration retries across DMF reloads and paused custom BGM while recovery is pending.

### v1.5.2

- **Custom Audio Packs & BGM manifests**: Added `Custom` to 6 audio dropdowns with default BFV WAV copies and explicit playlists (up to 20 per category), safe fallbacks, and custom hub BGM playlists.
- **High-fire-rate tuning**: Raised HKS short-sound voice limits to 5 hit / 5 kill / 10 total and committed hit cooldown only after queue admission.

### v1.5.1

- **BFV / CF / BF4 refinements**: Separated BFV headshot metallic resonance tail for 0ms dual-track playback, fixed leaving-slot decay, normalized CF gold headshot sizing (`0.75x`), moved BF4 tally to an independent right column, and added HUD idle short-circuits plus micro fade-outs on voice stop.

### v1.5.0

- **Lifecycle & filters**: Finalized BFV 10-slot eviction, CF default window fade and Boss boundaries, BF4 batch multikill bonuses, `kill_melee_sound_enabled`, and exclusion of `damage <= 0` push/stagger hit sounds.

### v1.4.7

- **1.13.2 compatibility**: Completed native hit-mute coverage, preserved zero-damage toughness hits, switched electrocution DoT to exact profile matching, and excluded player/prop kill feedback.

### v1.4.5

- **Servo-skull & chain lightning**: Wired Servo-Skull laser/initial flamer hits into companion toggles and muted chain-lightning loop start events when native hit sounds are off.

### v1.4.2

- **Three independent streak counters**: Split BF4 text, CF sound, and CF icon counters and target filters; removed shared `killstreak_target`.

### v1.4.1

- **Historical note**: Trial shared `killstreak_target` counter for CF sounds/icons; removed in v1.4.2.

### v1.4

- **Added Battlefield 4-style text kill feed**: Introduced independent BF4 settings, scoring, fixed 8-slot HUD, and lifecycle guards.

### v1.35

- **SimpleAudio burst stability & generic killstreak**: Added queued voice dispatch, multi-instance track caps, and the general killstreak switch.

### v1.3

- **Added CODBO7 kill sounds & Mourningstar hub BGM**: Added 6-track hub-only BGM with safe official-music restoration.

### v1.25

- **Backend & Wwise improvements**: Prioritized SimpleAudio with on-demand legacy fallback, forwarded Wwise varargs intact, and added headshot normal-sound/volume options plus CF first-kill headshot audio.

### v1.2

- **Migrated to SimpleAudio + SimpleAssets**: Removed mandatory `bin` external player dependency and standardized cross-mod asset paths.

### v1.1

- **Added CF killstreak system**: Ported from EBuyToDeep_KillFeedBack with style switching, decoupled sound/icon controls, independent icon target filter, and reorganized DoT/companion toggles.

### v1.05

- Added Warzone, Warzone 2, Delta Force, and Apex Legends sources; added 3 companion toggles; patched v1.12.0+ native hit-mute Wwise patterns.

### v1.0

- Split normal/headshot hit, normal/headshot kill, and melee hit into 6 independent source dropdowns; fixed DMF `<>` dropdown label wrapping.

### v0.97

- Fixed missed DoT detection across all DoT types and decoupled DoT kill sound vs. kill icon toggles.

### v0.96

- Added Wwise hooks to mute native hit and kill sounds on demand.

### v0.95

- Fixed master switch enforcement, split Hit/Kill settings groups, and added icon opacity slider.

### v0.92 – v0.9

- Rewrote kill icons into a 10-slot queue with horizontal position and duration controls; added Cold War, Vanguard, and Overwatch sounds.

</details>
