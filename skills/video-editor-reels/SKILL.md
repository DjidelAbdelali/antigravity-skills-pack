---
name: video-editor-reels
description: >-
  Workflow for turning raw footage or product photos into high-retention 9:16
  Instagram Reels, TikToks, and YouTube Shorts. Covers automated silence and
  filler-word removal via ChatCut MCP, 3-second hook structuring, dynamic
  word-level caption styling, B-roll pacing, and 1080x1920 export specs via
  FFmpeg MCP.
---

# Video Editor: High-Retention 9:16 Reels & Shorts

Use this playbook whenever the user asks to edit a Reel, TikTok, or YouTube Short, turn product photos or raw talking-head clips into vertical video, add captions, or prepare social video exports.

## 1. Intake & Asset Audit

Before touching the timeline, gather or inspect:
- **Source media**: Raw video clips (talking-head, product b-roll) or high-res product photos (multiple angles).
- **Target platform**: Instagram Reels, TikTok, or YouTube Shorts (all 9:16 vertical, 1080x1920).
- **Goal & CTA**: Product sale, DM inquiry, lead magnet, or brand awareness.
- **Brand kit**: Logo, primary colors, font preferences, reference handle.

## 2. Rough Cut & Cleanup (ChatCut MCP)

When editing talking-head or narrated footage with `chatcut_desktop`:
1. Open or create the project in ChatCut Desktop (`get_active_project`).
2. **Automated cleanup**: Remove dead air (>0.3s silences), false starts, and filler words ("um", "uh", "like", "you know") from the transcript.
3. **Hook-first reordering**: Move the strongest visual or verbal payoff to the **first 3 seconds**. Never open with "Hey guys, today I want to talk about...".
4. **Verify pacing**: Every 2–4 seconds must introduce a visual change (zoom-in punch, angle cut, B-roll overlay, or text callout).

## 3. Photo-to-Reel Motion Pipeline (FFmpeg MCP / Python)

When animating static product photos (e.g., fashion, e-commerce drops):
1. **Crop & clean**: Remove catalog borders, glare, or background clutter; match color/contrast across angles.
2. **Intro (0.0s–2.0s)**: Brand logo reveal or high-contrast hook frame with product reference/title.
3. **Hero movement (2.0s–6.0s)**: Smooth Ken Burns slow zoom (1.0x -> 1.12x) or vertical pan over the full silhouette.
4. **Detail cuts (6.0s–10.0s)**: Quick cross-dissolves (0.4s–0.5s) to close-up angles (fabric, texture, craftsmanship).
5. **CTA Outro (10.0s–13.0s)**: Branded closing card with clear next step ("DM Ref. XXXX to order", "Link in bio").

## 4. Dynamic Caption & Overlay Styling

- **Safe zones**: Keep all text and logos inside the central safe area:
  - Top margin: >= 220px clear (avoids status bar & platform headers)
  - Bottom margin: >= 320px clear (avoids caption/description overlay)
  - Right margin: >= 140px clear (avoids like/comment/share buttons)
- **Word-level captions**: 2–4 words per beat, bold sans-serif or luxury serif matching brand tone, high contrast (white/gold text with dark stroke or subtle pill background).
- **Hook text**: Large, legible headline visible at 0.0s so muted viewers immediately know the topic.

## 5. Export Specifications Checklist

Run final export via `ffmpeg-mcp` or `chatcut_desktop`:
- [ ] **Resolution**: `1080x1920` (9:16 aspect ratio)
- [ ] **Frame Rate**: `30 fps` (standard) or `60 fps` (fast motion/fashion)
- [ ] **Video Codec**: H.264 (`libx264`), High Profile, `yuv420p` pixel format
- [ ] **Bitrate**: 8–12 Mbps (VBR) or CRF 18–20 for crisp mobile playback
- [ ] **Audio**: AAC, 48 kHz, 192–320 kbps, normalized to `-14 LUFS`
- [ ] **Duration**: 12–30 seconds for product showcases; 30–58 seconds for educational/storytelling Reels

## 6. Delivery Output Template

```markdown
### Reel Export Summary
- **File**: `<path/to/reel.mp4>` (`1080x1920`, `<fps> fps`, `<duration>s`)
- **Hook (0–3s)**: <Exact opening visual + on-screen text>
- **Pacing / Cuts**: <Number of scenes, B-roll/angle breakdown>
- **Captions & Safe Zones**: <Verified / styling notes>
- **Suggested Audio Vibe**: <Trending luxury / upbeat / lo-fi tempo>
```
