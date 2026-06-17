-- 1. Veri tabanýný oluþturalým ve seçelim
CREATE DATABASE IsletmeSiparisDB;
GO
USE IsletmeSiparisDB;
GO

-- 2. Musteriler Tablosu
CREATE TABLE Musteriler (
    MusteriID INT IDENTITY(1,1) PRIMARY KEY,
    Ad VARCHAR(50) NOT NULL,
    Soyad VARCHAR(50) NOT NULL,
    Telefon VARCHAR(15),
    Email VARCHAR(100)
);

-- 3. Menuler Tablosu (Kategoriler)
CREATE TABLE Menuler (
    MenuID INT IDENTITY(1,1) PRIMARY KEY,
    UrunAdi VARCHAR(100) NOT NULL,
    Kategori VARCHAR(50), -- Ýçecek, Yemek, Tatlý vb.
    Fiyat DECIMAL(10,2) NOT NULL
);

-- 4. Siparisler Tablosu (Hangi müþteri, ne zaman sipariþ verdi?)
CREATE TABLE Siparisler (
    SiparisID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriID INT,
    SiparisTarihi DATETIME DEFAULT GETDATE(),
    ToplamTutar DECIMAL(10,2) DEFAULT 0,
    
    CONSTRAINT FK_Siparis_Musteri FOREIGN KEY (MusteriID) 
        REFERENCES Musteriler(MusteriID) ON DELETE CASCADE
);

-- 5. SiparisDetaylari Tablosu (Ara Tablo - Hangi sipariþte, hangi üründen kaç tane var?)
CREATE TABLE SiparisDetaylari (
    SiparisDetayID INT IDENTITY(1,1) PRIMARY KEY,
    SiparisID INT,
    MenuID INT,
    Adet INT NOT NULL,
    BirimFiyat DECIMAL(10,2), -- Sipariþ anýndaki fiyatý sabitlemek için

    CONSTRAINT FK_Detay_Siparis FOREIGN KEY (SiparisID) 
        REFERENCES Siparisler(SiparisID) ON DELETE CASCADE,
    CONSTRAINT FK_Detay_Menu FOREIGN KEY (MenuID) 
        REFERENCES Menuler(MenuID)
);
GO

-- ÖRNEK VERÝLERÝ EKLEYELÝM
INSERT INTO Musteriler (Ad, Soyad, Telefon) VALUES ('Ali', 'Can', '5551234567'), ('Ayþe', 'Yýlmaz', '5449876543');
INSERT INTO Menuler (UrunAdi, Kategori, Fiyat) VALUES ('Filtre Kahve', 'Ýçecek', 60.00), ('Latte', 'Ýçecek', 75.00), ('Çikolatalý Popkek', 'Tatlý', 50.00);

-- Önce sipariþi oluþturalým
INSERT INTO Siparisler (MusteriID, ToplamTutar) VALUES (1, 135.00); -- Ali Can sipariþi

-- Sipariþin içine ürünleri ekleyelim (SiparisID = 1 olan sipariþe 1 Filtre Kahve, 1 Latte ekliyoruz)
INSERT INTO SiparisDetaylari (SiparisID, MenuID, Adet, BirimFiyat) VALUES (1, 1, 1, 60.00), (1, 2, 1, 75.00);

-- TEST SORGUSU (Hangi müþteri ne sipariþ vermiþ?)
SELECT 
    S.SiparisID, M.Ad + ' ' + M.Soyad AS [Müþteri], MN.UrunAdi, SD.Adet, SD.BirimFiyat, S.SiparisTarihi
FROM SiparisDetaylari SD
JOIN Siparisler S ON SD.SiparisID = S.SiparisID
JOIN Musteriler M ON S.MusteriID = M.MusteriID
JOIN Menuler MN ON SD.MenuID = MN.MenuID;