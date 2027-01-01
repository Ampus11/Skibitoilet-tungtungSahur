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
- **NPC/Dialog:** `KosanMpServer` + `KosanMpClient` + `KosanShared.Config`; remotes `KosanRemotes.DialogueAction`/`DialogueSync`; `KosanDialogueGui`; prompt `NPCChatPrompt` di UpperTorso/Torso; nametag BillboardGui di `Head.NPCNameTag` (290×64, Name/Role/Activity, teks satu baris ukuran tetap). Aktivitas NPC visual client-side (label + pose lengan/kepala).
- **AI:** `Workspace.AINodes` 107 node (BFS 1 komponen); legacy logic Tahap 5.
- **Asset:** `ServerStorage.AssetCatalog` (64 model) + `CreatorAssets` (34: 21 `SRC_*`, 13 `CS_*`). Aset pihak ketiga Creator Store diblokir; hanya aset resmi Roblox yang bisa dipakai.

## Kondisi Workspace Terkini (31 Des 2026)
- **BaseParts ±7349**, unanchored **0**; stray Lua/Sound/VehicleSeat di luar F1-75/F1 Kit = 0.

### NPC — 9 penghuni (Workspace.IllusionProps.NPC)
| NPC | Nama | UID | Peran | Pose |
|---|---|---|---|---|
| NPC_1A | mussid | 1085149819 | Penghuni 1A — Anak Teknik Sipil | chair |
| NPC_1B | ujan | 1640192240 | Penghuni 1B — Anak Sastra (R6) | bed |
| NPC_1C | hilderan | 1216448336 | Penghuni 1C — Penjaga Dapur | chair (kursi belajar Kamar 1C; **home root 7.300,3.655,-3.730**, look +Z) |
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

## Revisi Animasi & Kegiatan NPC Natural + Alfamart (1 Jan 2027, memori Studio belum disimpan)

- **Permintaan user:** NPC keluar kamar & sebagian keluar kos (Alfamart / tempat cuci / dapur) dengan aktivitas bervariasi; Hilderan (NPC_1C) jangan terus di dapur — pagi di dapur, lalu balik mandi/tidur/keliling; plus laporan bug "pas jalan ni nama2 nge glitch2 gitu" (nametag tumpang tindih saat NPC jalan).
- **Instance:** `instance:r8q-s0j` (place 87340930045435). Semua perubahan ada di memori Studio - **user perlu Ctrl+S**.
- **Animasi NPC natural (client-side, non-repetitif):** `activityPose` pakai value-noise + micro-action non-berulang (varian per `activityPose` sleep/bath/laundry/cook/dll), stride jalan bervariasi, varian pose ngobrol per `TalkLineSeq`; sendi lengan/kaki diambil dari `RigAttachment` R15 asli; R6 pakai `AccessoryWeld`; aksesori kepala (topi `Goth Captain Hat Handle`) dikunci rigid ke Head lewat `headAcc` (`{ rp, rel }` di `registerRig`, diterapkan di akhir `updateRigAI`) — terverifikasi close-up topi ikut kepala.
- **Sapaan & gelembung:** `GREET_LINES` 8 varian + `triggerGreet` (wave) saat NPC didekati pemain atau dialog dimulai (server emote `"wave"`); gelembung tidur "Zzz...". Gelembung bicara `Head.NPCSpeechBubble` 232×64, `AlwaysOnTop=false`, `MaxDistance=24`, `TextSize=13`, hanya tampil dalam radius `SPEECH_MAX_DIST+1.5`; nametag 290×64 (revisi follow-up: sebelumnya 230×62), `AlwaysOnTop=false`, `MaxDistance=20` (tidak menutupi HUD).
- **Anti-overlap nametag (`updateNameTags` di `KosanMpClient`, 2209 baris, compile=true) — versi final setelah follow-up user (lihat bagian "Follow-up Perbaikan Nametag"):** `styleNameTag(tag)` menyeragamkan semua 9 nametag: `Size=290×64`, `AlwaysOnTop=false`, `MaxDistance=20`, NameLabel 17px / RoleLabel 12px / ActivityLabel 12px, `TextScaled=false`, `TextWrapped=false`, `TextTruncate=AtEnd`, posisi 0.00/0.41/0.68 dengan tinggi 0.40/0.265/0.30. Semua teks terpanjang terukur muat: role maks 251px ("Penghuni Kamar 1C - Penjaga Dapur Bersama"), aktivitas maks 200px ("Lagi: ngobrol sama Hilderan di dapur") dalam lebar 290px. `updateNameTags` pakai histeresis (`margin` 0.35 untuk tag tampil, 0.05 untuk tag tersembunyi) + tie-break alfabetis nama NPC saat kedalaman sama (`|dz|<=0.35`) + hanya tag dengan `dist<19.5` yang boleh menyembunyikan tag lain + kotak tumpang `|dx|<285`, `|dy|<66`. **Verifikasi runtime:** pasangan NPC_2B & NPC_2C (jarak 2.68) — tampak tegak lurus (z sama 10.01): 2B `En=true`, 2C `En=false`; 2B lebih dekat: 2B tampil/2C sembunyi; 2C lebih dekat: 2C tampil/2B sembunyi; kembali tegak lurus: 2B tampil/2C sembunyi (konsisten, tanpa kedip); kamera 26 stud (di luar MaxDistance): semua `En=true`; kamera menjauh: 9/9 `Enabled=true` (0 hidden); audit 9 tag runtime `aotBad=0 maxdBad=0 sizeBad=0 truncBad=0`; 0 error log.
- **Server (`ServerScriptService.KosanMpServer`, 968 baris, compile=true):**
  - Pathing multi-lantai: waypoint `{x,z}` atau `{x,z,floorY}`; `stepToward(rec,x,z,targetY,dt)`; `beginOuting` set `rec.floorY = spot.floorY`; `toSpot`/`toHome` pakai `target[3] or rec.floorY` +3.0.
  - Multi-pintu: `spot.doors = {nama...}` → `rec.doorCtx` list `{door,state,near,opened}`; `updateNpcDoor` loop semua; `finishHome` menutup pintu yang dibuka; pintu tetap `applyDoorState` (atribut `IsOpen` di model & daun).
  - Gerbang otomatis: `registerGateLeaf(modelName, hinge, hingeSign, anchor)` manual (tanpa `Leaf`/tag) untuk `Gerbang_DaunKiri` (hinge -15.83,3.3,54.5 sign -1) & `Gerbang_DaunKanan` (hinge -5.07,3.3,54.64 sign +1), keduanya `anchor=(-10.5,3.3,54.5)`, `prompts={}` (hanya auto NPC). `updateNpcDoor` memakai `state.anchor or state.hinge` supaya daun kiri (jarak hinge 5.33 dari lintasan) tetap terpicu ≤4.6 / tutup >5.2.
  - Encounter lorong acak (6 dua-baris, range 5.5, siap 0.1 s, peluang 0.6, `encT=4.2`, ganti pembicara +1.9 s, cooldown 26–38 s / gagal 12–20 s) — `WorldKind="talk"`, `WorldLabel="ngobrol sebentar di lorong"`; pair cleanup tidak menghapus `TalkPartner` saat `encT>0`. Tetap berfungsi (terlihat sebagai jeda 4.2 s saat 1A & 1C pulang bareng dari dapur).
- **Config (`ReplicatedStorage.KosanShared.Config.Source`, 1030 baris, compile=true):**
  - `NPCWorld` kini **23 Spots**: `selasar1A, meet1A, alfamart1A, selasar1B, alfamart1B, cook1C, wash1C, meet1C, bath1C, keliling1C, selasar2A, selasar2B, meet2B, selasar2C, meet2C, jemuran2C, selasar3A, meet3A, laundry3A, selasar3B, meet3B, bath2A, laundry3B`. Semua path 1C (`cook1C/wash1C/meet1C/bath1C/keliling1C`) sekarang berangkat dari kursi Kamar 1C lewat pintu kamar (1.9,0.3) → selasar → bukaan dapur (x≈21,z 0..0.6), atau ke KM 1C lewat pintu `Door_Kamar1C_Bath` (-0.6,-7.7).
  - Rute luar (`ruteLuar`): keluar F1 lewat celah pilar x=-27 (z 8.0..8.6) → turun ke halaman (y 0.6→0.0) → jalur barat x=-31.5 (z 12..39) → (-30.6,38.5) → (-23,41.2) → (-15,43) → (-10.5,45.5..54.5) → gerbang (z 54.5) → jalan (z 57.2..63) → trotoar → pintu toko (-10.5,64.8, y 0.2) → spot Alfamart (-10.5,67.2, y 0.2, yaw +π/2 menghadap rak kiri).
  - `Outings` baru/berubah: **NPC_1A** `16–26 selasar1A write "nggambar denah di selasar"`, `28–56 meet1A listen pair f1_dapur`, `65–82 alfamart1A shop "beli minuman di Alfamart"`; **NPC_1B** `14–32 alfamart1B shop "jajan ke Alfamart"`, `46–56 selasar1B read`, `61–71 selasar1B think`; **NPC_1C** `15–27 cook1C "masak sarapan di dapur"`, `28–56 meet1C pair f1_dapur`, `60–68 bath1C bath "mandi di kamar mandi"`, `70–83 keliling1C walk "jalan sore keliling komplek"` (jalan keluar F1 x=-27 → jalur barat → berhenti di -31.5,33 lalu pulang; pulang melewati wrap siklus dan tiba di kamar ~t=7 siklus berikutnya); **NPC_2C** tambah `68–78 jemuran2C laundry "beresin jemuran di area jemur"` (F2 x=20, z 4.5→-1.9); NPC lain tetap.
  - `Pairs.f1_dapur` dipangkas dari 8 → **5 baris** (supaya selesai sebelum stop 56); `f2_selasar` 7 & `f3_selasar` 7 baris tetap. `Speed=9.5, Cycle=84, TalkInterval=3.2` tetap.
  - `Activities.NPC_1C` diganti: `eat "makan di kamar" 15s`, `sleep "tidur siang di kamar" 28s`, `phone "buka resep di HP" 10s`, `think "istirahat di kamar" 8s` (label lama "makan malam di dapur"/"ngecek stok Indomie" dihapus).
- **Relokasi NPC_1C (disengaja):** home root pindah dari kursi dapur (25.489,3.200,-3.025) ke kursi belajar **`Kamar1C_Kursi`** → root **(7.300,3.655,-3.730)**, look (0,0,1) +Z (menghadap meja), right (-1,0,0); 19 BasePart ditransformasi di edit mode; root lama tidak berlaku lagi. Screenshot: Hilderan duduk di kursi Kamar 1C menghadap meja belajar, nametag "hilderan / Penghuni Kamar 1C - Penjaga Dapur Bersama", label home "Lagi: buka resep di HP".
- **Bangunan baru - Alfamart (`Workspace.KosanExterior.Alfamart`, Model, 219 part, semua anchored, 0 Script/LocalScript/Sound/Prompt/VehicleSeat/ParticleEmitter/Constraint):** folder `Struktur`, `Fasad`, `Interior`, `Lampu`. Bbox center (-8.0,5.8,68.2) size (21.8,11.6,12.7); footprint x[-18.4..2.4] z[62.7..74.0] di selatan jalan (sebelumnya kosong). Lantai toko top y=0.2 (tile keramik 2 warna), trotoar top y≈0.10, dinding tinggi 10.8, atap 11.3; fasad: papan nama kuning 15×2.6 (SurfaceGui `PapanNamaGui` di face Front/-Z) teks "ALFAMART" merah + "MINI MARKET - BUKA 24 JAM" biru, kanopi strip merah/kuning 6 segmen (y 6.4), kaca depan, pintu masuk bukaan x -12.1..-8.9 (tiang navy); interior: 2 gondola (`RakKiri` x=-14.6, `RakKanan` x=-6.0; rak + produk warna-warni), meja kasir navy + mesin/layar neon, kulkas minuman kaca belakang + rak & botol, promo, 6 lampu plafon neon + 2 PointLight `CahayaToko`. (Build awal 183 part berskala terlalu pendek diganti build 219 part ber-skala karakter.) Screenshot eksterior (dari gerbang & dari jalan) dan interior terverifikasi.
- **Verifikasi playtest (server + client-1, 2+ siklus 84 s):**
  - **NPC_1A:** selasar1A atSpot (-27.5,4.5) → meet1A di dapur (20.4,-3.4) pair dgn 1C → pulang → `alfamart1A`: jalan keluar x=-27, gerbang terbuka saat dekat lalu tertutup, tiba di Alfamart **(-10.5,3.2,67.2)** `walk=false`, pulang setelah stop, melewati wrap saat `toHome` dan tiba di kamar ~t=9 siklus berikutnya (atribut `WorldActive=false`), lalu selasar1A lagi.
  - **NPC_1B:** `alfamart1B` start 14 → tiba Alfamart (-10.5,3.2,67.2) atSpot ±5 s → pulang lewat gerbang → tiba kamar ~t=46 → lanjut selasar1B.
  - **NPC_1C (Hilderan):** `cook1C` atSpot dapur **(16.6,3.6,-11.2)** → pulang ke kursi (7.3,-3.7) → `meet1C` (23.2,-3.4) ngobrol dgn 1A (5 baris bergiliran tiap 3.2 s terverifikasi di `TalkLine`: "Hilderan, Indomie-nya..." → "Ada, tapi jangan..." → "Sip. Eh..." → "Denger. Katanya..." → "Hah? Jangan nakut-nakutin...") → pulang → `bath1C` atSpot KM 1C (-0.6,3.6,-11.5) (`Door_Kamar1C_Bath` buka/tutup) → `keliling1C` atSpot (-31.5,3.0,33.0) → pulang (wrap saat toHome, tiba kamar ~t=7.8 siklus berikutnya).
  - **Gerbang:** `Gerbang_DaunKiri` & `Gerbang_DaunKanan` `IsOpen=true` saat NPC lewat (terpantau 4× : 1A keluar, 1A masuk, 1B keluar, 1B masuk) lalu `false` lagi; tidak ada daun menghalangi lintasan x=-10.5.
  - **Pintu auto terverifikasi buka/tutup:** `Door_Kamar1A, 1B, 1C, 1C_Bath, 2A, 2A_Bath, 2B, 2C, 3A, Room3B`; semua tertutup lagi di akhir pengamatan.
  - **Pair f2_selasar (2B/2C)** bergiliran tiap ~3.2–3.4 s (log `TalkLine` 4 baris pertama) lalu selesai & `TalkPartner` dibersihkan.
  - **Log runtime:** filter `Kosan`, `ttempt`, `Stack`, `rror` → 0 error dari script game (hanya warning aset/sound lama & MCP).
- **Verifikasi edit mode (regresi akhir, setelah playtest dihentikan):** BaseParts total termasuk Terrain **8541** / non-Terrain **8540** (naik +219 dari 8321/8322 = Alfamart), unanchored non-Terrain **0**, unanchored di luar F1-75/F1 Kit **0**, stray Script/Sound/VehicleSeat **0**; `AINodes` **107**; `N_Dapur_D` (24.00,3.60,1.50); `PosSatpam` **507**; `ParkirRev` **534** (Kanopi 258, Motor 199, Stopper 15); `Parkir_Bin` **5**; `Stairs_F1F2/F2F3` **195/195**; `Floor1.DapurRev` **233** (5 PointLight, part `Pendant*` 9); `AssetCatalog` 64/1016; `CreatorAssets` 34/577; `KosanRemotes` = `DialogueAction, DialogueSync`; `Workspace.Model` 10; NPC **9** (`NPC_2D` tidak ada); `Door_*` model 20, semua `IsOpen=false` di edit mode (gerbang belum punya atribut di edit); `KosanShared` = `Config, RoomCore` (`NpcHomeData` tidak tersisa); `IllusionRadio` pivot (29.07,2.75,-5.80); `Pot_Selasar_F1_4` (33.00,0.75,2.00); 9 model `Door_*_Bath`; `NPC_1C` root (7.300,3.655,-3.730) 19 part; `Kamar1C_Kursi` utuh; kamera edit **Custom FOV 70**; compile: server 968 / client **2209** (setelah follow-up nametag) / config 1030 baris.
- **Sisa / catatan:** Revisi **BathRev (8 folder `KamarX_BathRev`) masih belum dibangun ulang**. Catatan perilaku: saat 1A & 1C pulang bareng dari dapur (stop 56) ada peluang encounter lorong 4.2 s → 1A kadang baru mulai `alfamart1A` ~t=69 sehingga waktu di toko tinggal ±1–2 s (di siklus tanpa encounter ±5 s). Semua jendela outing tetap selesai sebelum wrap / berlanjut benar saat `toHome`. Menunggu "lanjut".

## Follow-up Perbaikan Nametag Saat NPC Berjalan (1 Jan 2027, memori Studio belum disimpan)

- **Laporan user:** kirim screenshot Hilderan berjalan di selasar — teks nametag (role & aktivitas) tampak terpotong/meluber dan nametag ikut tertutup topi/kepala saat berjalan ("nama-nama nge glitch").
- **Akar masalah:** (1) nametag 230×62 dengan `TextScaled+TextWrapped` membuat baris role/aktivitas yang panjang (247–251px) tampak meluber dari kotak tag; (2) `AlwaysOnTop=false` membuat label tertutup topi/kepala NPC sendiri saat dekat kamera (teks "Lagi: ..." kedip tertutup topi saat kepala bergoyang); (3) anti-overlap lama memakai ambang keras 0.35 stud tanpa histeresis sehingga tag bisa kedip saat dua NPC berjalan sejajar; (4) tidak ada tie-break saat dua NPC tepat sama jarak dari kamera (tag saling tumpang tindih).
- **Perbaikan (`KosanMpClient` 2209 baris, compile=true; semua 9 tag di edit mode ikut disetel):**
  - `styleNameTag(tag)` + `ensureActivityLabel`: semua nametag **290×64**, `AlwaysOnTop=false`, `MaxDistance=20`; NameLabel 17px, RoleLabel 12px, ActivityLabel 12px; `TextScaled=false`, `TextWrapped=false`, `TextTruncate=AtEnd`, satu baris; posisi 0.00/0.41/0.68 tinggi 0.40/0.265/0.30.
  - `StudsOffset.Y` dinaikkan **+0.55 stud** di 9 model (2A 1.80, Satpam 2.06, 3B 1.80, 3A 2.14, 1C 2.03, 2B 2.20, 1A 2.93, 1B 1.98, 2C 2.36) supaya seluruh teks duduk di atas topi/rambut dan tidak terhalang geometri NPC sendiri walau `AlwaysOnTop=false` (HUD tetap tidak tertutup).
  - `updateNameTags` di RenderStepped: histeresis `margin` 0.35 (tag tampil → sembunyi bila ada tag lebih dekat) / 0.05 (tag tersembunyi tetap sembunyi); tie-break alfabetis nama NPC saat `|dz|<=0.35`; hanya tag dengan `dist<19.5` yang boleh menyembunyikan tag lain; kotak tumpang `|dx|<285`, `|dy|<66`.
- **Verifikasi runtime (playtest baru, server + client-1):**
  - **Layout & ukuran teks:** NPC_1B & NPC_1C (role terpanjang) — NameLabel abs 290×25.6 `tb 64×17`; RoleLabel abs 290×17 `tb 247×12` ("Penghuni Kamar 1C - Penjaga Dapur Bersama"); ActivityLabel abs 290×19.2 `tb 193×12` ("Lagi: ngobrol sama Mussid di dapur"); `TextScaled=false` semua. Audit 9 tag runtime: `aotBad=0 maxdBad=0 sizeBad=0 truncBad=0`. Screenshot follow-cam 4.4 stud di belakang NPC_1B (berjalan ke Alfamart) dan NPC_1C (berjalan ke dapur): nametag 3 baris rapi di atas kepala/topi, tidak terpotong, tidak tertutup topi.
  - **Anti-overlap (pair NPC_2B & NPC_2C, jarak 2.68 stud):** kamera tegak lurus jarak 10 stud (z sama 10.01): 2B `En=true` / 2C `En=false`; dibuat 2B lebih dekat: 2B tampil / 2C sembunyi; dibuat 2C lebih dekat: 2C tampil / 2B sembunyi; kembali tegak lurus: 2B tampil / 2C sembunyi (konsisten, tanpa kedip); kamera 26 stud (di luar `MaxDistance`): semua `Enabled=true`; kamera menjauh: 9/9 `Enabled=true`, 0 hidden.
  - **Log runtime:** filter `Kosan`, `Stack`, `ttempt`, `rror`, `NameTags`, `NameLabel` → 0 error script game.
- **Regresi edit mode setelah playtest dihentikan:** BaseParts total **8541** / non-Terrain **8540**, unanchored non-Terrain **0**, unanchored luar F1-75/F1 Kit **0**, stray Script/Sound/VehicleSeat **0**; `AINodes` **107**; `PosSatpam` **507**; `ParkirRev` **534** (258/199/15); `DapurRev` **233**; `Alfamart` **219**; `AssetCatalog` **64/1016**; `KosanRemotes` `DialogueAction, DialogueSync`; `KosanShared` `Config, RoomCore`; `Door_*` model 20 semua `IsOpen=false`; 9 nametag `ok=true`; kamera edit **Custom FOV 70**; compile server **968** / client **2209** / config **1030** baris. Menunggu "lanjut".

## Revisi Perbaikan NPC + Karakter Pemain R6 (1 Jan 2027, memori Studio belum disimpan)

- **Permintaan user:** "perbaiki tiap npc, dan buat karakter pemain dalam bentuk R6" (dua screenshot clipboard menampilkan avatar R15 pemain: rambut pink/putih, halo, sayap, veil, gaun putih).
- **Instance:** `instance:r8q-s0j` (place 87340930045435). Semua perubahan ada di memori Studio — **user perlu Ctrl+S**.
- **Audit 9 NPC:** sehat & dipertahankan — `NPC_1B` (R6), `NPC_2B` (R6), `NPC_2C` (R6), `NPC_1C` (R15, rambut hitam panjang + seifuku putih/biru), `NPC_3A` (R15 chibi), `NPC_Satpam` (R15 Makoto + `Seragam` 21 part, utuh), `NPC_1A` (R15 lengkap: jaket biru + mahkota/antlers/kacamata pixel, dipertahankan). Rusak & di-rebuild: **`NPC_2A` (hosshim)** sebelumnya R15 tanpa baju (rainbow) skala 0.7; **`NPC_3B` (Raka)** sebelumnya blob R15 (body package custom) — keduanya kini **R6**.
- **Rebuild `NPC_2A` & `NPC_3B` (R6, via `CreateHumanoidModelFromDescription` + HD kustom; backup `.rbxm` di folder temp):**
  - `NPC_2A` hosshim: **8 BasePart** (7 tubuh R6 + 1 handle rambut), kaos oranye + dasi hitam (Shirt `6245589817`), celana gelap (Pants `144076760`), rambut spiky pirang (`376524487`), kulit (240,214,184). Root tepat **(-33.30, 15.62, -4.00)** look +Z.
  - `NPC_3B` Raka: **9 BasePart** (7 tubuh R6 + 2 handle aksesori), sweter hitam pinstripe (Shirt `12652551305`), celana kotak-kotak biru (Pants `398634487`), rambut hitam acak-acakan (`101275379316223`), `NerdGlasses` (`301820724`), kulit pucat (229,228,223). Root tepat **(39.30, 27.8948, -4.00)** look +Z.
  - Nama, atribut (`AvatarUserId`, `CatalogStage`, `DisplayName`, `IllusionProp`, `NPCType`, `Pose`, `Room`) dipertahankan; ditambah `AvatarType=RobloxR6`; `NPCNameTag` 290×64 ikut pindah (offset Y 1.80 keduanya); `PrimaryPart=HumanoidRootPart`; `Animate` & decal `roblox` kosong dibuang; semua BasePart `Anchored=true`, `CanTouch=false`, `CanCollide` hanya Torso, handle aksesori `Massless=true`; Humanoid `HipHeight=0`, display 100.
  - `ServerStorage.AssetCatalog.NPC_Raka` diganti clone baru dari `NPC_3B` (**9 BasePart / 68 descendants**, signature part identik dengan `NPC_3B`); KTM Raka tetap pakai uid `4881388101`.
  - Catatan teknis: posisi handle aksesori R6 di-snap ke `Part1.CFrame * C1 * C0:Inverse()` sebelum anchoring, setelah `PivotTo` ke root asli; jangan anchor dulu sebelum `PivotTo` (weld aksesori bisa lepas).
- **Karakter pemain R6 (tanpa ubah Avatar Settings yang tidak bisa diakses via MCP):**
  - `StarterPlayer.StarterCharacter` baru: model R6 kosong hasil `CreateHumanoidModelFromDescription` (7 BasePart tidak anchored + `Humanoid` RigType R6 `HipHeight=0` + `Animate` LocalScript + `BodyColors`), HD sementara dibuang; `StarterPlayer.LoadCharacterAppearance=false`.
  - `ServerScriptService.KosanPlayerR6` baru (**Script 42 baris**): di `PlayerAdded` (dan pemain yang sudah ada) + `CharacterAdded`, ambil `Players:GetHumanoidDescriptionFromUserId(player.UserId)` lalu `Humanoid:ApplyDescription(desc)` dengan `pcall` + `warn`; hanya untuk R6.
  - **Verifikasi playtest (server + client-1):** spawn pertama & respawn `LoadCharacter()` → `RigType=R6`, body `Head,Torso,Left Arm,Right Arm,Left Leg,Right Leg,HumanoidRootPart`, Shirt `6837321320`, Pants `6837300833`, 6 aksesori avatar (WhiteThinHalo, lemuenFinalAccessory, skirt, exusiai2, veil3, Anime Girl Hairstyle), `HipHeight=0`, Health 100; 0 error `KosanPlayerR6`; 9 NPC hidup (5 R6 / 4 R15), `NPC_2A` & `NPC_3B` baru R6 + nametag; screenshot player & NPC 2A/3B terverifikasi. (Warning log hanya aset/sound lama non-game-script.)
- **Regresi edit mode (setelah playtest dihentikan):**
  - Workspace BaseParts total **8518** (termasuk Terrain) / **8517** non-Terrain; turun 23 dari 8541 — **−18** dari rebuild NPC (`NPC_2A` 16→8, `NPC_3B` 19→9) dan **−5** sudah ada sebelum penggantian NPC di sesi ini (semua grup target lain tetap persis).
  - `Workspace.unanchored=0`; stray Lua/Sound/VehicleSeat di luar `F1-75`/`F1 Kit` = **0**; `AINodes` **107**; `N_Dapur_D` (24.00,3.60,1.50); `PosSatpam` **507**; `ParkirRev` **534** (Kanopi 258, Motor 199, Stopper 15); `Parkir_Bin` **5**; `Stairs_F1F2/F2F3` **195/195**; `Floor1.DapurRev` **233** (5 PointLight, BasePart `Pendant*` 9); `Alfamart` **219**; `Workspace.Model` **10**; `CreatorAssets` **34/577**; `AssetCatalog` **64 anak / 1006 BasePart** (turun 10 dari 1016 = `NPC_Raka` 19→9); `KosanRemotes` `DialogueAction, DialogueSync`; `KosanShared` `Config, RoomCore`; `Door_*` model **20** semua `IsOpen=false`; 9 model `Door_*_Bath`; 9 nametag `ok=true`; `NpcHomeData` tidak ada di edit mode.
  - Preservasi: `NPC_1C` root (7.300,3.655,-3.730) 19 part; `Kamar1C_Kursi` ada; `NPC_Satpam.Seragam` 21 part; `IllusionRadio` pivot (29.07,2.75,-5.80); `Pot_Selasar_F1_4` pivot (33.00,0.75,2.00); 2 folder top-level `F1 Kit` dengan `FOV-StarterCharacterScripts`. Catatan: `ServerStorage.__Rojo_SessionLock` sudah tidak ada saat pengecekan (ServerStorage kini hanya `AssetCatalog`, `CreatorAssets`); `ServerStorage._R6Template` sisa sementara dibersihkan.
  - `StarterCharacter` 7 BasePart (tidak anchored, memang template spawn) RigType R6 + `Animate`; `KosanPlayerR6` ada; NPC **9** = 5 R6 (`NPC_1B, 2B, 2C, 2A, 3B`) + 4 R15 (`NPC_1A, 1C, 3A, Satpam`), semua part anchored; kamera edit **Custom FOV 70**; script game tidak diubah (server 968 / client 2209 / config 1030 baris).
- **Sisa / utang:** permintaan sebelumnya **atap parkiran (`ParkirRev.Kanopi`) dibentuk ulang & ditinggikan belum dikerjakan**; rebuild `KamarX_BathRev` (8 folder) masih tertunda. Menunggu "lanjut".

## Follow-up Perbaikan Pose Duduk R6 NPC_2A & NPC_3B (1 Jan 2027, memori Studio belum disimpan)

- **Laporan user:** screenshot hosshim (`NPC_2A`) duduk di kursi kamar 2A tampak salah — badan/ lengan menonjol dan kaki lurus menembus kursi/meja ("perbaiki").
- **Akar masalah:** model R6 baru `NPC_2A` & `NPC_3B` dibuat dengan pose **berdiri** (parts default: lengan lurus di samping, kaki di bawah), lalu hanya root-nya dipindah ke posisi duduk lama R15. Client `KosanMpClient` memakai CFrame part apa adanya sebagai pose istirahat/duduk (`localRest` dari `NpcHomeData`), sehingga keduanya tampak berdiri menembus kursi & meja. Model R6 duduk yang lama (`NPC_1B/2B/2C`) punya pose duduk ter-bake di part-nya.
- **Perbaikan pose (edit mode, `instance:r8q-s0j`):**
  - `NPC_2A` & `NPC_3B`: `Left/Right Arm` → lokal `(±1.5, 0, 0) * CFrame.Angles(0.21, 0, 0)` (sama seperti R6 duduk lama); `Left/Right Leg` → lokal `(±0.5, -1 - cos45°, -sin45°) * CFrame.Angles(45°, 0, 0)` = `(±0.5, -1.707, -0.707)` diputar 45° ke depan-bawah, aman terhadap depan meja (z meja rel +1.77 dari root; ujung terdepan kaki 1.768).
  - `NPC_3B` Raka: seluruh model digeser turun **0.2748** agar root Y = **27.62** (seat top kamar 3B 26.40 + 1.22, sama seperti 2A seat top 14.40 + 1.22 = 15.62); root sekarang **(39.30, 27.62, -4.00)** look +Z. `NPC_2A` root tetap (-33.30, 15.62, -4.00). Kepala/torso/aksesori (rambut, `NerdGlasses`) ikut bergeser dan tetap sejajar.
  - `ServerStorage.AssetCatalog.NPC_Raka` di-clone ulang dari `NPC_3B` baru (signature posisi part identik).
- **Verifikasi playtest (server + client-1):**
  - `NPC_2A` di rumah: duduk di `Kamar2A_Kursi` dengan kaki mengarah ke bawah meja, lengan rileks, tidak ada bagian menonjol menembus kursi/meja; screenshot terverifikasi. Saat keluar (t≈7–20 s) berdiri di selasar spot `selasar2A` (root y 15.60, `Standing=true`, `Walking=false`), pose berdiri normal; lalu kembali duduk di rumah (`WorldActive=false`, `Standing=false`).
  - `NPC_3B` di rumah: pose duduk sama & sejajar kursi/meja; saat keluar berdiri & mengobrol dengan Delulu di spot `selasar3B` (root y 27.60, `Standing=true`), pose berdiri normal.
  - Log runtime: hanya warning aset sound lama (bukan script game); 0 error `KosanPlayerR6`/NPC.
- **Regresi edit mode:** Workspace BaseParts tetap **8518**, unanchored **0**, stray luar F1 **0**; `AINodes` **107**; `PosSatpam` **507**; `ParkirRev` **534**; `DapurRev` **233**; `Alfamart` **219**; `Model` **10**; `AssetCatalog` **64/1006**; `CreatorAssets` **34/577**; NPC **9** (5 R6 / 4 R15), `NPC_2A` 8 part & `NPC_3B` 9 part, semua anchored, nametag `offY=1.80`; clone `NPC_Raka` cocok dengan `NPC_3B`; kamera edit **Custom FOV 70**. **Wajib Ctrl+S.** Menunggu "lanjut".

## Koreksi Fix Duduk NPC_2A hosshim + Kursi Kamar 2A (1 Jan 2027, memori Studio belum disimpan)

- **Koreksi laporan sebelumnya:** user benar — fix pose 45° sebelumnya **salah/tidak beres**. Kaki 45° masih menembus dudukan kursi (`Kamar2A_Kursi.Union`/`Seat`) dan ujungnya menyentuh depan meja/drawer; torso juga mengambang **0.22** di atas dudukan. Verifikasi visual edit mode dari samping membuktikan clipping ini; klaim "tidak menonjol" sebelumnya keliru.
- **Perbaikan baru (edit mode, `instance:r8q-s0j`):**
  - Kursi `Workspace.Floor2.Kamar2A_Kursi` (11 BasePart: Seat, Union, Root, 8 Part) digeser mundur **0.55 stud** di sumbu Z: `Seat` (-33.30,14.30,-4.55), `Union` center (-33.30,14.30,-4.15) → bidang dudukan Z[-5.25..-3.05], sandaran Z[-5.25..-5.05].
  - `NPC_2A`: root turun **0.16** & mundur **0.55** → **(-33.30, 15.46, -4.55)** look +Z; seluruh BasePart (termasuk `MessyHair.Handle` → (-33.30,17.33,-4.519)) ditranslasi bersama sehingga kepala/rambut/nametag tetap sejajar. Torso Y[14.46..16.46] duduk di atas dudukan (seat top 14.40, celah 0.06), punggung menyentuh sandaran.
  - **Kaki pose duduk R6 klasik horizontal ke depan**: lokal `(±0.5, -0.56, -1.0) * CFrame.Angles(+90°,0,0)` → localUp (0,0,1) (konvensi sama dengan R6 duduk lama `NPC_1B/2B/2C`), AABB Y[14.40..15.40] tepat di atas dudukan, Z[-4.55..-2.55]; ujung sepatu berhenti **0.32** sebelum depan meja (-2.23) dan **0.16** sebelum kenop drawer (-2.39) → tidak menembus kursi/meja.
  - **Lengan**: diputar **0.12 rad** ke depan **mengelilingi sendi bahu** (bukan tengah part): lokal `(±1.5, 1-cos0.12, -sin0.12) * CFrame.Angles(0.12,0,0)` → bahu tetap di (±1.5,+1,0), ujung bawah Y min 14.415 (> seat top 14.40), Z min -5.046 (di depan muka sandaran -5.05) → tidak menembus sandaran/dudukan. Pose `stand` client (`buildLeg` pivot ujung +Y) tetap valid karena localUp +Z seperti R6 lama.
  - Catatan: pita putih/abu-abu di ujung bawah baju/lengan adalah **tekstur hem/cuff kemeja oranye** (asset Shirt 6245589817), bukan geometri yang menembus; sol sepatu putih di ujung kaki adalah tekstur Pants 144076760, tampil saat kaki horizontal (pose standar R6).
  - `Config.NPCWorld` tidak diubah: `beginOuting` mulai dari `homeCF` dan `rec.seg=2` (titik path[1] hanya untuk floorY), jadi pergeseran root -0.55 aman.
  - **Koreksi yang sama untuk `NPC_3B` Raka + `Workspace.Room3B.Room3B_Kursi`**: kursi (11 BasePart) digeser Z **-0.55** (`Seat` z -4.55, `Union` center z -4.15); `NPC_3B` diturunkan **0.16** & mundur **0.55** → root **(39.30, 27.46, -4.55)** look +Z; lengan shoulder-pivot 0.12 rad, kaki horizontal +90° lokal `(±0.5,-0.56,-1.0)` → AABB kaki Y[26.40..27.40] di atas dudukan (seat top 26.40), Z[-4.55..-2.55] (depan meja -2.23). Rambut & `NerdGlasses` ikut translasi dan tetap sejajar; `ServerStorage.AssetCatalog.NPC_Raka` di-clone ulang dari `NPC_3B` baru (signature identik, root 39.30,27.46,-4.55).
- **Verifikasi playtest (server + client-1, kedua NPC):**
  - `NPC_2A` & `NPC_3B` di rumah: screenshot 3/4 samping & depan-atas-meja untuk keduanya — duduk di kursi, kaki horizontal di atas dudukan, tidak ada kaki/torso/lengan menembus kursi atau meja. Saat idle, client hanya menambah animasi lengan kecil (masih bebas dari meja/kursi).
  - Saat keluar (`WorldActive=true`, `Standing=true`): untuk `NPC_2A` & `NPC_3B` setelah transisi rise, lokal kaki `(±0.5,-2.0,±0.011/0)` up `(0,1,0)` → berdiri vertikal normal lagi; kembali ke rumah duduk normal.
  - Log runtime: hanya warning aset lama/JointsService/SetPartCollisionGroup; **0 error** script game.
- **Regresi edit mode:** Workspace BaseParts **8518**, unanchored **0**, stray luar F1 **0**; `NPC_2A` root (-33.30,15.46,-4.55) 8 part anchored rig R6 nametag offY 1.80; `NPC_3B` root (39.30,27.46,-4.55) 9 part anchored; `Kamar2A_Kursi` & `Room3B_Kursi` masing-masing 11 part, Seat z -4.55 / Union z -4.15; `NPC_Raka` clone cocok; `AssetCatalog` **64/1006**; `CreatorAssets` **34/577**; `AINodes` **107**; `PosSatpam` **507**; `ParkirRev` **534** (Kanopi 258); `DapurRev` **233**; `Alfamart` **219**; `Model` **10**; `Parkir_Bin` **5**; `Stairs_F1F2/F2F3` **195/195**; `Door_*` 20 semua `IsOpen=false`, 9 `_Bath`; `NpcHomeData` tidak ada di edit mode; kamera edit **Custom FOV 70**. **Wajib Ctrl+S.** Menunggu "lanjut".

## Revisi Tinggikan Atap Parkiran (+4) + Fix Nametag NPC + Penjelasan Karakter Hosshim (1 Jan 2027, memori Studio belum disimpan)

- **Laporan user (3 hal):** (1) atap parkiran `ParkirRev.Kanopi` masih bisa dipijak pemain → minta ditinggikan agar tidak bisa dilompati ke atasnya; (2) kenapa karakter hosshim (`NPC_2A`) diganti; (3) nametag NPC (nama + peran + aktivitas di bawahnya) terlihat glitch saat NPC berjalan.
- **Atap parkiran (`Workspace.KosanExterior.ParkirRev.Kanopi`, 258 BasePart, jumlah tetap):**
  - Seluruh rangka atap (210 part: BeamN/S, Cross, Purlin, Rake, Rib, RidgeBeam, RidgeCap, Roof N/S, LampBody/Lens/Rod) dinaikkan **+4 stud** di sumbu Y (sempat +8, lalu user bilang terlalu tinggi lalu diturunkan 4). Puncak `RidgeCap` sekarang di **Y 14.24** (sebelumnya 10.24), eave/balok bawah di **Y 12.60** (sebelumnya 8.60) — jauh di atas jangkauan lompat pemain (`CharacterJumpHeight=7.2`, `Gravity=196.2`).
  - 16 tiang `Kanopi_Post_*/KanopiW_Post_*` diperpanjang dari 8.33 → **12.33 stud** (center Y 6.78, Y 0.62..12.95) menyambung ke balok; 16 pedestal & 16 collar tetap di tanah (tidak berubah).
  - Semua 210 part atap/balok/rangka diset **`CanCollide=false`**; hanya 48 part tanah/tiang (16 post + 16 pedestal + 16 collar) yang `CanCollide=true` (tertinggi 12.95 hanya titik tiang 0.3×0.3). Tujuannya: meskipun pemain melompat dari balkon lantai 2/3 (`F2_Rail_Front_Top` Y 16.10, `F3_Rail_Front_Top` Y 28.10) ke arah kanopi, atap tidak bisa dipijak/dijadikan pijakan sama sekali.
  - `ParkirRev` tetap 534 part; 4 kendaraan pajangan (`Motor` 199 part) dan 15 stopper tidak diubah. Backup: `Temp/opencode/backup_before_kanopi_raise.rbxm`.
- **Nametag NPC glitch saat berjalan:**
  - Penyebab: `BillboardGui NPCNameTag` memakai `AlwaysOnTop=false`; saat NPC berjalan (kepala bobbing/berputar + melewati dinding/pintu), bidang tag terpotong/tertutup geometri sehingga nama & dua baris penjelasan di bawahnya tampak berkedip/terpotong.
  - Perbaikan: `KosanMpClient.styleNameTag` (baris 610) → `tag.AlwaysOnTop = true`; di edit mode 9 `NPCNameTag` juga diset `AlwaysOnTop=true`. Ukuran tetap 290×64, 3 label tetap satu baris (`TextWrapped=false`, `TextTruncate=AtEnd`), teks terpanjang terukur 251 px (< 290). Verifikasi runtime: 9/9 tag `AlwaysOnTop=true`; saat `NPC_1B` berjalan (`Walking=true`, label `"Lagi: jajan ke Alfamart"`), tag `AlwaysOnTop=true`, `Enabled=true`, nama/peran/aktivitas utuh; 0 error log.
- **Karakter hosshim (`NPC_2A`) — penjelasan, tidak diubah lagi di revisi ini:**
  - Sebelumnya di revisi rebuild R6 (`6bb98e6`), `NPC_2A` model R15 lama memang **rusak**: tanpa baju/celana, `BodyColors` rainbow (Torso Bright orange, RA Bright blue, LL Toothpaste, RL Really red), skala 0.7, hanya mesh kepala `14488197116`. Karena itu di-rebuild ke R6 memakai `HumanoidDescription` asli avatar `AvatarUserId=886932537` (hosshim): kaos oranye + dasi hitam (`Shirt 6245589817`), celana gelap (`Pants 144076760`), rambut spiky (`MessyHair`, asset 376524487), kulit (240,214,184). Jadi karakter sekarang adalah avatar hosshim yang benar, bukan diganti ke orang lain. Backup model lama: `Temp/opencode/backup_before_r6_NPC_2A.rbxm` (bisa dikembalikan jika user memang mau tampilan lama).
- **Regresi edit mode:** Workspace BaseParts **8518**, unanchored **0**, stray luar F1 **0**; `Kanopi` 258 part (48 collidable + 210 non-collidable, max Y 14.24, highest solid 12.95, post 16 OK, pedestal 16 OK); `ParkirRev` **534**; `NPC_2A` root (-33.30,15.46,-4.55) 8 part; `NPC_3B` root (39.30,27.46,-4.55) 9 part; kursi 2A/3B Seat z -4.55 / Union z -4.15; `AssetCatalog` **64/1006**; `CreatorAssets` **34/577**; `NPC_Raka` clone cocok; `AINodes` **107**; `PosSatpam` **507**; `DapurRev` **233**; `Alfamart` **219**; `Model` **10**; `Parkir_Bin` **5**; `Stairs` **195/195**; `Door_*` 20 open=0, 9 `_Bath`; `NpcHomeData` tidak ada; `ServerStorage` hanya `AssetCatalog, CreatorAssets`; 9 nametag `AlwaysOnTop=true`; baris script server/client/config **968 / 2209 / 1030**; kamera edit **Custom FOV 70**. **Wajib Ctrl+S.** Menunggu "lanjut".
