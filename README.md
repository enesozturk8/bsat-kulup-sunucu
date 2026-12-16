# Kulüp Sunucusu

Enes Öztürk - Port: 8050

## Adımlar

Adım 1 (kanitlar/1-makine.txt): free, df, nproc ve ip ile makineye baktım. 7.6 GiB RAM, 1007G kök disk (%1 dolu), 20 çekirdek ve eth0 üstünde 172.18.72.64 IP adresi var.

Adım 2 (kanitlar/2-klasor.txt): kulup grubunu açıp kendimi gruba ekledim. /srv/kulup klasörünün sahibini enes, grubunu kulup ve iznini 775 (drwxrwxr-x) yaptım.

Adım 3 (kanitlar/3-nginx.txt, 3-nginx-ayar.txt): Nginx kurup ayar dosyasında portu 8050, kök dizini /srv/kulup olarak değiştirdim. nginx -t ile kontrol edip yeniden başlattım ve açılışta başlayacak şekilde ayarladım.

Adım 4 (duyuru.sh, duyurular.txt, kanitlar/4-cron.txt): duyurular.txt içindeki duyuruları /srv/kulup/index.html sayfasına yazan duyuru.sh betiğini hazırlayıp çalıştırma izni verdim. Betiği 5 dakikada bir çalışacak şekilde cron'a ekledim, sonradan 4. satırı ekleyip sayfanın kendi kendine güncellendiğini gördüm.

Adım 5 (kanitlar/5-ag.txt): ss ve grep ile 8050 portunun dinlendiğini, curl -sI ile de 200 OK döndüğünü kontrol ettim. Windows tarayıcıdan localhost:8050 adresine girip sayfanın açıldığını gördüm.

Adım 6 (kanitlar/6-gunluk.txt): journalctl ile nginx servis kaydının son 5 satırını ve access.log'un son 5 satırını aldım. Loglarda curl ve tarayıcı isteklerinin 200 ve 304 kodlarıyla düştüğüne baktım.

Adım 7 (kanitlar/7-yedek.txt): Ev dizininde ~/yedek klasörü açıp /srv/kulup klasörünü kulup-2026-12-17.tar.gz olarak yedekledim, sonra tar -tzf ile içini açmadan listeledim.

## Yapay zeka kullanımı

Ödev sırasında SSH/WSL ayarlarında takıldığım yerlerde, komutları anlamada ve son kontrolde eksik dosya veya isim var mı diye bakarken yapay zekadan yardım aldım.
