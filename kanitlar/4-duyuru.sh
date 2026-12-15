#!/bin/bash
TARIH=$(date "+%Y-%m-%d %H:%M:%S")
YUK=$(uptime | awk -F'load average:' '{print $2}')

cat << HTML > /srv/kulup/index.html
<!DOCTYPE html>
<html lang="tr">
<head><meta charset="UTF-8"><title>Kulüp Sunucusu</title></head>
<body>
  <h1>Kulüp Sunucusu Durum Panosu</h1>
  <p><strong>Öğrenci:</strong> Enes Öztürk (B251200050)</p>
  <p><strong>Port:</strong> 8050</p>
  <p><strong>Son Güncelleme:</strong> $TARIH</p>
  <p><strong>Sistem Yükü:</strong> $YUK</p>
</body>
</html>
HTML
