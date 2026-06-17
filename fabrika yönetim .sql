-- 1. Veri tabanýný oluþturalým ve seçelim
CREATE DATABASE FabrikaYonetimDB;
GO
USE FabrikaYonetimDB;
GO

-- 2. Departmanlar Tablosu (Ana Tablo)
CREATE TABLE Departmanlar (
    DepartmanID INT IDENTITY(1,1) PRIMARY KEY, -- Otomatik artan Primary Key
    DepartmanAdi VARCHAR(100) NOT NULL,
    Lokasyon VARCHAR(50)
);

-- 3. Personeller Tablosu (Departmanlar ile Ýliþkili)
CREATE TABLE Personeller (
    PersonelID INT IDENTITY(1,1) PRIMARY KEY,
    Ad VARCHAR(50) NOT NULL,
    Soyad VARCHAR(50) NOT NULL,
    Maas DECIMAL(10,2),
    IseGirisTarihi DATE DEFAULT GETDATE(),
    DepartmanID INT, -- Foreign Key olacak sütun
    
    -- Foreign Key Tanýmlamasý: Bir personel sadece bir departmanda çalýþabilir.
    CONSTRAINT FK_Personel_Departman FOREIGN KEY (DepartmanID) 
        REFERENCES Departmanlar(DepartmanID) ON DELETE SET NULL
);

-- 4. Urunler Tablosu (Baðýmsýz Ürün Listesi)
CREATE TABLE Urunler (
    UrunID INT IDENTITY(1,1) PRIMARY KEY,
    UrunAdi VARCHAR(100) NOT NULL,
    StokAdedi INT DEFAULT 0,
    BirimFiyat DECIMAL(10,2)
);

-- 5. UretimKayitlari Tablosu (Hem Personel hem Ürün ile Ýliþkili - Çift Foreign Key)
CREATE TABLE UretimKayitlari (
    KayitID INT IDENTITY(1,1) PRIMARY KEY,
    UrunID INT,
    PersonelID INT,
    UretimAdedi INT NOT NULL,
    UretimTarihi DATETIME DEFAULT GETDATE(),

    -- Foreign Key Tanýmlamalarý
    CONSTRAINT FK_Uretim_Urun FOREIGN KEY (UrunID) 
        REFERENCES Urunler(UrunID) ON DELETE CASCADE,
        
    CONSTRAINT FK_Uretim_Personel FOREIGN KEY (PersonelID) 
        REFERENCES Personeller(PersonelID) ON DELETE CASCADE
);
GO

-- ÖRNEK VERÝLERÝ EKLEYELÝM (TEST ETMEK ÝÇÝN)
INSERT INTO Departmanlar (DepartmanAdi, Lokasyon) VALUES ('Montaj', 'A Blok'), ('Kalite Kontrol', 'B Blok');
INSERT INTO Personeller (Ad, Soyad, Maas, DepartmanID) VALUES ('Ahmet', 'Yýlmaz', 35000.00, 1), ('Mehmet', 'Kaya', 36000.00, 2);
INSERT INTO Urunler (UrunAdi, StokAdedi, BirimFiyat) VALUES ('Akýllý Saat Gövdesi', 500, 120.00), ('Oto Yedek Parça X', 150, 450.00);
INSERT INTO UretimKayitlari (UrunID, PersonelID, UretimAdedi) VALUES (1, 1, 50), (2, 2, 20);

-- TEST SORGUSU (Hepsini Birleþtirip Görelim)
SELECT 
    U.KayitID, P.Ad + ' ' + P.Soyad AS [Üretimi Yapan], D.DepartmanAdi, Ur.UrunAdi, U.UretimAdedi, U.UretimTarihi
FROM UretimKayitlari U
JOIN Personeller P ON U.PersonelID = P.PersonelID
JOIN Departmanlar D ON P.DepartmanID = D.DepartmanID
JOIN Urunler Ur ON U.UrunID = Ur.UrunID;
