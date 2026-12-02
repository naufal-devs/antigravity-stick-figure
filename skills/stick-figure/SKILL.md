---
name: stick-figure
description: >-
  Makes a code-animated stick-figure explainer reel (9:16, 30 to 90 s, 1080x1920 @ 30fps)
  from a question, topic, or script. Features bright editorial-cartoon worlds with thick ink
  outlines, expressive big-headed stick figures, 3-layer parallax backgrounds, whip transitions,
  1-2 word synced captions, playful music underscore, and cartoon SFX. Supports Indonesian and
  100+ languages via free Edge-TTS, offline English Kokoro, or ElevenLabs.
  Use when the user runs /stick-figure or asks to animate a stick-figure, stickman, or cartoon
  explainer video. Built for Google Antigravity by github.com/naufal-devs.
---

# /stick-figure — Antigravity Edition
> **Built for Google Antigravity** by **[naufal-devs](https://github.com/naufal-devs)** · Original engine MIT credit: Artem Novitckii.

```
┌──────────────────────┐
│   ☀      ☁           │  bright editorial-cartoon worlds & 3-layer parallax
│      ◯   ◯           │  expressive stick people with big white heads
│     /|\ /|\          │  action on frame 1 + iconic visual metaphors
│     / \ / \  ☕      │  strict 9:16 safe zones & clean Z-sorting
│     satu standar     │  1-2 word lowercase captions synced word by word
└──────────────────────┘
```

## Design & Quality References (Read Before Animating!)
Load these curated guides inside this skill folder to produce polished, eye-pleasing reels every time:
- **Palettes & 60–30–10 Color Balance:** [references/palettes.md](./references/palettes.md)
- **9:16 Safe Zones, 3-Layer Depth & Background Recipes:** [references/backgrounds-and-layout.md](./references/backgrounds-and-layout.md)
- **Fact-Checking, Pacing & Audio-Visual Sync:** [references/story-pacing.md](./references/story-pacing.md)

*(Tip: Use `/reel-script` first if the user wants to brainstorm hooks, fact-check, and craft a viral script + YouTube Shorts packaging before animating.)*

## Environment Setup
`SKILL_DIR` is the directory containing this `SKILL.md` (globally installed at `%USERPROFILE%\.gemini\config\skills\stick-figure` in Antigravity).

**Windows (PowerShell — default in Antigravity on Windows):**
```powershell
$SKILL_DIR = "<directory containing this SKILL.md>"
$ENGINE = Join-Path $SKILL_DIR "engine"
$KIT = (Get-Content (Join-Path $ENGINE "kitpath.txt") -Raw).Trim()
$PY = Join-Path $KIT ".venv\Scripts\python.exe"
$env:NODE_PATH = Join-Path $KIT "node_modules"
```
If `kitpath.txt` or `.venv\Scripts\python.exe` is missing, instruct the user to run `INSTAL.bat` in the downloaded repo folder first.
On Windows, **always run `& "$ENGINE\make.bat" "<reel>" ...`** (never bare `bash`, which may invoke WSL instead of Git Bash).

## Output Folder Convention
Always create new reel projects inside `reels/stick-figure/<slug>/` in the active workspace (e.g., `reels/stick-figure/qris-explainer/qris-explainer.mp4`).

## Production Workflow
1. **Script & Facts.** Draft (or load from `/reel-script`) a concise 35–90 s script (`script.json`, one sentence per entry). Verify every factual claim with web search. Present the narration cleanly inside a copy-friendly ` ```text ` code block (no `Adegan 1:` or `[tag]` clutter inside the copy block) along with the YouTube Shorts/Reels title and ask for user approval before rendering.
2. **Project Folder.** Copy `$ENGINE\template` to `reels\stick-figure\<slug>`, empty `audio/`, and write `script.json` (and optional `captions.json`).
3. **Voiceover & Word Timings.** Choose based on language:
   - **Indonesian / Multi-language (Free, Fast — Recommended):**
     `& $PY "$ENGINE\tools\tts_edge.py" "id-ID-ArdiNeural" "+6%"`
     *(Also supports `id-ID-GadisNeural`, `en-US-AndrewNeural`, `en-US-JennyNeural`, etc. Automatically writes `audio/vo.wav`, `audio/lines.json`, `audio/words_new.json`, `web/words.js`, and `web/warp.js` with exact `WordBoundary` timestamps!)*
   - **Offline English (if installed with Full mode):**
     `& $PY "$ENGINE\tools\tts_kokoro.py"` → copy `audio/vo_kokoro.wav` to `audio/vo.wav` → `& $PY "$ENGINE\tools\align.py" audio/vo.wav`.
   - **ElevenLabs (Optional — Safe Local Key):**
     Never ask the user to paste `ELEVENLABS_API_KEY` into chat! Tell them to put `ELEVENLABS_API_KEY=...` in `.env` (next to `INSTAL.bat`, in `%USERPROFILE%\.gemini\config\skills\stick-figure\.env`, or in `reels\stick-figure\<slug>\.env`) or run `setx ELEVENLABS_API_KEY "..."` in PowerShell, then run `& $PY "$ENGINE\tools\tts_elevenlabs.py" audio/vo_el.mp3` → convert to `audio/vo.wav` → align.
4. **Custom World & Shots.** Read `audio/lines.json` and `audio/words_new.json`, pick a cohesive editorial palette from [references/palettes.md](./references/palettes.md), use the built-in `web/editorial.js` kit (`roomBG`, `boardBG`, `bigPhone`, `pillHeader`, `signLabel`) plus any custom props in `web/env_custom.js` (list it in `web/index.html`), and write `web/shots.js` (10–14 lively setups, frame-1 action, strict 9:16 safe zones, Z-sorted characters, no em dashes on screen).
5. **Combined Storyboard Gate (Mandatory!).** From `reels\stick-figure\<slug>`:
   - Render 1 representative still per shot: `node "$ENGINE\tools\render.js" stills 1.5,5.0,12.0,...`
   - Stitch them into a single overview sheet: `& $PY "$ENGINE\tools\storyboard.py"` → writes **`stills/storyboard.png`**!
   - Visually inspect `stills/storyboard.png` (and any busy individual stills). Fix any overlaps, clipped labels, cap/eye collisions, or caption-band intrusions BEFORE rendering the full video.
6. **Music & Cartoon SFX.** Edit `audio.py` with timed `whoosh`, `pop`, `beep`, `thud`, `ding`, and a light ducked plucked/glockenspiel underscore. Run `& $PY audio.py`.
7. **Full Render & Handover.** Run `& "$ENGINE\make.bat" "reels\stick-figure\<slug>" keep` (uses `WORKERS=2` by default for stability on Windows laptops; pass `WORKERS=4` on high-core PCs). Verify the output MP4 with `ffprobe` and hand over `reels/stick-figure/<slug>/<slug>.mp4`.
