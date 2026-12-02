# 🎬 Antigravity Stick-Figure Creator Suite (Panduan Lengkap Indonesia)

> **Dibuat khusus untuk Google Antigravity (App · CLI · IDE)** oleh **[naufal-devs](https://github.com/naufal-devs)**  
> Kredit engine dasar: **Artem Novitckii** ([claude-animation-skills](https://github.com/artemnovitckii/claude-animation-skills), lisensi MIT).

Paket ini berisi **2 skill sekaligus** yang langsung masuk ke Google Antigravity lewat 1 kali klik `INSTAL.bat`:
1. **`/reel-script`** — Riset fakta, membuat 3 opsi hook viral 3 detik pertama, naskah narasi 40–90 detik, storyboard metafora kartun, serta judul & hashtag siap upload ke YouTube Shorts / Reels / TikTok.
2. **`/stick-figure`** — Membuat video explainer stickman vertikal **1080×1920 (9:16, 30 fps)** lengkap dengan palet warna editorial elegan, latar 3-layer parallax, transisi whip, caption 1–2 kata sinkron per kata, suara narator (Bahasa Indonesia / Inggris / 100+ bahasa), musik latar, dan efek suara kartun.

Semuanya dirender secara lokal di komputermu dengan kode — **tanpa AI gambar berbayar dan tanpa biaya per video**.

---

## 1. Cara Download / Clone dari GitHub

### Opsi A — Download ZIP (Paling Mudah)
1. Buka halaman GitHub repo ini, klik tombol hijau **`<> Code`** → pilih **`Download ZIP`**.
2. **Ekstrak ZIP** ke folder permanen di komputermu (misalnya `D:\antigravity-stick-figure`).
   - Jangan jalankan `INSTAL.bat` langsung dari dalam file ZIP!

### Opsi B — Clone lewat Git
```bash
git clone https://github.com/naufal-devs/antigravity-stick-figure.git
cd antigravity-stick-figure
```

---

## 2. Cara Instal (1 Klik di Windows)
Yang dibutuhkan: **Windows 10/11**, **Google Antigravity** (App / CLI `agy` / IDE), dan koneksi internet saat instalasi. *(Git for Windows, Python 3.12, ffmpeg, dan Node.js otomatis dipasang lewat `winget` kalau belum ada.)*

1. Klik dua kali **`INSTAL.bat`** di folder hasil ekstrak/clone.
   - Jika muncul peringatan biru Windows SmartScreen, klik **More info → Run anyway**.
2. Pilih mode instalasi saat diminta:
   - Ketik **`1`** *(Direkomendasikan, ~250 MB)*: **Mode Cepat & Multi-Bahasa** — mendukung Bahasa Indonesia (`id-ID-ArdiNeural` / `id-ID-GadisNeural`), Inggris, & 100+ bahasa via Edge-TTS gratis (selesai ~3 menit).
   - Ketik **`2`** *(~1,5 GB)*: **Mode Lengkap** — semua fitur Mode 1 + model suara offline Inggris **Kokoro & Parakeet**.
3. Tunggu sampai muncul tulisan **`SELESAI! Skill sudah terpasang di Google Antigravity.`**
   - Kedua skill (`/reel-script` dan `/stick-figure`) otomatis disalin sebagai folder asli ke `%USERPROFILE%\.gemini\config\skills\`.
4. **Aktifkan di Antigravity:**
   - **Antigravity CLI (`agy`):** ketik `/skills reload` atau buka sesi baru.
   - **Antigravity App / IDE:** mulai percakapan baru (bisa dicek di menu **Customizations → Skills**).

---

## 3. Cara Pakai di Antigravity

### Langkah A (Opsional) — Bikin Naskah & Riset Fakta dulu (`/reel-script`)
```text
/reel-script Apa yang terjadi di balik layar saat kamu bayar pakai QRIS?
```

### Langkah B — Langsung Buat Animasi Video MP4-nya (`/stick-figure`)
```text
/stick-figure Apa yang terjadi di balik layar saat kamu bayar pakai QRIS?
```
Alur otomatisnya:
1. Antigravity meriset fakta & menampilkan naskah + judul YouTube Shorts untuk kamu setujui.
2. Membuat suara narasi beserta timing per kata.
3. Menyusun dunia kartun, mengecek gambar preview (`stills`), lalu merender video penuh ke folder **`reels/<nama-topik>/<nama-topik>.mp4`**.

---

## 4. Cara Pasang `ELEVENLABS_API_KEY` Secara Aman (Opsional)
Secara default kamu **tidak perlu API key apa pun** karena sudah ada **Edge-TTS gratis** (suara Indonesia `id-ID-ArdiNeural` & `id-ID-GadisNeural`) dan **Kokoro** (offline Inggris).

Namun jika kamu punya akun **ElevenLabs** dan ingin memakai suara ElevenLabs:

> 🔒 **PENTING DEMI KEAMANAN:** **JANGAN PERNAH mengetik atau menempelkan API key ElevenLabs di kolom chat Antigravity**, dan jangan pernah upload file `.env` ke GitHub!

Pasang API key secara lokal di komputermu lewat salah satu dari **2 cara aman** ini:

### Cara 1 — Pakai file `.env` (Paling Praktis)
1. Di folder repo ini (sebelah `INSTAL.bat`), salin file **`.env.example`** lalu ubah namanya menjadi **`.env`**  
   *(alternatif: taruh file `.env` di `%USERPROFILE%\.gemini\config\skills\stick-figure\.env` atau di dalam folder `reels/<topik>/.env`)*.
2. Buka file `.env` memakai Notepad / VS Code, lalu isi API key kamu:
   ```env
   ELEVENLABS_API_KEY=sk_isi_api_key_kamu_di_sini
   ELEVEN_VOICE_ID=TX3LPaxmHKxFdv7VOQHJ
   ELEVEN_MODEL=eleven_multilingual_v2
   ```
3. Simpan file `.env`. File ini sudah otomatis diabaikan oleh `.gitignore`.

### Cara 2 — Environment Variable Windows (Sekali untuk Semua Project)
Buka PowerShell biasa di Windows lalu jalankan sekali:
```powershell
setx ELEVENLABS_API_KEY "sk_isi_api_key_kamu_di_sini"
```
Tutup lalu buka ulang Antigravity.

Setelah dipasang lewat Cara 1 atau Cara 2, saat memakai `/stick-figure` kamu cukup bilang di chat: **"pakai suara ElevenLabs"** — engine akan otomatis membaca key dari lokal komputermu tanpa kamu pernah mengetikkan key-nya di chat!

---

## 5. Troubleshooting
- **Instalasi berhenti dengan `GAGAL`:** cek koneksi internet lalu klik `INSTAL.bat` lagi (aman dijalankan berulang). Detail error tercatat di `install-log.txt`.
- **Skill belum muncul di Antigravity CLI:** jalankan `/skills reload` atau buka sesi Antigravity baru.
- **Suka dengan paket ini?** Beri ⭐ di GitHub **[naufal-devs](https://github.com/naufal-devs)**!
