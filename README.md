# 🎬 Antigravity Stick-Figure Creator Suite (Windows)

[![Built for Google Antigravity](https://img.shields.io/badge/Built%20for-Google%20Antigravity-4285F4?style=for-the-badge&logo=google&logoColor=white)](https://antigravity.google)
[![Windows 1-Click Installer](https://img.shields.io/badge/Windows-1--Click%20INSTAL.bat-0078D6?style=for-the-badge&logo=windows&logoColor=white)](#installation-windows--1-click)
[![Multi-Language Edge-TTS](https://img.shields.io/badge/Voice-Indonesian%20%2B%20100%2B%20Languages-24c26b?style=for-the-badge)](#voice-options--elevenlabs-setup)
[![License: MIT](https://img.shields.io/badge/License-MIT-f2b52a?style=for-the-badge)](./LICENSE)

> **Crafted for Google Antigravity (App · CLI · IDE)** by **[naufal-devs](https://github.com/naufal-devs)**  
> 🇮🇩 **Panduan Lengkap Bahasa Indonesia:** Baca **[BACA-DULU.md](./BACA-DULU.md)**

Turn any curiosity question or educational topic into a **1080×1920 (9:16) code-animated stick-figure explainer reel** for YouTube Shorts, Instagram Reels, and TikTok — complete with fact-checked storytelling, curated editorial-cartoon palettes, 3-layer parallax scenes, whip transitions, word-synced captions, voiceover, music underscore, and cartoon SFX. **100% rendered locally in code. Zero per-video API cost.**

---

## ✨ Visual Preview (100% Rendered in Code)

<p align="center">
  <img src="./assets/preview/preview-hook.jpg" width="28%" alt="Hook scene - Cafe QRIS scan" />
  &nbsp;&nbsp;
  <img src="./assets/preview/preview-decode.jpg" width="28%" alt="Decode scene - Data breakdown" />
  &nbsp;&nbsp;
  <img src="./assets/preview/preview-settlement.jpg" width="28%" alt="Backstage scene - Kliring & Settlement" />
</p>

---

## 🧰 Included Skills (2-in-1 Creator Suite)

| Skill | Slash Command | What It Does |
| --- | --- | --- |
| **Viral Reel Scriptwriter** | `/reel-script` | Deep fact-checking, 3 viral 3-second hook options, 40–90s conversational script, cartoon visual metaphor storyboard, and ready-to-post YouTube Shorts / Reels titles + hashtags. |
| **Stick-Figure Animator** | `/stick-figure` | Full code-animated HTML5 Canvas 2D stickman video production (1080×1920 @ 30fps) with curated editorial palettes, 9:16 safe zones, free multi-language Edge-TTS / Kokoro / ElevenLabs voiceover, synthesized music & SFX, and MP4 export. |

---

## 📥 How to Download / Clone

### Option A — Download ZIP (Easiest for Beginners)
1. Click the green **`<> Code`** button at the top of this GitHub repository → select **`Download ZIP`**.
2. Extract the ZIP to a permanent folder on your PC (for example `D:\antigravity-stick-figure`).
   - Do **not** run directly inside the ZIP archive.

### Option B — Clone via Git (For Developers)
```bash
git clone https://github.com/naufal-devs/antigravity-stick-figure.git
cd antigravity-stick-figure
```

---

## ⚡ Installation (Windows — 1 Click)

1. Double-click **`INSTAL.bat`** inside the extracted/cloned folder.
   - *(Git for Windows, Python 3.12, ffmpeg, and Node.js are installed automatically via `winget` if missing!)*
2. Choose your installation mode when prompted:
   - **`[1] Mode Cepat & Multi-Bahasa (~250 MB, Recommended)`** — Installs Playwright + Chromium + free **Edge-TTS** (Indonesian, English, & 100+ languages with millisecond-accurate word timings). Ready in ~3 minutes!
   - **`[2] Mode Lengkap (~1.5 GB)`** — Everything in Mode 1 + offline English **Kokoro TTS & Parakeet** models.
3. Wait until **`SELESAI! Skill sudah terpasang di Google Antigravity.`** appears.
   - Both skills (`/reel-script` and `/stick-figure`) are copied cleanly into `%USERPROFILE%\.gemini\config\skills\`, working automatically across **Antigravity App, Antigravity CLI, and Antigravity IDE**.
4. **Activate in Google Antigravity:**
   - **Antigravity CLI (`agy`):** Run `/skills reload` (or start a new session).
   - **Antigravity App / IDE:** Start a new conversation (verify under **Customizations → Skills**).

---

## 🚀 How to Use

### Step 1 (Optional) — Research & Write a Viral Script
```text
/reel-script Apa yang terjadi di balik layar saat kamu bayar pakai QRIS?
```
Antigravity researches facts, suggests 3 viral hooks, drafts the narration script + storyboard, and creates YouTube Shorts titles & hashtags.

### Step 2 — Generate the Animated Stick-Figure Video
```text
/stick-figure Apa yang terjadi di balik layar saat kamu bayar pakai QRIS?
```
Antigravity will:
1. Show you the script first for approval,
2. Generate voiceover + word timings,
3. Build custom cartoon worlds & inspect preview `stills/`,
4. Render the final 1080×1920 MP4 into **`reels/<topic>/<topic>.mp4`**.

---

## 🎙️ Voice Options & ElevenLabs Setup

1. **Edge-TTS (Free, Default — Indonesian & 100+ Languages):**
   - Works immediately with zero API key (`id-ID-ArdiNeural`, `id-ID-GadisNeural`, `en-US-AndrewNeural`, `en-US-JennyNeural`, etc.).
2. **Kokoro + Parakeet (Free, Offline English):**
   - Installed via Mode 2 (`INSTAL.bat --full`).
3. **ElevenLabs (Optional — Bring Your Own API Key Safely!):**
   > 🔒 **SECURITY:** **NEVER paste your `ELEVENLABS_API_KEY` into AI chat!** Always configure it locally on your PC using either method below:

   - **Method 1 — Local `.env` file (Recommended):**
     1. Copy `.env.example` → rename it to **`.env`** (right next to `INSTAL.bat`, or inside `%USERPROFILE%\.gemini\config\skills\stick-figure\.env`).
     2. Open `.env` in Notepad / VS Code and paste your key:
        ```env
        ELEVENLABS_API_KEY=sk_your_real_key_here
        ELEVEN_VOICE_ID=TX3LPaxmHKxFdv7VOQHJ
        ELEVEN_MODEL=eleven_multilingual_v2
        ```
     3. Save! (`.env` is automatically ignored by `.gitignore`.)
   - **Method 2 — Windows Environment Variable (Once for all projects):**
     Open PowerShell and run:
     ```powershell
     setx ELEVENLABS_API_KEY "sk_your_real_key_here"
     ```
     Then restart your terminal/Antigravity. Next time you use `/stick-figure`, just tell Antigravity: *"pakai suara ElevenLabs"* (without ever typing the key in chat!).

---

## 📁 Repository Structure

```text
├── INSTAL.bat                          # Windows 1-click installer (auto-detects/installs Git)
├── install-windows.sh                  # Installs tools, Playwright, Edge-TTS/Kokoro & copies skills
├── .env.example                        # Safe template for optional ElevenLabs API key
├── README.md                           # English overview & showcase
├── BACA-DULU.md                        # Indonesian complete guide
├── kit/                                # Node dependencies (Playwright + Chromium)
├── assets/preview/                     # Sample rendered frames
└── skills/
    ├── reel-script/                    # Skill #1: Fact-checking, hooks, scripts & packaging
    │   ├── SKILL.md
    │   └── references/hooks-and-arcs.md
    └── stick-figure/                   # Skill #2: Stick-figure animation & render engine
        ├── SKILL.md
        ├── references/
        │   ├── palettes.md             # 6 curated editorial-cartoon palettes (60-30-10 rule)
        │   ├── backgrounds-and-layout.md # 9:16 safe zones & 3-layer parallax recipes
        │   └── story-pacing.md         # Fact-checking, rhythm & audio-visual sync
        └── engine/
            ├── make.bat                # Windows PowerShell-safe Git Bash wrapper
            ├── make.sh                 # End-to-end build pipeline (edge / kokoro / elevenlabs)
            ├── template/               # Working starter reel & stickman rig
            └── tools/                  # tts_edge.py, tts_kokoro.py, tts_elevenlabs.py, align.py, render.js
```

---

## 🙏 Credits & License

- **Google Antigravity Edition, `/reel-script` Skill, Editorial Design System, Multi-Language Edge-TTS Engine & Windows 1-Click Installer:** **[naufal-devs](https://github.com/naufal-devs)**
- **Original Stick-Figure Animation Engine:** **Artem Novitckii** ([claude-animation-skills](https://github.com/artemnovitckii/claude-animation-skills)), distributed under the **MIT License** (see [LICENSE](./LICENSE)).

---

<p align="center">
  If this creator suite saves you hours of editing, consider giving it a ⭐ on <a href="https://github.com/naufal-devs">GitHub (@naufal-devs)</a>!
</p>
