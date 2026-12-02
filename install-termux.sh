#!/data/data/com.termux/files/usr/bin/bash
# Install dan jalankan resbot-md di Termux dalam satu baris perintah.
# Ganti nomor 6285179806585 dengan nomor bot kamu jika berbeda.
# ffmpeg dibuat opsional: kalau gagal, bot tetap jalan (hanya fitur audio/video yang terbatas).
pkg update -y && pkg upgrade -y && pkg install -y nodejs-lts git python make clang; pkg install -y ffmpeg || echo "[peringatan] ffmpeg gagal dipasang, lanjut tanpa ffmpeg"; git clone https://github.com/autoresbot/resbot-md && cd resbot-md && printf "export default { phone_number_bot: '6285179806585', owner_number: ['6285179806585'], type_connection: 'pairing' };\n" > local.config.js && npm install && npm start
