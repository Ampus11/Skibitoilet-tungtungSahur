# Integrasi Interaksi, Multiplayer & Verifikasi

## Sistem Interaksi Terpusat (`CollectionService`)
Gunakan tag `CollectionService` agar semua interaksi dikelola terpusat oleh `KosanMpServer` dan `KosanMpClient` (bukan script terpisah di tiap objek):
- `InteractDoor` — Pintu dengan `ProximityPrompt`; Server mengubah atribut `IsOpen`, Client memutar animasi `TweenService` & audio derit.
- `LightSwitch` — Saklar lampu; Server menyinkronkan nyala/mati `PointLight` & material `Neon` lampu terkait.
- `StoryClue` — 5 Catatan Harian & Papan Aturan Kos; memunculkan UI bacaan teks yang datanya diambil dari `ReplicatedStorage.KosanShared.Config`.

## Mekanik Transisi Ilusi (120 Detik)
- Saat ronde dimulai, state game berada di `"Illusion"` selama **120 detik**.
- Saat timer habis:
  1. Matikan seluruh lampu selama ~1 detik (efek mati lampu/kedip).
  2. Pindahkan `Workspace.IllusionProps` ke `ServerStorage` (motor parkiran & audio ramai lenyap).
  3. Kunci gerbang depan di `Workspace.KosanExterior`.
  4. Ubah state ke `"Horror"`, aktifkan preset Lighting Horor, dan aktifkan **AI Hantu BFS** menggunakan `Workspace.AINodes`.

## Integrasi AI Hantu (BFS)
- Pastikan `Workspace.AINodes` menghubungkan node ujung bawah tangga Lantai 1 ke node ujung atas tangga Lantai 2 secara eksplisit.
- Hubungkan referensi node ke sistem BFS eksisting di `KosanMpServer`.

## Checklist Verifikasi (Tahap 6)
- [ ] Tidak ada error/warning kritis di Output.
- [ ] Pemain spawn dengan benar di area awal dan bisa berkeliling selama fase ilusi 2 menit (lihat parkiran motor, dapur, dan Kamar 3B + kamar mandi dalam).
- [ ] Transisi ke Mode Horor berjalan mulus (motor hilang, audio ramai mati, gerbang terkunci, AI aktif).
- [ ] Pemain dapat naik-turun tangga F1–F2 tanpa tersangkut atau menabrak plafon.
- [ ] Semua `ProximityPrompt` (pintu, saklar, 5 catatan, Buku Perjanjian Lobby, gerbang) berfungsi dan sinkron di multiplayer 1–6 pemain.
