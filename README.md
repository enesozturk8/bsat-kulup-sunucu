# Kulüp Sunucusu Altyapı Ödevi

- **Öğrenci:** Enes Öztürk (`B251200050`)
- **Ders:** Bilişim Sistemleri Altyapı Teknolojileri (Dr. Öğr. Üyesi Baran Kaynak)
- **Ortam:** Windows 11 + WSL2 (Ubuntu)
- **Atanan Port:** `8050`
- **Depo:** https://github.com/enesozturk8/bsat-kulup-sunucu

## Tamamlanan Adımlar ve Kanıtlar

| Adım | İşlem | Kanıt Dosyası |
| :--- | :--- | :--- |
| **Adım 1** | Sistem ve makine bilgilerinin toplanması | `kanitlar/1-makine.txt` |
| **Adım 2** | `/srv/kulup` dizininin oluşturulması, `775` izin ve `kulup` grubu | `kanitlar/2-klasor.txt` |
| **Adım 3** | Nginx kurulumu, port `8050` ve kök dizin `/srv/kulup` ayarı | `kanitlar/3-nginx.txt`, `kanitlar/3-nginx-ayar.txt` |
| **Adım 4** | Durum panosu betiği (`duyuru.sh`) ve 5 dakikalık `cron` görevi | `kanitlar/4-duyuru.sh`, `kanitlar/4-cron.txt` |
| **Adım 5** | `ss` ile port `8050` dinleme ve `curl -I` ile `HTTP 200 OK` kontrolü | `kanitlar/5-erisim.txt` |
| **Adım 6** | Nginx `access.log`, `error.log` ve `systemd` günlüklerinin incelenmesi | `kanitlar/6-loglar.txt` |
| **Adım 7** | `/srv/kulup` dizininin tarihli `.tar.gz` yedeğinin alınması | `kanitlar/7-yedek.txt`, `yedekler/kulup-2026-12-17.tar.gz` |

## Öne Çıkan Bulgular

- Nginx servisi `0.0.0.0:8050` ve `[::]:8050` adreslerinde `LISTEN` durumunda çalışmaktadır.
- `curl -I http://localhost:8050` isteği `HTTP/1.1 200 OK` (`Content-Length: 385`) yanıtı döndürmüş ve `access.log` dosyasına `curl/8.18.0` kaydı olarak düşmüştür.
- `duyuru.sh` betiği `*/5 * * * *` cron zamanlamasıyla `/srv/kulup/index.html` dosyasını tarih ve sistem yükü bilgisiyle otomatik güncellemektedir.
- `/srv/kulup` yedeği `kulup-2026-12-17.tar.gz` olarak alınmış ve arşiv bütünlüğü `tar -tzvf` ile doğrulanmıştır.

## Yapay Zekâ Kullanım Beyanı

Bu ödev sürecinde komutların açıklaması, hata ayıklama (SSH 443 portu yönlendirmesi ve WSL yapılandırması) ve `README.md` düzeni için yapay zekâ asistanından destek alınmıştır. Tüm komutlar kendi bilgisayarımda çalıştırılmış, çıktılar kontrol edilerek adım adım GitHub'a gönderilmiştir.
