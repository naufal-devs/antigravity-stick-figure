#!/usr/bin/env bash
# ==============================================================================
# Antigravity Stick-Figure Creator Suite — Windows Installer
# Skills : /reel-script + /stick-figure
# Author : naufal-devs (https://github.com/naufal-devs)
# Target : Google Antigravity (App, CLI, IDE) -> ~/.gemini/config/skills
#
# Usage:
#   Double-click INSTAL.bat (interactive menu: Fast Multi-Language vs Full Offline)
#   bash install-windows.sh --fast    # Edge-TTS (Indonesian/English/100+ langs), ~250 MB
#   bash install-windows.sh --full    # + Offline English Kokoro & Parakeet models, ~1.5 GB
#
# Safe to run again. Everything printed is saved to install-log.txt next to this script.
# ==============================================================================
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT="$ROOT/kit"
HOME_WIN="$(cygpath -u "$USERPROFILE")"
SKILLS_DEST="${ANTIGRAVITY_SKILLS_DIR:-$HOME_WIN/.gemini/config/skills}"
LOG="$ROOT/install-log.txt"
exec > >(tee "$LOG") 2>&1

say()  { printf '\n\033[1;36m== %s\033[0m\n' "$*"; }
ok()   { printf '   \033[32mOK\033[0m %s\n' "$*"; }
fail() { printf '\n\033[1;31mGAGAL: %s\033[0m\nCatatan lengkap ada di: %s\n' "$*" "$(cygpath -w "$LOG")"; read -rp "Tekan Enter untuk keluar..." _; exit 1; }
LA="$(cygpath -u "$LOCALAPPDATA")"

HAS_STICK=0; [ -d "$ROOT/skills/stick-figure" ] && HAS_STICK=1
INSTALL_KOKORO=0

# Parse mode flag or show clean interactive choice
case "${1:-}" in
  --full|--voice) INSTALL_KOKORO=1 ;;
  --fast)         INSTALL_KOKORO=0 ;;
  *)
    printf '\n\033[1;33mPilih mode instalasi:\033[0m\n'
    printf '  [1] Cepat & Multi-Bahasa (Direkomendasikan, ~250 MB)\n'
    printf '      -> Mendukung Bahasa Indonesia, Inggris & 100+ bahasa via Edge-TTS gratis!\n'
    printf '  [2] Lengkap (+ Model Suara Offline Inggris Kokoro & Parakeet, ~1.5 GB)\n'
    printf '      -> Semua fitur Mode 1 + suara offline Inggris tanpa internet.\n\n'
    read -rp "Ketik 1 atau 2 lalu Enter [default: 1]: " MODE_CHOICE
    if [ "${MODE_CHOICE:-1}" = "2" ]; then
      INSTALL_KOKORO=1
    fi
    ;;
esac

# Helper: find Python 3.12 executable on Windows
find_py312() {
  local cand
  for cand in \
    "$LA/Programs/Python/Python312/python.exe" \
    "/c/Program Files/Python312/python.exe" \
    "/c/Python312/python.exe"; do
    if [ -x "$cand" ]; then
      printf '%s\n' "$cand"
      return 0
    fi
  done
  if command -v py >/dev/null 2>&1; then
    cand="$(py -3.12 -c "import sys; print(sys.executable)" 2>/dev/null | tr -d '\r')"
    if [ -n "$cand" ]; then
      cand="$(cygpath -u "$cand")"
      [ -x "$cand" ] && { printf '%s\n' "$cand"; return 0; }
    fi
  fi
  return 1
}

# ---------- 1. tools ----------
say "1/5 Cek Python 3.12, ffmpeg, dan Node.js"
PYEXE="$(find_py312 || true)"
if [ -z "$PYEXE" ]; then
  command -v winget >/dev/null || fail "Python 3.12 belum terpasang dan winget tidak ditemukan. Update 'App Installer' dari Microsoft Store dulu."
  echo "   memasang Python 3.12 ..."
  winget install --id Python.Python.3.12 -e --scope user --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
  PYEXE="$(find_py312 || true)"
fi
[ -n "$PYEXE" ] && [ -x "$PYEXE" ] || fail "Python 3.12 tidak terpasang."
ok "Python: $("$PYEXE" --version)"

FFBIN="$(ls -d "$LA"/Microsoft/WinGet/Packages/Gyan.FFmpeg*/ffmpeg-*/bin 2>/dev/null | head -1)"
if ! command -v ffmpeg >/dev/null && [ -z "$FFBIN" ]; then
  command -v winget >/dev/null || fail "ffmpeg belum terpasang dan winget tidak ditemukan."
  echo "   memasang ffmpeg ..."
  winget install --id Gyan.FFmpeg -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
  FFBIN="$(ls -d "$LA"/Microsoft/WinGet/Packages/Gyan.FFmpeg*/ffmpeg-*/bin 2>/dev/null | head -1)"
fi
[ -n "$FFBIN" ] && export PATH="$FFBIN:$PATH"
command -v ffmpeg >/dev/null || fail "ffmpeg tidak terpasang."
ok "ffmpeg"

if ! command -v npm >/dev/null; then
  command -v winget >/dev/null || fail "Node.js belum terpasang dan winget tidak ditemukan."
  echo "   memasang Node.js LTS ..."
  winget install --id OpenJS.NodeJS.LTS -e --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
  export PATH="/c/Program Files/nodejs:$PATH"
fi
command -v npm >/dev/null || fail "Node.js tidak terpasang. Tutup jendela ini, buka lagi, lalu jalankan ulang."
ok "Node $(node -v)"

# ---------- 2. install skills to Antigravity ----------
say "2/5 Memasang skill ke Antigravity ($(cygpath -w "$SKILLS_DEST"))"
mkdir -p "$SKILLS_DEST"
for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  dest="$SKILLS_DEST/$name"
  dest_win="$(cygpath -w "$dest")"
  if [ -e "$dest" ]; then
    link_type="$(DEST_WIN="$dest_win" powershell -NoProfile -Command '(Get-Item -LiteralPath $env:DEST_WIN).LinkType' 2>/dev/null | tr -d '\r')"
    if [ "$link_type" = "Junction" ] || [ "$link_type" = "SymbolicLink" ]; then
      cmd //c rmdir "$dest_win" >/dev/null
    else
      rm -rf "$dest"
    fi
  fi
  cp -r "${d%/}" "$dest" || fail "gagal menyalin skill /$name ke $dest_win"
  ok "/$name -> $dest_win"
done
if [ $HAS_STICK = 1 ]; then
  KIT_WIN="$(cygpath -w "$KIT")"
  printf '%s\n' "$KIT_WIN" > "$SKILLS_DEST/stick-figure/engine/kitpath.txt"
  printf '%s\n' "$KIT_WIN" > "$ROOT/skills/stick-figure/engine/kitpath.txt"
fi

# ---------- 3. kit (Playwright + Chromium) ----------
say "3/5 Memasang Playwright + Chromium"
(cd "$KIT" && npm install --no-audit --no-fund --loglevel=error) || fail "npm install (cek koneksi internet)"
(cd "$KIT" && npx --yes playwright install chromium) || fail "playwright install chromium (cek koneksi internet)"
ok "Playwright + Chromium siap"

# ---------- 4. Python voice & audio environment ----------
say "4/5 Memasang paket audio & suara (Edge-TTS multi-bahasa$([ $INSTALL_KOKORO = 1 ] && echo ' + Kokoro & Parakeet offline'))"
[ -x "$KIT/.venv/Scripts/python.exe" ] || "$PYEXE" -m venv "$KIT/.venv" || fail "membuat venv"
if [ ! -e "$KIT/.venv/bin" ]; then
  venv_bin_win="$(cygpath -w "$KIT/.venv/bin")"
  venv_scripts_win="$(cygpath -w "$KIT/.venv/Scripts")"
  DEST_WIN="$venv_bin_win" SRC_WIN="$venv_scripts_win" powershell -NoProfile -Command 'New-Item -ItemType Junction -Path $env:DEST_WIN -Target $env:SRC_WIN | Out-Null' \
    || cmd //c mklink //J "$venv_bin_win" "$venv_scripts_win" >/dev/null
fi
"$KIT/.venv/Scripts/python.exe" -m pip install -q --upgrade pip
"$KIT/.venv/Scripts/python.exe" -m pip install -q numpy scipy soundfile edge-tts || fail "pip install (edge-tts/audio)"

if [ $INSTALL_KOKORO = 1 ]; then
  echo "   mengunduh model suara offline Inggris (Kokoro + Parakeet ~1.3 GB), mohon sabar..."
  "$KIT/.venv/Scripts/python.exe" -m pip install -q kokoro-onnx sherpa-onnx || fail "pip install (kokoro/sherpa)"
  M="$KIT/models"; mkdir -p "$M"
  [ -s "$M/kokoro-v1.0.onnx" ] || curl -fL -# -o "$M/kokoro-v1.0.onnx" https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0/kokoro-v1.0.onnx || fail "unduh kokoro"
  [ -s "$M/voices-v1.0.bin" ] || curl -fL -# -o "$M/voices-v1.0.bin" https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0/voices-v1.0.bin || fail "unduh voices"
  if ! ls -d "$M"/sherpa-onnx-nemo-parakeet* >/dev/null 2>&1; then
    curl -fL -# -o "$M/p.tar.bz2" https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-nemo-parakeet-tdt-0.6b-v2-int8.tar.bz2 || fail "unduh parakeet"
    (cd "$M" && tar xjf p.tar.bz2 && rm -f p.tar.bz2) || fail "ekstrak parakeet"
  fi
  "$KIT/.venv/Scripts/python.exe" -c "import kokoro_onnx, sherpa_onnx, edge_tts" || fail "tes paket suara"
  ok "paket suara lengkap (Edge-TTS + Kokoro + Parakeet) siap"
else
  "$KIT/.venv/Scripts/python.exe" -c "import edge_tts, numpy, scipy, soundfile" || fail "tes paket Edge-TTS"
  ok "paket suara multi-bahasa (Edge-TTS) siap"
fi

# ---------- 5. quick verification test ----------
T="$ROOT/_tes"; mkdir -p "$T"
if [ $HAS_STICK = 1 ]; then
  say "5/5 Tes /stick-figure: suara, timing kata, dan satu gambar preview"
  R="$T/stick"; rm -rf "$R"; mkdir -p "$R"; cp -r "$ROOT/skills/stick-figure/engine/template/." "$R/"
  E="$SKILLS_DEST/stick-figure/engine"
  NODE_MODS_WIN="$(cygpath -w "$KIT/node_modules")"
  if [ $INSTALL_KOKORO = 1 ]; then
    (cd "$R" && "$KIT/.venv/Scripts/python.exe" "$E/tools/tts_kokoro.py" >/dev/null && cp audio/vo_kokoro.wav audio/vo.wav \
       && "$KIT/.venv/Scripts/python.exe" "$E/tools/align.py" audio/vo.wav | head -1 \
       && NODE_PATH="$NODE_MODS_WIN" node "$E/tools/render.js" stills 1.5 >/dev/null) || fail "tes /stick-figure"
  else
    printf '["Halo, ini tes singkat animasi stick figure untuk Google Antigravity."]\n' > "$R/script.json"
    (cd "$R" && "$KIT/.venv/Scripts/python.exe" "$E/tools/tts_edge.py" "id-ID-ArdiNeural" "+6%" >/dev/null \
       && NODE_PATH="$NODE_MODS_WIN" node "$E/tools/render.js" stills 1.5 >/dev/null) || fail "tes /stick-figure"
  fi
  [ -s "$R/stills/s_1.50.jpg" ] || fail "tes /stick-figure: gambar tidak terbentuk"
  ok "suara tes: $(cygpath -w "$R/audio/vo.wav")"
  ok "gambar tes: $(cygpath -w "$R/stills/s_1.50.jpg")"
fi

printf '\n\033[1;32m================================================================\033[0m\n'
printf '\033[1;32m  SELESAI! Skill sudah terpasang di Google Antigravity.\033[0m\n'
printf '\033[1;32m  Creator Suite by naufal-devs (https://github.com/naufal-devs)\033[0m\n'
printf '\033[1;32m================================================================\033[0m\n'
printf 'Lokasi skill : %s\n' "$(cygpath -w "$SKILLS_DEST")"
printf '\nCara pakai di Google Antigravity (App / CLI / IDE):\n'
printf '  - Di Antigravity CLI (agy) : ketik /skills reload atau buka sesi baru.\n'
printf '  - Di Antigravity App / IDE : mulai percakapan baru (cek Customizations -> Skills).\n'
printf '\nContoh perintah:\n'
printf '  1. Riset & bikin naskah dulu:\n'
printf '     /reel-script Apa yang terjadi di balik layar saat kamu bayar pakai QRIS?\n'
printf '  2. Langsung buat video animasinya:\n'
printf '     /stick-figure Apa yang terjadi di balik layar saat kamu bayar pakai QRIS?\n\n'
read -rp "Tekan Enter untuk keluar..." _
