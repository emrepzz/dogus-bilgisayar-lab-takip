# Doğuş Üniversitesi Bilgisayar Laboratuvarı Ekipman ve Arıza Takip Sistemi

Doğuş Üniversitesi Meslek Yüksekokulu Bilgisayar Programcılığı kapsamında hazırlanmış, laboratuvar ekipmanlarını, arıza bildirimlerini ve bakım işlemlerini takip etmeye yönelik bir **MySQL veritabanı projesidir**.

## Projenin amacı

Laboratuvarlarda hangi ekipmanın bulunduğunu, ekipmanın durumunu, arıza kayıtlarını ve arızaya yapılan bakım işlemlerini ilişkisel tablolarla düzenlemek; bu bilgiler üzerinde temel ve orta düzey SQL sorguları çalıştırmak.

## Veritabanı kapsamı

Şema 7 tablodan oluşur:

- `Laboratuvar`: laboratuvar adı ve konumu
- `Kategori`: ekipman kategorileri
- `Ekipman`: laboratuvar ve kategori bilgisine bağlı cihaz kayıtları
- `Ogrenci`: arıza bildiriminde bulunabilecek öğrenciler
- `Personel`: bakım yapan personel
- `ArizaKaydi`: ekipman arızaları ve bildirim bilgileri
- `BakimKaydi`: arızalara uygulanan bakım, süre ve maliyet kayıtları

## İlişkiler

- Bir laboratuvarda birden fazla ekipman bulunabilir (1:N).
- Bir kategoride birden fazla ekipman bulunabilir (1:N).
- Bir ekipman için birden fazla arıza kaydı açılabilir (1:N).
- Bir öğrenci birden fazla arıza bildirebilir; bildiren öğrenci bilgisi boş bırakılabilir (1:N).
- Bir arıza için birden fazla bakım kaydı tutulabilir (1:N).
- Bir personel birden fazla bakım kaydı gerçekleştirebilir (1:N).

## İçerik

- `database/dogus_bilgisayar_lab_takip.sql`: veritabanı, tablolar, örnek kayıtlar ve 30 numaralı SQL sorgusu
- `docs/proje_sunumu.pptx`: proje sunumu

## MySQL Workbench'te çalıştırma

1. MySQL Server bağlantısını açın.
2. `database/dogus_bilgisayar_lab_takip.sql` dosyasını Workbench'te açın.
3. SQL dosyasını çalıştırın.
4. Şema listesinden `dogus_laboratuvar` veritabanını ve tablolarını kontrol edin.

> Not: Kurulum bölümü veritabanı ve tabloları oluşturur. Aynı kurulum dosyasını ikinci kez çalıştırmadan önce mevcut `dogus_laboratuvar` veritabanını kontrol edin.

## Kullanılan SQL konuları

`SELECT`, `WHERE`, mantıksal koşullar, `DISTINCT`, sıralama, `LIMIT`, `LIKE`, `BETWEEN`, `IN`, `NULL`, toplama fonksiyonları, `GROUP BY`, `HAVING`, `INNER JOIN`, `LEFT JOIN`, çoklu `JOIN`, alt sorgu, `EXISTS`, `UNION`, `CASE` ve `VIEW` örnekleri bulunur.

## Ekip katkıları

- **Devrim Aydemir** — Proje ekibi
- **Halil Emre Arslan** — Proje yönetimi, yazılım geliştirme ve sunum

## Teknoloji

- MySQL
- MySQL Workbench

Örnek veriler eğitim amacıyla hazırlanmıştır.
