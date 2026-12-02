"""Generate the voiceover for the reel in the current folder with the ElevenLabs API.
Antigravity Edition by github.com/naufal-devs

Run from a reel folder:  python <engine>/tools/tts_elevenlabs.py audio/vo_el.mp3

Reads ELEVENLABS_API_KEY safely (never paste keys into AI chat!) from:
  1. Environment variable ELEVENLABS_API_KEY (e.g. set via Windows `setx`)
  2. .env in the current reel folder
  3. .env in the skill folder (~/.gemini/config/skills/stick-figure/.env)
  4. .env in the downloaded repo root (next to INSTAL.bat / kit/)

Optional settings in .env or environment:
  ELEVEN_VOICE_ID  (default: TX3LPaxmHKxFdv7VOQHJ - Liam, light & energetic)
  ELEVEN_MODEL     (default: eleven_multilingual_v2 - supports Indonesian & English)
  ELEVEN_STABILITY (default: 0.45)
  ELEVEN_STYLE     (default: 0.30)
"""
import json
import os
import sys
import urllib.error
import urllib.request


def load_env_file(path: str):
    if not path or not os.path.isfile(path):
        return
    with open(path, encoding="utf-8") as f:
        for line in f:
            s = line.strip()
            if "=" in s and not s.startswith("#"):
                k, v = s.split("=", 1)
                k = k.strip()
                v = v.strip().strip('"').strip("'")
                if k and v and "your_elevenlabs_api_key" not in v:
                    os.environ.setdefault(k, v)


def load_all_env_locations():
    engine_dir = os.path.dirname(os.path.dirname(os.path.realpath(__file__)))
    skill_dir = os.path.dirname(engine_dir)
    candidates = [
        os.path.join(os.getcwd(), ".env"),
        os.path.join(skill_dir, ".env"),
        os.path.realpath(os.path.join(engine_dir, "..", "..", "..", ".env")),
    ]
    kitpath_file = os.path.join(engine_dir, "kitpath.txt")
    if os.path.isfile(kitpath_file):
        kit_dir = open(kitpath_file, encoding="utf-8").read().strip()
        if kit_dir:
            candidates.append(os.path.join(os.path.dirname(kit_dir), ".env"))
    for p in candidates:
        load_env_file(p)


load_all_env_locations()

key = os.environ.get("ELEVENLABS_API_KEY", "").strip()
if not key or "your_elevenlabs_api_key" in key:
    sys.exit(
        "ELEVENLABS_API_KEY belum terpasang.\n"
        "Pasang secara aman (JANGAN tulis API key di chat!) lewat salah satu cara:\n"
        "  1. Jalankan sekali di PowerShell:  setx ELEVENLABS_API_KEY \"sk_...\"\n"
        "  2. Atau salin .env.example menjadi .env di folder repo (sebelah INSTAL.bat) lalu isi ELEVENLABS_API_KEY=sk_..."
    )

voice = os.environ.get("ELEVEN_VOICE_ID", "TX3LPaxmHKxFdv7VOQHJ")
model = os.environ.get("ELEVEN_MODEL", "eleven_multilingual_v2")
out = sys.argv[1] if len(sys.argv) > 1 else "audio/vo_el.mp3"

text = " ".join(json.load(open("script.json", encoding="utf-8")))
body = json.dumps({
    "text": text,
    "model_id": model,
    "voice_settings": {
        "stability": float(os.environ.get("ELEVEN_STABILITY", 0.45)),
        "similarity_boost": 0.75,
        "style": float(os.environ.get("ELEVEN_STYLE", 0.30)),
        "use_speaker_boost": True,
    },
}).encode()

req = urllib.request.Request(
    f"https://api.elevenlabs.io/v1/text-to-speech/{voice}?output_format=mp3_44100_128",
    data=body,
    headers={
        "xi-api-key": key,
        "Content-Type": "application/json",
        "Accept": "audio/mpeg",
    },
)
try:
    with urllib.request.urlopen(req, timeout=180) as r:
        os.makedirs(os.path.dirname(out) or ".", exist_ok=True)
        with open(out, "wb") as f:
            f.write(r.read())
except urllib.error.HTTPError as e:
    sys.exit(f'ElevenLabs error {e.code}: {e.read().decode(errors="replace")[:500]}')
print(f"wrote {out} ({len(text)} characters, model {model}, voice {voice})")
