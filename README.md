# Studio UGC — Cloudflare Installer

Template pemasangan rasmi untuk pembeli lesen Studio UGC whitelabel.

[![Deploy to Cloudflare](https://deploy.workers.cloudflare.com/button)](https://deploy.workers.cloudflare.com/?url=https://github.com/pksol2602/kodai-studio-ugc)

## Selepas deployment

1. Buka URL Worker yang diberikan oleh Cloudflare.
2. Tambah `/aktifkan` pada URL tersebut.
3. Masukkan maklumat Pentadbir dan License Key daripada e-mel onboarding.
4. Gunakan `/pentadbir` untuk konfigurasi studio dan `/login` untuk pengguna akhir.

Panduan penuh: [mula.kodai.my](https://mula.kodai.my)

## Produk semasa

- Satu output: video UGC 10 saat, menegak 9:16 dan maksimum 1080p.
- Gambar produk wajib; gambar talent opsyenal.
- 100 kredit pengguna = satu video yang berjaya. Kredit dipulangkan secara automatik jika generation gagal.
- Harga launch yang disyorkan ialah RM6 bagi satu video. Pentadbir boleh mengubah pakej dan harga sendiri.
- Video 20 saat, video reference, 4K dan Connection Key yang diurus KodAI masih dalam roadmap dan belum boleh dijual sebagai ciri aktif.

## Keselamatan

- Repo ini hanya mengandungi bundle deployment; tiada API key vendor atau data production.
- Connection Key enjin media dimasukkan sendiri oleh Pentadbir dan disimpan encrypted.
- Semua API Pentadbir dilindungi oleh session dan semakan role pada server.
- Penggunaan aplikasi memerlukan lesen aktif daripada KodAI.

## Lesen perisian

Hak cipta terpelihara. Bundle ini disediakan hanya untuk pemasangan dengan lesen KodAI yang sah. Pengedaran semula, penjualan semula atau pembuangan kawalan lesen tanpa kebenaran bertulis adalah dilarang.
