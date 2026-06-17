 SQL İlişkisel Veri Tabanı Modelleme Projeleri

Bu depoda, SQL Server  kullanarak tasarladığım, veri bütünlüğü (referential integrity), tablo ilişkileri (1-N, N-N) ve ilişkisel veri modeli prensiplerini uyguladığım iki farklı veri tabanı projesi yer almaktadır.

---

 Proje 1: Fabrika Yönetim Sistemi (`fabrika yönetim .sql`)

Bu proje; bir fabrikanın departman yapısını, çalışanlarını, ürün portföyünü ve hangi personelin hangi üründen ne zaman, ne kadar ürettiğini uçtan uca takip etmek için tasarlanmıştır.

 Ana Özellikler & Veri Mimarisi:
- **Departmanlar ve Personeller (1-N): Her personelin bağlı olduğu bir departman vardır. Bir departman silindiğinde personellerin etkilenmemesi için `ON DELETE SET NULL` kısıtlaması uygulanmıştır.
- Üretim Kayıtları (Çoka Çok - N-N İlişkisi): `Personeller` ve `Urunler` tabloları, `UretimKayitlari` ara tablosu (Bridge Table) ile birbirine bağlanmıştır. Bu tabloda çift Foreign Key kullanılmıştır. Bir ürün sistemden silindiğinde geçmiş üretim kayıtlarının da otomatik temizlenmesi için `ON DELETE CASCADE` mimarisi kurgulanmıştır.
- Raporlama:** Gelişmiş `JOIN` sorguları kullanılarak üretimi gerçekleştiren personelin adı-soyadı, departmanı, ürün adı ve üretim adedi tek bir rapor halinde birleştirilmiştir.

---

 Proje 2: İşletme Sipariş Sistemi (`işletme sipariş.sql`)

Bu proje; bir kafe veya restoran işletmesinin müşteri veri tabanını, dinamik ürün menüsünü, alınan siparişleri ve sipariş detaylarını yönetmek amacıyla kurgulanmıştır.

Ana Özellikler & Veri Mimarisi:
- E-Ticaret / Sipariş Akışı:** `Musteriler` -> `Siparisler` -> `SiparisDetaylari` <- `Menuler` şeklinde birbirini besleyen ilişkisel bir zincir kurulmuştur.
- Fiyat Sabitleme Mantığı (Kritik İş Mantığı):** Menüdeki ürün fiyatları zamanla değişebilir. Geçmişe dönük finansal raporların ve ciro hesaplamalarının bozulmaması adına, siparişin verildiği andaki ürün fiyatı `SiparisDetaylari` tablosundaki `BirimFiyat` sütununa dinamik olarak kaydedilmektedir (Fiyat sabitleme).
- Veri Bütünlüğü: Bir müşteri kaydı silindiğinde, veri tabanında yetim kayıt kalmaması adına o müşteriye ait tüm sipariş geçmişi `ON DELETE CASCADE` ile otomatik olarak silinir.



 Kullanılan Teknolojiler ve Yetkinlikler
- RDBMS: Microsoft SQL Server (SSMS)
- Dil: T-SQL (Transact-SQL)
- Konseptler: Primary Key, Foreign Key, Constraints (CASCADE, SET NULL), Data Types (Decimal, Identity, Datetime), Advanced Table JOINs (Çoklu Tablo Birleştirme).


Bu projeler, ilişkisel veri tabanı tasarımı ve veri tutarlılığı senaryolarını test etmek amacıyla bağımsız olarak geliştirilmiştir.
