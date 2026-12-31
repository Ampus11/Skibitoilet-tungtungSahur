# Standar Ukuran & Arsitektur (Anti-Bolong & Anti-Melayang)

Gunakan skala konsisten terhadap karakter Roblox (R15/R6 tinggi ~5 studs):

| Elemen | Standar Ukuran (Studs) | Catatan Teknis |
|---|---|---|
| **Tinggi Plafon / Lantai** | `12` | Tebal lantai & plafon: `0.6` |
| **Dinding Luar** | Tebal `1.0` | Menempel rapat ke fondasi & plafon |
| **Dinding Sekat Dalam** | Tebal `0.6` | Tidak boleh ada celah di sudut pertemuan |
| **Pintu Standar** | Lebar `4.5`, Tinggi `8.0` | Wajib punya kusen kiri, kanan, atas + daun pintu |
| **Jendela** | Tinggi `4–5` | Mulai di ketinggian `3.5` dari lantai, ada kusen & kaca semi-transparan |
| **Koridor** | Lebar minimal `8.0` | Agar pemain bisa lari/navigasi tanpa tersangkut |
| **Tangga (F1 ke F2)** | Tinggi anak tangga `0.75–1.0`, Dalam `1.4`, Lebar `5.0` | **WAJIB** buat lubang (opening) pada lantai 2 tepat di atas tangga |
| **Railing Tangga** | Mengikuti sudut tangga | Harus miring sejajar kemiringan tangga, bukan balok horizontal melayang |

## Aturan Fisik & Optimasi
- Semua `Part` struktur bangunan: `Anchored = true`, `CanCollide = true`.
- Pengecualian `CanCollide = false` hanya untuk trigger area, `AINodes`, atau dekorasi mikro.
- Matikan `CastShadow = false` pada dekorasi kecil agar `Lighting.Technology = Future` tetap ringan.
