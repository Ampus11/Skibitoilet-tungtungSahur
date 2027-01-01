# KOS SKIBIDAV - Game Horor Kos Multiplayer (Roblox)

Repo ini berisi **rencana pembangunan (plan), dokumen spesifikasi, dan catatan progres** untuk game horor kos Indonesia "KOS SKIBIDAV" (Roblox, 1-6 pemain; sebelumnya bernama "KOS PUTRA MELATI") yang dibangun di `C:\Users\rizky\KOSAN3B`.

## Isi Repo

| File / Folder | Keterangan |
|---|---|
| [`PLAN.md`](PLAN.md) | Roadmap 6 tahap pengerjaan (1 tahap per giliran) |
| [`AGENTS.md`](AGENTS.md) | Aturan operasional developer/agent |
| [`docs/architecture.md`](docs/architecture.md) | Standar ukuran & arsitektur bangunan |
| [`docs/workspace-layout.md`](docs/workspace-layout.md) | Struktur folder & daftar ruangan |
| [`docs/visual-atmosphere.md`](docs/visual-atmosphere.md) | Palet visual, furnitur, lighting & audio |
| [`docs/gameplay-integration.md`](docs/gameplay-integration.md) | Interaksi, multiplayer & verifikasi |
| [`docs/story.md`](docs/story.md) | Alur cerita, fase ilusi 2 menit & ending |
| [`MEMORY.md`](MEMORY.md) | Log progres & hasil verifikasi tiap revisi |

## Status Progres

- **Tahap 1–3**: selesai (arsitektur, struktur bangunan, interior & `IllusionProps`).
- **Revisi selesai & tercatat di `MEMORY.md`**: Pos Satpam, Parkiran, Dapur Bersama (real-mesh Creator Store), dan 8 Kamar Mandi (catatan BathRev ada di `MEMORY.md`, namun **hilang dari Place1.rbxl** saat Studio dimuat ulang 31 Des — perlu dibangun ulang).
- **Revisi Dapur Bersama**: selesai di revisi ini (233 part `DapurRev`, 5 lampu `KitchenGlow*`; tersimpan di memori Studio - user perlu Ctrl+S).
- **Revisi Parkiran 2**: selesai - kanopi diperluas ke seluruh 7 bay (258 part `Kanopi`, 4 lampu) dan motor lama diganti 4 kendaraan resmi buatan Roblox (Pickup, Sports Car x2, Van) sebagai pajangan statis (anchored, tanpa seat/script/prompt); 3 bay tersisa untuk motor; `ParkirRev` 534 part; papan "AREA PARKIR KENDARAAN" (tersimpan di memori Studio - user perlu Ctrl+S).
- **Revisi NPC & Dialog**: selesai - 9 NPC beridentitas (mussid, ujan, hilderan, hosshim, jupit, gaxra, delulu, Raka, Satpam Makoto) dengan rig R6/R15, nametag 290x64 (nama, peran, label aktivitas; ukuran tetap 1 baris + anti-tumpang histeresis), prompt "Ngobrol dengan" + dialog bercabang/emote; `NPC_2D` dihapus; `NPC_2C`/`NPC_3A`/`NPC_3B` baru; `NPC_Satpam` Makoto R15 + Seragam 21 part; KTM Raka thumbnail diperbarui.
- **Revisi Props Kamar & Aktivitas NPC**: selesai - 31 model props unik (144 part) tersebar di kamar 1A, 1B, 1C, 2A, 2B, 2C, 3A, 3B; tiap NPC punya jadwal aktivitas sendiri (`write/type/read/phone/eat/think` + patroli Satpam) yang dianimasikan client-side dan tampil di `ActivityLabel`; pintu `PosSatpam` diperbaiki sehingga daun, 10 panel, dan 4 knob/plat berputar bersama.
- **Revisi Nama Kos - Kos Skibidav**: selesai - seluruh teks "KOS PUTRA MELATI"/"RUMAH KOST PUTRA" di 16 label papan & nametag (Workspace + ServerStorage.AssetCatalog), role Satpam Makoto, dan `Config.Game.KosName` diganti menjadi "Kos Skibidav"; 0 sisa teks lama (tersimpan di memori Studio - user perlu Ctrl+S).
- **Revisi NPC World - Aktivitas Luar Kamar & Ngobrol Antar NPC**: selesai - 8 penghuni (NPC_1A..NPC_3B) keluar kamar sesuai jadwal ke 15 spot aktivitas di selasar/dapur (masak, cuci, kumpul), berjalan dengan pose berdiri/jalan client-side, membuka/menutup pintu otomatis, dan 3 pasangan NPC (1A-1C, 2B-2C, 3A-3B) saling mengobrol dengan gelembung bicara bergiliran; dialog pemain tetap berjalan (`Config.NPCWorld`, direktur di `KosanMpServer`, refactor rig di `KosanMpClient`; tersimpan di memori Studio - user perlu Ctrl+S).
- **Revisi Animasi & Kegiatan NPC Natural + Alfamart**: selesai - NPC keluar kamar & keluar kos dengan rutinitas bervariasi (Hilderan/NPC_1C pindah ke kursi Kamar 1C: masak pagi di dapur → ngobrol → mandi di KM 1C → jalan sore keliling komplek; NPC_1A/1B belanja ke **Alfamart** baru di `KosanExterior.Alfamart` 219 part dengan papan nama "ALFAMART", 2 gondola, kasir, kulkas minuman, 4 folder; gerbang `Gerbang_DaunKiri/Kanan` buka-tutup otomatis untuk NPC); animasi prosedural non-repetitif (value-noise, varian pose ngobrol, topi R15 terkunci ke kepala), sapaan lambaian + gelembung bicara, anti-overlap nametag (`updateNameTags`), pathing multi-lantai & multi-pintu; `Config.NPCWorld` 23 spot, server 968 baris, client 2209 baris, config 1030 baris; **follow-up nametag**: semua tag 290x64 (Name 17px / Role 12px / Activity 12px, `TextScaled=false`, `TextTruncate=AtEnd`), `StudsOffset.Y` +0.55 stud agar teks di atas topi (tidak terhalang NPC sendiri), `updateNameTags` pakai histeresis + tie-break alfabetis + batas jarak 19.5 stud (tidak kedip saat NPC berjalan berdekatan) - terverifikasi runtime (tersimpan di memori Studio - user perlu Ctrl+S).
- **Revisi Perbaikan NPC + Karakter Pemain R6**: selesai - `NPC_2A` (hosshim) dan `NPC_3B` (Raka) di-rebuild jadi **R6** yang rapi (sebelumnya R15 rusak: hosshim tanpa baju/rainbow, Raka blob); 7 NPC lain dipertahankan & diverifikasi; `ServerStorage.AssetCatalog.NPC_Raka` disinkronkan dengan Raka baru; karakter pemain kini **R6** untuk semua pemain via `StarterPlayer.StarterCharacter` (template R6 kosong, `LoadCharacterAppearance=false`) + `ServerScriptService.KosanPlayerR6` yang menerapkan `HumanoidDescription` pemain saat spawn/respawn; terverifikasi di playtest (rig R6, baju + 6 aksesori avatar tampil, 9 NPC hidup, 0 error) — tersimpan di memori Studio - user perlu Ctrl+S. **Follow-up pose duduk:** `NPC_2A` & `NPC_3B` sebelumnya masih berpose berdiri di kursi; percobaan pertama (kaki 45° ke depan-bawah) ternyata masih menembus dudukan kursi & torso mengambang, jadi dikoreksi untuk keduanya: `NPC_2A` + `Kamar2A_Kursi` dan `NPC_3B` + `Room3B_Kursi` digeser mundur 0.55 (kursi), root diturunkan ke 2A (-33.30, 15.46, -4.55) & 3B (39.30, 27.46, -4.55), kaki horizontal klasik R6 di atas dudukan (clear dari meja/drawer) serta lengan diputar 0.12 rad dari sendi bahu; `AssetCatalog.NPC_Raka` disinkronkan ulang. Terverifikasi di playtest (duduk di kursi + berdiri vertikal normal saat keluar) — tersimpan di memori Studio, user perlu Ctrl+S.
- **Perbaikan regresi**: `Parkir_Bin` (5 part) dan stopper bay 4/6/7 (15 part) dipulihkan (`ParkirRev` 534), lampu gantung `PendantLampu` (9 part + `KitchenGlow_Pendant`) dipulihkan (`DapurRev` 233, 5 lampu), 3 MeshPart sampah `Soap spesial` dihapus; global unanchored 0, stray Lua/Sound/VehicleSeat 0.
- **Tahap 4-6** (lighting/audio, sistem multiplayer & story, uji akhir): belum dimulai.

## Tooling

- **Rojo 7.8.1** terpasang di mesin build (`%LOCALAPPDATA%\Programs\Rojo\rojo.exe`) beserta plugin Studio (`RojoManagedPlugin.rbxm` di folder Plugins Roblox Studio).
- File place Roblox (`*.rbxl`) dan backup biner tidak di-commit ke repo ini; repo difokuskan untuk plan & dokumentasi.
