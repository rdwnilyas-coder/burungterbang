# 🕊️ Sayap Angkasa — Burung & Naga Penjelajah

## Deploy online ke GitHub Pages

Buka Terminal, lalu:

```
cd ~/Documents/Project/burungterbang
sh deploy-github.command
```

Skrip akan membuat repo `rdwnilyas-coder/burungterbang`, push semua file, dan mengaktifkan
GitHub Pages. Game online di **https://rdwnilyas-coder.github.io/burungterbang/**
(butuh login GitHub di Mac-mu; kalau ada GitHub CLI `gh`, semuanya otomatis).

Game 3D burung terbang di browser, dikontrol dengan **gerakan tubuh** (MediaPipe Bodypose) lewat webcam.
Semua library & model AI sudah **tersimpan lokal** — tidak ada download saat bermain.

## Cara menjalankan (macOS) — paling mudah

1. **Klik dua kali `MAIN-LANGSUNG.html`** → buka dengan Chrome/Edge. Selesai!
   Semua library & model AI sudah tertanam di dalam file itu — tidak butuh server, tidak butuh internet.
2. Klik **"Mulai dengan Kamera"** dan izinkan akses webcam.
3. Berdirilah ±1,5–2 meter dari kamera agar badan dan kedua tangan terlihat.

### Cara alternatif (lewat server lokal, memakai `index.html`)

`index.html` TIDAK bisa dibuka klik dua kali (browser memblokir modul lewat `file://`).
Jalankan lewat server: buka Terminal lalu ketik:

```
cd ~/Documents/Project/burungterbang
sh jalankan-game.command
```

Game terbuka otomatis di `http://localhost:8765`. Kedua cara isinya sama persis.

## Kontrol gerakan tubuh

| Gerakan | Aksi burung |
|---|---|
| 🙌 Kepakkan kedua tangan naik-turun | Terbang **naik** |
| 🙅 Lipat/silangkan lengan di depan dada (atau turunkan tangan) | **Menukik turun** |
| ↪️ Rentangkan tangan + miringkan badan ke kanan | Belok **kanan** |
| ↩️ Rentangkan tangan + miringkan badan ke kiri | Belok **kiri** |
| 🌳 Terbang pelan + turun ke puncak pohon | **Hinggap** (kepak lagi untuk terbang) |

**Keyboard (cadangan):** SPASI/W = kepak naik · S = turun · A/D = belok · M = musik ON/OFF

## Misi

3 misi berurutan: **Buah Emas → Kristal Air Terjun → Bulu Pelangi**.
Setiap item memancarkan **laser cahaya ke langit** — cukup terbang menembus lasernya untuk mendapat poin.
Item tersebar di tanah, puncak pohon, puncak bukit, dan sekitar air terjun. Ikuti panah kompas di atas layar.

## Struktur folder

```
MAIN-LANGSUNG.html          ← ⭐ klik dua kali file ini untuk main (semua tertanam)
index.html                  ← game versi server lokal
jalankan-game.command       ← peluncur server untuk index.html
libs/three.module.js        ← Three.js (render 3D)
libs/vision_bundle.mjs      ← MediaPipe Tasks Vision
libs/wasm/                  ← runtime WASM MediaPipe
models/pose_landmarker_lite.task ← model AI pose (lokal)
```
