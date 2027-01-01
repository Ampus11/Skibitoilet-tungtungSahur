# MEMORY.md — KOSAN 3B (versi ringkas)

## Identitas & Status
- **Game:** KOSAN 3B - psychological/survival horror kos Indonesia, 1-6 pemain.
- **Nama kos (in-game):** **Kos Skibidav** (diganti dari "KOS PUTRA MELATI" pada 1 Jan 2027).
- **Tools:** Roblox Studio MCP + Blender 5.3.1 MCP.
- **Progres:** Tahap 1–3 selesai; **Tahap 4 (lighting/audio), 5 (multiplayer/AI/story), 6 (uji akhir) belum dimulai**.
- **Place:** `Place1` di Studio. **Selalu minta user Ctrl+S** — banyak revisi hanya ada di memori Studio. Jangan pakai `save_place`.
- **Instance terakhir:** `instance:hb4-vhm` (revisi NPC/props/PosSatpam). Laundry & panel mesin dikerjakan di `instance:oum-vz1`. Cek `get_connected_instances` sebelum edit.
- **Jangan disentuh:** `F1-75` (A-Chassis user), 2 folder `F1 Kit`, `Workspace.Model`, `ServerStorage.__Rojo_SessionLock`.
- **Repo:** Rojo 7.8.1 via `rokit.toml`; snapshot lama di `studio-snapshot/Testing_2026-12-31/` (uncommitted, `.gitignore` sudah diubah). Belum ada commit/push.

## Arsitektur & Sistem Inti
- **Shell:** interior x[-46,46], z[-16,0]; selasar z[0.6,8.6]; 3 lantai. Floor top: F1 0.6, F2 12.6, F3 24.6; plafon F1 12.0, F2 24.6, F3 36.0; atap pelana ridge ±42.5.
- **Kamar:** F1 `1A` x[-46,-26.3], `1B` [-25.7,-6.3], `1C` [-5.7,13.7], Dapur [14.3,33.7], Gudang [34.3,46]. F2 `2A`, `2B`, `2C`, Jemuran [14.3,25.4], `2D` [26,46]. F3 `3A`, bekas Balkon/Koridor Sepi x[-25.7,25.4] kini `TempatLaundry3`, dan `Workspace.Room3B` x[26,46].
- **KM:** 9 kamar mandi (1A,1B,1C,2A,2B,2C,2D,3A,Room3B), 9×8 di pojok barat-belakang (x0..x0+9, z[-16,-8]); Room3B x[26,35]. Pintu KM di z≈-7.7, cx=x0+5.05.
- **Pintu:** 20 pintu `InteractDoor` + `ProximityPrompt` (`Buka/Tutup`); logic di `ServerScriptService.KosanMpServer` (`registerDoor`, `applyDoorState`, `toggleDoor`; mendukung pintu multi-part spt PosSatpam).
- **NPC/Dialog:** `KosanMpServer` + `KosanMpClient` + `KosanShared.Config`; remotes `KosanRemotes.DialogueAction`/`DialogueSync`; `KosanDialogueGui`; prompt `NPCChatPrompt` di UpperTorso/Torso; nametag BillboardGui di `Head.NPCNameTag` (230×62, Name/Role/Activity). Aktivitas NPC visual client-side (label + pose lengan/kepala).
- **AI:** `Workspace.AINodes` 107 node (BFS 1 komponen); legacy logic Tahap 5.
- **Asset:** `ServerStorage.AssetCatalog` (64 model) + `CreatorAssets` (34: 21 `SRC_*`, 13 `CS_*`). Aset pihak ketiga Creator Store diblokir; hanya aset resmi Roblox yang bisa dipakai.

## Kondisi Workspace Terkini (31 Des 2026)
- **BaseParts ±7349**, unanchored **0**; stray Lua/Sound/VehicleSeat di luar F1-75/F1 Kit = 0.

### NPC — 9 penghuni (Workspace.IllusionProps.NPC)
| NPC | Nama | UID | Peran | Pose |
|---|---|---|---|---|
| NPC_1A | mussid | 1085149819 | Penghuni 1A — Anak Teknik Sipil | chair |
| NPC_1B | ujan | 1640192240 | Penghuni 1B — Anak Sastra (R6) | bed |
| NPC_1C | hilderan | 1216448336 | Penghuni 1C — Penjaga Dapur | chair |
| NPC_2A | hosshim | 886932537 | Penghuni 2A — Anak Akuntansi | chair |
| NPC_2B | jupit | 5331096724 | Penghuni 2B — Anak Psikologi (R6) | bed |
| NPC_2C | gaxra | 1479108050 | Penghuni 2C — Anak Informatika (R6) | bed |
| NPC_3A | delulu | 1014371514 | Penghuni 3A — Anak DKV | chair |
| NPC_3B | Raka | 4881388101 | Penghuni 3B — Teman Sekampus | chair |
| NPC_Satpam | Makoto | 4750598778 | Satpam Kos Putra Melati | stand |
- `NPC_2D` dihapus. Tiap NPC punya `DisplayName`, `Room`, `NPCType`, `Pose`, `AvatarType`, `AvatarUserId`, `IllusionProp=true`.
- `NPC_Satpam` (Makoto) pivot (7.602, 5.85, 48.647), `Seragam` 21 part. `AssetCatalog.NPC_Raka` = clone NPC_3B uid 4881388101; KTM headshot pakai uid 4881388101.
- **Props kamar:** 31 model / 144 part, 0 overlap eksternal, atribut `DecorProp=true`:
  - 1A: jembatan mini, blueprint, buku teknik, sepatu safety.
  - 1B: cermin gothic, lilin hitam, skull, stand anting.
  - 1C: krat Indomie, rice cooker, mug Indomie.
  - 2A: berkas akuntansi, buku ledger, brankas mini.
  - 2B: buku psikologi, kartu catatan, boneka.
  - 2C: laptop gaming, headset, router, PC tower, kaleng energi.
  - 3A: tablet gambar, lampu meja merah, sketsa, kaleng kuas, gulungan poster.
  - 3B: cup mie, jam meja mati, kardus pindahan, tas ransel.

### Pos Satpam & Parkiran
- **PosSatpam = 507 part**, denah mengikuti referensi "POS SECURITY": fasad barat, rumah x[4,14] z[36.5,51.5], teras x[-1,4], lantai y3.0, gerbang/teras/atap seng + gable pink, WC dalam, J1/J2/BV1. `Door_PosSatpam` di dinding barat (pivot 0.25,4.40,49.25), DoorId `PosSatpam`; sudah playtest multi-part ikut berputar.
- **ParkirRev = 534 part:** Marka 25, Stopper 15 (bay 4/6/7 kosong), Kerb 10, Planter 27, Kanopi 258, Motor 199. Kanopi x[-24.05,26.30] z[17.55,30.5], 4 lampu.
- **Kendaraan display (tidak bisa dinaiki):** `Parkir_Mobil_P1` Pickup bronze, `P2` Sports Car biru, `P3` Van putih, `P5` Sports Car merah; semua milik Roblox Creator Store, attr `DisplayOnly`.
- `KosanExterior.Parkir_Bin` = 5 part di (3.5,0.05,15.55). Papan parkir di (-27.1,0.1,17.2) teks "AREA PARKIR KENDARAAN".

### Dapur Bersama (Floor1.DapurRev = 233 part, 5 PointLight)
- Counter wastafel top 3.023; kompor top 3.037; meja makan top 2.700; kulkas top 5.800.
- Mesh resmi Roblox `CS_*`: ketel, wajan, panci, dinnerware ×4, placemat ×4, mangkuk buah, sayur, mesin kopi, Tupperware ×2, tanaman.
- `PendantLampu` 9 part di (29.08, 7.105..10.155, -5.72). Radio ilusi di meja makan (29.07, 2.75, -5.80) + `IllusionAudioAnchor`.

### Tempat Laundry Lantai 3 — `Workspace.Floor3.TempatLaundry3`
- **Total 1.097 descendants / 1.009 BasePart** (semua anchored): Struktur 21, AreaCuci 513, AreaJemur 189, Perabot 212, Lampu 42, PapanNama 32. Area lantai top 24.66; X -25.7..25.4, Z -16..0; 3 jendela belakang dibiarkan bebas.
- **AreaCuci:** 4 bak cuci (counter top 27.22, kabinet hijau) + 4 kran; 3 mesin front-load di x=-24.62, pusat z **-11.2525 / -8.5525 / -5.8525**; twin-tub di z=-2.95; rak deterjen 9 botol; `DetailBak` 80, `DetailRak` 26, `DetailMesin` 191, `DetailPanel` 106.
- **Panel mesin:** `DetailPanel` berisi bezel display, 3 tombol sejajar (2 abu-abu + 1 hijau), cincin dial + 11 tick radial + pointer, laci deterjen rapi, panel bawah + emblem. Display SurfaceGui: `0:45` / `1:20` / `0:15` + "SISA WAKTU".
- **Nameplate bernomor dihapus semua** (`MesinCuci1..3_Nameplate`, `TwinTub_Nameplate`); tidak ada teks "MESIN CUCI <angka>". Twin-tub kini panel bawah berinset + emblem + pintu filter.
- **AreaJemur:** 2 `RakJemuran`, 3 `TaliJemuran`, meja setrika (18.6,-4.0, top 26.34) + setrika + kabel + stopkontak meja, keranjang biru rak bawah, exhaust fan, rel gantungan + handuk, A-frame "AWAS LICIN". `DetailJemur` 92 descendants. **Whiteboard `PapanAntrian` sudah dihapus user, belum dibangun ulang.**
- **Perabot:** bench (-15.4,-1.55; +sandaran), kursi merah/biru, ember gayung, tempat sampah, hamper, floor drain, 3 keranjang custom. `AlatPembersih_Barat` (-24.89,-0.80) & `_Utara` (-8.54,-14.95) berisi ember + sapu + mop (Detail 26 part masing-masing); `Bangku_Tunggu.Detail` 30 part.
- **Lampu:** 6 fixture TL gantung, PointLight 0.42/26 hangat. **PapanNama:** papan utama gantung, papan aturan, jam dinding, papan area jemur, poster area cuci.

## Revisi Kamar Mandi — PERLU DIBANGUN ULANG
- **HILANG dari place:** 8 folder `KamarX_BathRev` (1A..3A; 656 part, 24 PointLight) tidak ada di `Place1.rbxl`. Pintu & fixture asli KM tetap utuh.
- **Spesifikasi rebuild per kamar** (82 part, relatif ke cx & lantai y0=0.65/12.65/24.65; cx: 1A/2A/3A -41.5, 1B/2B -21.2, 1C/2C -1.2, 2D 30.5; rel x[-4.44,4.44], z[-3.94,3.94]):
  - Plafon `Ceil_Main` + 4 trim + 2 downlight (PointLight 0.38/12 & 0.24/10, hangat) + exhaust fan.
  - Skirting teal, cermin + lampu cermin (PointLight 0.14/6), bidet sprayer, aksesori wastafel (sabun, cup, sikat) + tempat sikat toilet, handuk gantung + handuk tangan, tiang shower + rak + 3 botol, water heater, keset, keranjang cucian.
  - Recolor: lantai (168,166,158), dinding keramik (216,220,216), cap teal (104,138,146), shower panel putih/kaca transparan 0.74–0.78, chrome terang.
  - Khusus 1C: wastafel asli +1.35 rz; aksesori `Mir_/Sink_*` ikut +1.35; tempat sikat toilet digeser ke rz 0.62.

## Catatan Penting & Utang Pekerjaan
- **Wajib Ctrl+S** setelah tiap revisi; jangan anggap memori Studio sudah tersimpan ke disk.
- **Rebuild `KamarX_BathRev` (8 folder)** sesuai spesifikasi di atas.
- **Tahap 4–6 belum jalan:** lighting ilusi/horor, audio, multiplayer penuh, AI BFS, story; `IllusionProps` masih berisi dekorasi + NPC.
- **Laundry:** sisa opsi polish (bukan blocker): whiteboard antrian dihapus user, bisa ditanya bila mau dipasang lagi di lokasi lain; panel/twin-tub sudah bersih.
- **Tahap 3 selesai & terverifikasi:** furnitur, clue Hari 1–5 (Dapur meja makan, Gudang, Jemuran, Kamar 2C, meja Raka), PosSatpam, Parkiran, DapurRev, Laundry.
- **File project:** `MEMORY.md`, `PLAN.md`, `docs/architecture.md`, `docs/visual-atmosphere.md`, `docs/workspace-layout.md`, `docs/gameplay-integration.md`; `studio-snapshot/` belum mencerminkan revisi terbaru.

## Revisi Nama Kos: KOS PUTRA MELATI -> KOS SKIBIDAV (1 Jan 2027, memori Studio belum disimpan)

- **Permintaan user:** "ganti nama kosnya jadi kos skibidav". (Permintaan sebelumnya - NPC aktivitas di luar kamar + saling ngobrol antar NPC - dikerjakan pada revisi "NPC World" di bawah.)
- **Instance MCP aktif:** `instance:r8q-s0j` (place 87340930045435 "Testing", peer edit); `instance:hb4-vhm` sudah tidak terhubung. Semua perubahan hanya di memori Studio - **user perlu Ctrl+S**.
- **Teks diganti (16 TextLabel; semua `TextScaled=true` sehingga panjang teks baru aman):**
  - `Workspace.KosanExterior.Papan.Papan_Parkir.Board.SignGui`: "KOS SKIBIDAV  -   PARKIR RAPIH  WOI".
  - `Workspace.Floor1.DapurRev.Sign_Plaque.PlaqueGui.Subtitle`: "KOS SKIBIDAV".
  - `Workspace.IllusionProps.NPC.NPC_Satpam.Head.NPCNameTag.RoleLabel`: "Satpam Kos Skibidav".
  - `Workspace.PosSatpam.Struktur.Pos_North_Plaque.SignGui.Line2`: "KOS SKIBIDAV".
  - `Workspace.PosSatpam.Pos_PapanNama.Backing.SignGui` dan `SignGuiBack` (masing-masing 2 label): "KOS SKIBIDAV" + "RUMAH KOST SKIBIDAV  -  AMAN & NYAMAN".
  - `Workspace.PosSatpam.Pos_PapanAturan.Board.SignGui`: "ATURAN KOS SKIBIDAV".
  - `Workspace.Floor3.TempatLaundry3.PapanNama.*`: "KOS SKIBIDAV  -  LANTAI 3  -  KHUSUS PENGHUNI" (PapanUtama), "KOS SKIBIDAV  -  LANTAI 3" (PapanAturan), "KOS SKIBIDAV - LANTAI 3" (PapanAreaCuci).
  - `ServerStorage.AssetCatalog.Papan_Nama.Backing.SignGui` (2 label), `AssetCatalog.Papan_Aturan.Board.SignGui`, `AssetCatalog.Papan_Parkir.Board.SignGui`: teks katalog ikut diganti agar clone berikutnya konsisten.
- **Config.Source:** `NPC_Satpam.Role` "Satpam Kos Putra Melati" -> "Satpam Kos Skibidav"; ditambah `Config.Game.KosName = "Kos Skibidav"`; `Config.Source` 31375 -> 31399 char. `KosanMpServer` (12.723) & `KosanMpClient` (36.686) tidak diubah (role dibaca dari Config).
- **Verifikasi edit mode:** sisa teks "Melati"/"Kost Putra"/"Kos Putra" di seluruh TextLabel = **0**; sisa di script = **0**; workspace BaseParts 8322, unanchored **0**; `AINodes=107`, `N_Dapur_D` (24.00,3.60,1.50); `PosSatpam=507`, `ParkirRev=534`, `Parkir_Bin=5`, `DapurRev=233`; `Stairs_F1F2/F2F3` 195/195; `Model=10`; NPC 9; kamera `Custom` FOV 70.
- **Verifikasi playtest (server + client-1):** Config termuat (`KosName=Kos Skibidav`, `NPC_Satpam.Role=Satpam Kos Skibidav`); nametag runtime `NPC_Satpam.Head.NPCNameTag.RoleLabel = "Satpam Kos Skibidav"` dan `ActivityLabel` tetap jalan ("Lagi: ngawasi halaman"); 0 entri log `KosanMp`/`error`; screenshot papan parkir menampilkan "AREA PARKIR KENDARAAN / KOS SKIBIDAV - PARKIR RAPIH WOI".
- **Sisa:** Revisi **BathRev masih belum dibangun ulang**; menunggu "lanjut".

## Revisi NPC World: Aktivitas Luar Kamar + Ngobrol Antar NPC (1 Jan 2027, memori Studio belum disimpan)

- **Permintaan user:** "buat npcnya aktivitas diluar kamar dan bisa saling ngobrol antar npc" (lanjutan setelah rename Kos Skibidav).
- **Instance:** `instance:r8q-s0j` (place 87340930045435). Semua perubahan ada di memori Studio - **user perlu Ctrl+S**.
- **Config (`ReplicatedStorage.KosanShared.Config.Source`, 953 baris / 39.340 char, compile=true):** blok `Config.NPCWorld` (marker `-- Revisi NPC 5`): 15 `Spots` (selasar/meet/talk/cook/wash per lantai), 8 `Outings` untuk 8 penghuni (NPC_1A..NPC_3B), 3 `Pairs` (1A-1C, 2B-2C, 3A-3B) dengan daftar kalimat obrolan.
- **Server (`ServerScriptService.KosanMpServer`, 792 baris, compile=true):** direktur `NPC WORLD (Revisi NPC 5)`:
  - Publish data rumah (`KosanShared.NpcHomeData.<NPC>` = `RootCF` + `CFrameValue` per part, dibuat runtime) agar client tahu pose duduk asli setelah root dipindah server.
  - Fase per NPC: `home -> rise (0.35 s) -> toSpot (jalan ikut path) -> atSpot (yaw spot) -> toHome -> finishHome`; siklus 84 s, kecepatan 9.5, tick 0.05 s; aturan rigid `part.CFrame = rootCF * localRest[part]`, semua part tetap `Anchored=true`.
  - Atribut runtime pada model: `WorldActive`, `WorldLabel`, `WorldKind`, `Standing`, `Walking`, `TalkPartner`, `TalkLine`, `TalkLineSeq`; dialog pemain (`Chatting`) mem-pause aktivitas dunia.
  - Pintu otomatis: `updateNpcDoor` buka `applyDoorState` saat NPC dalam 4.6 stud dari hinge, tutup saat >5.2 stud; animasi berhenti saat `Chatting`.
  - `updatePairs`: pasangan berdiri di spot `atSpot`, saling `TalkPartner`, ganti kalimat tiap 3.2 s (setelah habis berhenti sampai pasangan bubar).
- **Client (`StarterPlayer.StarterPlayerScripts.KosanMpClient`, 1560 baris, compile=true):** refactor rig root-local + pose berdiri/jalan:
  - `registerRig` membaca `NpcHomeData` (root & localRest asli) lalu menghitung pose `stand` (kaki R15/R6 diluruskan, lengan menggantung, koreksi tinggi Raka) dan `LegRig` per sendi; `applyArm` kini root-local; `scanRigs`/`applyRig` memakai `rootCF` live dari server (smooth rate 16, snap bila >8 stud).
  - `updateRigAI`: blend `standBlend`/`walkBlend`, ayunan kaki & lengan saat jalan (`walkPhase` 8.6 rad/s), pose aktivitas berdiri (`talk/listen/cook/wash` + pose lama), kepala menoleh ke partner/pemain, emote server tetap jalan, label nametag memakai `WorldLabel` saat di luar kamar.
  - Gelembung obrolan client-side `Head.NPCSpeechBubble` (BillboardGui 300x78, `Bubble.SpeechLabel`) tampil saat `TalkLine` terisi, sembunyi saat kosong (tidak ikut ter-render di `capture_screenshot`).
- **Verifikasi playtest (server + client-1):**
  - Config runtime memuat `NPCWorld` (15 spot); NPC keluar kamar sesuai jadwal (contoh teramati: 1A/1C ngobrol di dapur, 2B/2C di selasar lt.2, 3A/3B di selasar lt.3, 1B/2A/3A berjalan di selasar); atribut `Standing/Walking/WorldActive/WorldLabel/WorldKind` terisi benar.
  - Pintu otomatis terverifikasi: `Door_Kamar1A, 3A, 2A, 2C, 2B, Room3B, 1B` sempat `IsOpen=true` lalu tertutup lagi (`false` semua di akhir); 0 error.
  - Dialog pemain tetap jalan: prompt NPC saat di luar kamar membuka dialog (`Chatting=true`, `ChatUserId` terisi, emote `wave` seq=1), `advance/close` menutup sesi.
  - Pair chat: `NPC_1A`/`NPC_1C` saling `TalkPartner`, `TalkLine` bergiliran, `NPCSpeechBubble.Enabled=true` dengan teks kalimat di speaker; screenshot memperlihatkan dua NPC berdiri berhadapan di dapur dengan postur benar (tidak ada bagian mengambang).
  - Log runtime `KosanMp`/`error` = kosong.
- **Verifikasi edit mode (regresi):** workspace BaseParts **8322**, unanchored **0**, stray Lua/Sound/VehicleSeat **0**; `AINodes` **107**; `N_Dapur_D` (24.00,3.60,1.50); `PosSatpam` **507**, `ParkirRev` **534**, `Parkir_Bin` **5**, `DapurRev` **233**, `Stairs_F1F2/F2F3` **195/195**, `Model` **10**; NPC **9** (`NPC_2D` tidak ada); `AssetCatalog` 64 anak/1016 part, `CreatorAssets` 34/577; `KosanRemotes` = `DialogueAction`,`DialogueSync`; 8 `Door_*` `IsOpen=false`; `NpcHomeData` tidak tersisa di edit mode; kamera `Custom` FOV 70.
- **Sisa:** Revisi **BathRev (8 folder `KamarX_BathRev`) masih belum dibangun ulang**; menunggu "lanjut".
