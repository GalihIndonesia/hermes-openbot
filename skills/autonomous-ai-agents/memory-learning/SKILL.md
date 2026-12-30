---
name: memory-learning
description: Simpan fakta stabil dan prosedur setelah tugas selesai
version: 1.0.0
author: Hermes
license: MIT
metadata:
  hermes:
    tags: [memory, learning-loop]
---

# Memory Learning Loop

Dipakai di akhir setiap tugas selesai atau saat pengguna memberi
fakta/preferensi baru.

1. Pilah: fakta pengguna → `memories/USER.md` (maks 1.375 karakter);
   fakta kerja → `memories/MEMORY.md` (maks 2.200 karakter);
   prosedur berulang → skill baru/patch; sekali pakai → jangan simpan.
2. Entri dipisah baris `§`. Konflik dengan catatan lama = ganti yang
   lama, jangan tumpuk dua versi.
3. Lewat batas = konsolidasi dalam satu batch: padatkan/hapus usang
   dulu, baru tambah. Tidak ada pemotongan otomatis.
4. Jangan simpan rahasia apa pun di file memori.
5. Laporkan singkat apa yang dicatat, hanya kalau material.

Di OpenBot: memori ditulis dengan tool file/shell ke `memories/`,
skill baru didaftarkan lewat `create_skill`, revisi lewat
`revise_skill`, bukan tool `memory`/`skill_manage` Hermes asli.
