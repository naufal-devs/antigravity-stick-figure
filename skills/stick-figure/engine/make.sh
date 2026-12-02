#!/usr/bin/env bash
# Build a stick-figure reel end to end: voice -> word timings -> music + SFX -> picture -> <reel>/<name>.mp4
# Antigravity Edition by github.com/naufal-devs
#
# Usage:
#   make.sh <reel-folder> [keep | edge [voice] [rate] | kokoro | elevenlabs | path/to/voiceover.mp3]
# Examples:
#   make.sh reels/qris                              # reuse audio/vo.wav & web/words.js already in folder
#   make.sh reels/qris edge id-ID-ArdiNeural +6%    # free multi-language Edge-TTS + exact word timings
#   make.sh reels/pirate kokoro                     # offline English Kokoro voice + Parakeet aligner
#   make.sh reels/pirate elevenlabs                 # ElevenLabs take (needs ELEVENLABS_API_KEY)
#   AUDIO_ONLY=1 make.sh reels/qris                 # remix sound only (reuses silent.mp4)
set -euo pipefail
ENGINE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT="$(cd "$ENGINE/../../../kit" 2>/dev/null && pwd || true)"
if [ ! -d "$KIT/node_modules" ] && [ -s "$ENGINE/kitpath.txt" ]; then
  KIT="$(tr -d '\r\n' < "$ENGINE/kitpath.txt")"
  command -v cygpath >/dev/null && KIT="$(cygpath -u "$KIT")"
fi
if ! command -v ffmpeg >/dev/null 2>&1 && [ -n "${LOCALAPPDATA:-}" ]; then
  LA="$(cygpath -u "$LOCALAPPDATA")"
  FFBIN="$(ls -d "$LA"/Microsoft/WinGet/Packages/Gyan.FFmpeg*/ffmpeg-*/bin 2>/dev/null | head -1 || true)"
  [ -n "$FFBIN" ] && export PATH="$FFBIN:$PATH"
fi
DIR="$(cd "${1:?usage: make.sh <reel-folder> [keep|edge|kokoro|elevenlabs|file]}" && pwd)"
VOICE="${2:-keep}"
VOICE_OPT1="${3:-}"
VOICE_OPT2="${4:-}"
WORKERS="${WORKERS:-2}"
PY="$KIT/.venv/Scripts/python.exe"
[ -x "$PY" ] || PY="$KIT/.venv/bin/python"
[ -x "$PY" ] || { echo "the Python environment isn't set up: run INSTAL.bat first"; exit 1; }
if command -v cygpath >/dev/null 2>&1; then
  export NODE_PATH="$(cygpath -w "$KIT/node_modules")"
else
  export NODE_PATH="$KIT/node_modules"
fi
NAME="$(basename "$DIR")"
cd "$DIR"; mkdir -p audio

echo "== voice: $VOICE"
SKIP_ALIGN=0
case "$VOICE" in
  keep)
    if [ -f audio/vo.wav ] && [ -f web/words.js ] && [ -f audio/warp.json ]; then
      SKIP_ALIGN=1
    elif [ ! -f audio/vo.wav ]; then
      if [ -f audio/vo_kokoro.wav ]; then
        cp audio/vo_kokoro.wav audio/vo.wav
      else
        "$PY" "$ENGINE/tools/tts_edge.py" "${VOICE_OPT1:-id-ID-ArdiNeural}" "${VOICE_OPT2:-+6%}"
        SKIP_ALIGN=1
      fi
    fi
    ;;
  edge)
    "$PY" "$ENGINE/tools/tts_edge.py" "${VOICE_OPT1:-id-ID-ArdiNeural}" "${VOICE_OPT2:-+6%}"
    SKIP_ALIGN=1
    ;;
  kokoro)
    "$PY" "$ENGINE/tools/tts_kokoro.py"
    cp audio/vo_kokoro.wav audio/vo.wav
    ;;
  elevenlabs)
    "$PY" "$ENGINE/tools/tts_elevenlabs.py" audio/vo_el.mp3
    ffmpeg -v error -y -i audio/vo_el.mp3 -ac 1 -ar 44100 audio/vo.wav
    ;;
  *)
    ffmpeg -v error -y -i "$VOICE" -ac 1 -ar 44100 audio/vo.wav
    ;;
esac

if [ "$SKIP_ALIGN" = "0" ]; then
  ffmpeg -v error -y -i audio/vo.wav -af "silenceremove=start_periods=1:start_threshold=-45dB,areverse,silenceremove=start_periods=1:start_threshold=-45dB,areverse" audio/vo_trim.wav && mv audio/vo_trim.wav audio/vo.wav
  echo "== aligning words to the voice"
  "$PY" "$ENGINE/tools/align.py" audio/vo.wav
fi

echo "== music + sfx mix"
"$PY" audio.py

if [ "${AUDIO_ONLY:-0}" != "1" ] || [ ! -f silent.mp4 ]; then
  echo "== rendering shots with $WORKERS workers"
  rm -rf seg; mkdir -p seg
  N=$(grep -c "SHOTS.push" web/shots.js)
  pids=()
  for ((w = 0; w < WORKERS; w++)); do
    ids=""; for ((i = w; i < N; i += WORKERS)); do ids="${ids:+$ids,}$i"; done
    [ -n "$ids" ] && { node "$ENGINE/tools/render.js" segments "$ids" > "seg/log$w.txt" 2>&1 & pids+=($!); }
  done
  for p in "${pids[@]}"; do wait "$p"; done
  [ "$(ls seg/shot_??.mp4 | wc -l)" -eq "$N" ] || { echo "a shot failed to render, see $DIR/seg/log*.txt"; exit 1; }
  HERE="$PWD"; command -v cygpath >/dev/null && HERE="$(cygpath -m "$PWD")"
  for f in seg/shot_??.mp4; do echo "file '$HERE/$f'"; done > seg/list.txt
  ffmpeg -v error -y -f concat -safe 0 -i seg/list.txt -c copy silent.mp4
fi

echo "== final mux"
ffmpeg -v error -y -i silent.mp4 -i audio/mix.wav -map 0:v -map 1:a -c:v copy \
  -af "alimiter=limit=0.8:attack=2:release=60,loudnorm=I=-14:TP=-1.5:LRA=9" \
  -c:a aac -b:a 192k -ar 48000 -shortest -movflags +faststart "$NAME.part.mp4"
mv "$NAME.part.mp4" "$NAME.mp4"
echo "done: $DIR/$NAME.mp4"
