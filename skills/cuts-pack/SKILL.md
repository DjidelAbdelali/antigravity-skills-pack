---
name: cuts-pack
description: >-
  Generate 3-second 1440x2560 vertical video effects using the local Cuts Pack
  engine (20 HTML/Puppeteer + FFmpeg templates: reel-halo-spin, glass-views-graph,
  word-match-cut, dot-matrix-push, ios-toggle-list, shoulder-stat-zoom,
  chart-split, shoulder-stats, giant-word, glass-stats, lights-out, film-grade,
  depth-ui, tier-ranking, card-orbit, broll-split, coaching-call, youtube-clips,
  text-mask-zoom, ios-notif-stack). Use whenever the user asks to apply a Cuts
  Pack effect, create a short-form motion graphic shot, or reference effects
  01 through 20.
---

# Cuts Pack Video Effects Skill

This skill runs the **Cuts Pack** engine installed at `~\Downloads\cuts-pack\cuts-pack` to render 3-second, `1440x2560` vertical video shots with original audio preserved.

## Environment Setup (Windows)

Always prepend `uv` and `ffmpeg` to `PATH` at the start of any Cuts Pack command:

```powershell
$ffDir = (Get-ChildItem -Path "$env:LOCALAPPDATA\Microsoft\WinGet" -Filter "ffmpeg.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1).DirectoryName
$env:Path = "~\.local\bin;$ffDir;$env:Path"
cd ~\Downloads\cuts-pack\cuts-pack
```

## 4-Step Workflow

Work inside `work/<name>/` (a short slug for the clip, e.g. `work/my-hook/`). Never edit `effects/` directly.

### 1. Copy the effect and prep the clip
```powershell
New-Item -ItemType Directory -Force work\<name> | Out-Null
Copy-Item -Path effects\<NN-effect-name>\* -Destination work\<name> -Recurse -Force
uv run engine/prep.py "<path-to-video>" --sheet
uv run engine/prep.py "<path-to-video>" --start <seconds> --name <name>
```
- Add `--no-matte` for effects that do not use a person cut-out (e.g., `20-ios-notif-stack`, `02-glass-views-graph`, `05-ios-toggle-list`, `10-glass-stats`, `12-film-grade`, `14-tier-ranking`, `16-broll-split`, `17-coaching-call`, `18-youtube-clips`).
- `03-word-match-cut` and `04-dot-matrix-push` use no footage: skip `prep.py`.
- Keep the matte for `19-text-mask-zoom` (it needs `head.json`).

### 2. Place frames where the template expects them
```powershell
uv run engine/place.py work/<name> <target> [options]
```

| Effect | `place.py` Command |
| :--- | :--- |
| `01-reel-halo-spin` | `uv run engine/place.py work/<name> halo --matte matte_a` + `cards.py` (12 cards) |
| `02-glass-views-graph` | `uv run engine/place.py work/<name> glass` |
| `03-word-match-cut` | *(no footage)* |
| `04-dot-matrix-push` | *(no footage)* |
| `05-ios-toggle-list` | `uv run engine/place.py work/<name> toggles` |
| `06-shoulder-stat-zoom` | `uv run engine/place.py work/<name> shoulder --matte matte_a` |
| `07-chart-split` | `uv run engine/place.py work/<name> chart --cut cut` |
| `08-shoulder-stats` | `uv run engine/place.py work/<name> shoulder --matte matte_a` |
| `09-giant-word` | `uv run engine/place.py work/<name> word --matte alpha` |
| `10-glass-stats` | `uv run engine/place.py work/<name> glass` |
| `11-lights-out` | `uv run engine/place.py work/<name> lights --matte matte_a` |
| `12-film-grade` | `uv run engine/place.py work/<name> grade` |
| `13-depth-ui` | `uv run engine/place.py work/<name> depthui --from 1 --matte matte` |
| `14-tier-ranking` | `uv run engine/place.py work/<name> ranking --from 1` |
| `15-card-orbit` | `uv run engine/place.py work/<name> business --from 1 --matte matte --matte-prefix m` + `cards.py` |
| `16-broll-split` | `uv run engine/place.py work/<name> personal` |
| `17-coaching-call` | `uv run engine/place.py work/<name> coaching --from 1` |
| `18-youtube-clips` | `uv run engine/place.py work/<name> youtube --from 1` |
| `19-text-mask-zoom` | `uv run engine/place.py work/<name> mask` |
| `20-ios-notif-stack` | `uv run engine/place.py work/<name> notif` |

### 3. Customize content in `work/<name>/effect.html`
- Update only the user-requested constants/text near the top of `<script>` (or HTML for 13, 14, 15, 17).
- For `20-ios-notif-stack`: edit `NOTES` (app, body under ~28 chars, icon, start time).
- For `19-text-mask-zoom`: edit `WORD` (4–7 letters), `BG`, and `FACE` from `work/<name>/head.json`.
- Always check `work/<name>/head.json` to ensure graphics do not cover the subject's face.

### 4. Preview stills & render final MP4
```powershell
node engine/render.mjs work/<name>/effect.html --stills 0.4,1.2,2.4
node engine/render.mjs work/<name>/effect.html
```
- Inspect `out/stills/<name>_*.jpg` before running the full render.
- Final output is saved to `~\Downloads\cuts-pack\cuts-pack\out\<name>.mp4` (`1440x2560`, `3.00s`).
