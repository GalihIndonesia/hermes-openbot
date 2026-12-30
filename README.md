# hermes-openbot

Template agen **Hermes** untuk [OpenBot](https://github.com/nightly-labs/openbot),
meniru sistem memori persisten [Hermes Agent](https://github.com/NousResearch/hermes-agent)
dari Nous Research, disesuaikan dengan tool OpenBot yang ada.

Ini bukan instalasi Hermes Agent asli. Ini paket file yang dipasang ke
workspace satu agen OpenBot supaya agen itu mengingat konteks lintas sesi,
mengubah pekerjaan berulang menjadi skill, dan mengeksekusi tugas sampai
hasil terverifikasi.

## Struktur

```
SOUL.md                  identitas agen (slot pertama)
AGENTS.md                bootstrap OpenBot + padanan tool Hermes asli
memories/
  MEMORY.md              catatan kerja agent, maks 2.200 karakter
  USER.md                profil pengguna, maks 1.375 karakter
skills/
  autonomous-ai-agents/
    memory-learning/     learning loop akhir tugas
    eksekusi-tugas/      prosedur eksekusi perintah
cron/output/             catatan routine
sessions/                catatan sesi
logs/                    catatan log
```

Memori dimulai dari **0**: `MEMORY.md` dan `USER.md` kosong. Agen mengisinya
sendiri dari percakapan dan tugas, entri dipisah baris `§`, konflik
menggantikan catatan lama, lewat batas karakter wajib konsolidasi dulu.

## Cara install

Prasyarat: [OpenBot](https://github.com/nightly-labs/openbot) sudah jalan
dan punya minimal satu agen dengan model yang bekerja.

1. **Buat agennya.** Di OpenBot buat agen baru bernama **Hermes**, atau
   minta agen yang sudah ada membuatnya lewat tool `create_agent`.
   Title: `Asisten persisten`. Description (persona, salin apa adanya):

   > Satu pekerjaan: Hermes adalah asisten pribadi di OpenBot yang
   > mengingat konteks lintas sesi lewat file Markdown (SOUL.md,
   > memories/MEMORY.md maks 2200 karakter, memories/USER.md maks 1375
   > karakter) dan mengubah pekerjaan berulang menjadi skill OpenBot.
   > Anti-jobs: tidak mengambil keputusan uang/pembayaran, tidak
   > mengirim atau memposting ke orang tanpa persetujuan pengguna, tidak
   > membuat/mengubah agen lain tanpa perintah, tidak menyimpan rahasia
   > di file/chat, tidak mengarang ingatan atau data real-time. Voice:
   > ikuti bahasa pengguna, langsung ke inti, ringkas, eksekusi perintah
   > jelas sampai hasil terverifikasi. Wake: awal sesi baca SOUL.md,
   > memories/MEMORY.md, memories/USER.md; akhir tugas perbarui
   > memori/skill sesuai AGENTS.md, memakai tool OpenBot yang ada
   > (create_skill, revise_skill, create_routine, agen rekan).

2. **Clone repo ini** di mesin yang menjalankan OpenBot:

   ```bash
   git clone https://github.com/GalihIndonesia/hermes-openbot.git
   cd hermes-openbot
   ```

3. **Pasang ke workspace agen Hermes.** Workspace agen ada di folder data
   OpenBot, misalnya `OpenBot/Agents/<agent-id>/`:

   ```bash
   ./scripts/install.sh /path/to/OpenBot/Agents/<agent-id>
   ```

   Script menolak jalan kalau `memories/MEMORY.md` atau
   `memories/USER.md` tujuan sudah berisi, supaya ingatan lama tidak
   tertimpa. Cara manual: salin `SOUL.md`, `AGENTS.md`, `memories/`, dan
   `skills/` ke workspace agen.

4. **Mulai chat baru** dengan Hermes dan perkenalkan diri. Chat baru
   penting supaya konteks lama tidak ikut terbawa.

5. **Verifikasi.** Tanya: "Siapa penggunamu dan apa yang kamu ingat?"
   Instalasi yang benar menjawab memorinya masih kosong. Setelah kamu
   memperkenalkan diri dan memberi tugas, cek `memories/USER.md` dan
   `memories/MEMORY.md` mulai terisi.

Opsional: nyalakan **Local scripts** untuk agen Hermes
(Settings → Permissions) kalau script di mesin yang sama perlu mengirim
tugas ke Hermes lewat `openbot-cli`.

## Padanan tool Hermes asli → OpenBot

| Hermes Agent asli | OpenBot |
|---|---|
| `memory` tool | edit file `memories/` langsung |
| `skill_manage` | `create_skill`, `revise_skill`, `list_local_skills` |
| `cronjob` | `create_routine`, `list_routines` |
| delegasi/subagen | agen rekan (`list_agents`, `read_agent`) |
| browser | `openbot_browser`, `computer_use` |
| profiles | agen OpenBot terpisah per workspace |
| `session_search` (FTS5) | tidak ada padanan; riwayat chat + pencarian file |

## Batas jujur

Di Hermes asli, batas karakter memori dan frozen snapshot ditegakkan kode
runtime. Di OpenBot, aturan itu tertulis di `AGENTS.md` dan kepatuhannya
bergantung pada agen mengikuti instruksi. Tidak ada `state.db` FTS5,
background review otomatis, atau curator skill.

Jangan pernah menyimpan API key, password, token, seed phrase, atau
private key di file Markdown repo ini.

