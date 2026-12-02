#!/data/data/com.termux/files/usr/bin/bash
# Satu baris untuk Termux: pasang paket, ambil ulang repo Woilah, pasang dependensi, lalu jalankan bot.
# Pemakaian: curl -sL https://raw.githubusercontent.com/tgrgarr/Woilah/main/update-line.sh | bash
# Ganti nomor 6285179806585 di bawah jika nomor bot kamu berbeda.
# ffmpeg opsional: kalau gagal, bot tetap jalan.
pkg update -y && pkg upgrade -y && pkg install -y nodejs-lts git python make clang; pkg install -y ffmpeg || echo "[peringatan] ffmpeg gagal dipasang, lanjut tanpa ffmpeg"; cd ~ && rm -rf Woilah && git clone https://github.com/tgrgarr/Woilah && cd Woilah && printf "export default { phone_number_bot: '6285179806585', owner_number: ['6285179806585'], type_connection: 'pairing' };\n" > local.config.js && npm install && echo "[ok] dependensi terpasang, menjalankan bot" && npm start
