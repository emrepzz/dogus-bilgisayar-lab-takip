-- DOGUS UNIVERSITESI | Bilgisayar Laboratuvari Ekipman ve Ariza Takip
-- Yalnizca MySQL. ID degerleri elle verilir.
CREATE DATABASE dogus_laboratuvar CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;

USE dogus_laboratuvar;

CREATE TABLE Laboratuvar (LabID INT PRIMARY KEY, LabAdi VARCHAR(100) NOT NULL UNIQUE, Konum VARCHAR(100) NOT NULL);

CREATE TABLE Kategori (KategoriID INT PRIMARY KEY, KategoriAdi VARCHAR(60) NOT NULL UNIQUE);

CREATE TABLE Ekipman (EkipmanID INT PRIMARY KEY, LabID INT NOT NULL, KategoriID INT NOT NULL, EkipmanAdi VARCHAR(100) NOT NULL, Marka VARCHAR(60), Model VARCHAR(60), Adet INT NOT NULL DEFAULT 1, AlimYili INT NOT NULL, Durum VARCHAR(30) NOT NULL, FOREIGN KEY (LabID) REFERENCES Laboratuvar(LabID), FOREIGN KEY (KategoriID) REFERENCES Kategori(KategoriID));

CREATE TABLE Ogrenci (OgrenciID INT PRIMARY KEY, AdSoyad VARCHAR(100) NOT NULL, Program VARCHAR(80) NOT NULL, Telefon VARCHAR(20) NULL);

CREATE TABLE Personel (PersonelID INT PRIMARY KEY, AdSoyad VARCHAR(100) NOT NULL, Gorev VARCHAR(80) NOT NULL);

CREATE TABLE ArizaKaydi (ArizaID INT PRIMARY KEY, EkipmanID INT NOT NULL, OgrenciID INT NULL, ArizaTarihi DATE NOT NULL, Aciklama VARCHAR(250) NOT NULL, Oncelik VARCHAR(20) NOT NULL, Durum VARCHAR(30) NOT NULL, FOREIGN KEY (EkipmanID) REFERENCES Ekipman(EkipmanID), FOREIGN KEY (OgrenciID) REFERENCES Ogrenci(OgrenciID));

CREATE TABLE BakimKaydi (BakimID INT PRIMARY KEY, ArizaID INT NOT NULL, PersonelID INT NOT NULL, BakimTarihi DATE NOT NULL, BakimSuresiSaat INT NOT NULL, Maliyet INT NOT NULL DEFAULT 0, Notlar VARCHAR(250), FOREIGN KEY (ArizaID) REFERENCES ArizaKaydi(ArizaID), FOREIGN KEY (PersonelID) REFERENCES Personel(PersonelID));

INSERT INTO Laboratuvar (LabID,LabAdi,Konum) VALUES (1,'Temel Bilgisayar Laboratuvari','A Blok 101'),(2,'Ag Laboratuvari','B Blok 204'),(3,'Programlama Laboratuvari','A Blok 305');

INSERT INTO Kategori (KategoriID,KategoriAdi) VALUES (1,'Bilgisayar'),(2,'Monitor'),(3,'Ag Cihazi'),(4,'Yazici');

INSERT INTO Ekipman (EkipmanID,LabID,KategoriID,EkipmanAdi,Marka,Model,Adet,AlimYili,Durum) VALUES (1,1,1,'Masaustu Bilgisayar','Dell','OptiPlex',20,2021,'Arizali'),(2,1,2,'Monitor','Samsung','S24R',15,2020,'Arizali'),(3,2,3,'Ag Switch','Cisco','2960',4,2022,'Calisiyor'),(4,2,3,'Access Point','TP-Link','EAP225',6,2024,'Bakimda'),(5,3,4,'Yazici','HP','LaserJet',2,2019,'Arizali'),(6,3,1,'Dizustu Bilgisayar','Lenovo','ThinkPad',10,2023,'Calisiyor'),(7,1,1,'Masaustu Bilgisayar','HP','ProDesk',12,2025,'Calisiyor');

INSERT INTO Ogrenci (OgrenciID,AdSoyad,Program,Telefon) VALUES (1,'Aylin Demir','Bilgisayar Programciligi','05000000001'),(2,'Efe Yilmaz','Bilgisayar Programciligi',NULL),(3,'Zeynep Kaya','Bilgisayar Programciligi','05000000003'),(4,'Mert Can','Bilgisayar Programciligi','05000000004');

INSERT INTO Personel (PersonelID,AdSoyad,Gorev) VALUES (1,'Murat Aydin','Bilgi Islem Uzmani'),(2,'Selin Yildiz','Teknik Personel'),(3,'Onur Arslan','Laboratuvar Sorumlusu');

INSERT INTO ArizaKaydi (ArizaID,EkipmanID,OgrenciID,ArizaTarihi,Aciklama,Oncelik,Durum) VALUES (1,1,1,'2026-10-02','Bilgisayar acilmiyor','Yuksek','Acik'),(2,2,2,'2026-10-12','Ekran goruntusu gelmiyor','Orta','Tamamlandi'),(3,5,3,'2026-11-05','Yazici kagit almiyor','Yuksek','Acik'),(4,4,NULL,'2026-11-20','Kablosuz ag kesiliyor','Dusuk','Bakimda'),(5,1,NULL,'2026-12-02','Klavye calismiyor','Orta','Acik');

INSERT INTO BakimKaydi (BakimID,ArizaID,PersonelID,BakimTarihi,BakimSuresiSaat,Maliyet,Notlar) VALUES (1,2,1,'2026-10-13',2,1200,'Kablo ve giris kontrol edildi'),(2,3,2,'2026-11-06',3,2500,'Besleme parcasi degistirildi'),(3,1,1,'2026-12-03',4,3200,'Guc kaynagi degistirildi'),(4,4,3,'2026-11-22',1,600,'Ag kablosu yenilendi');

-- 01 SELECT *
SELECT * FROM Kategori;

-- 02 Sutun secme
SELECT EkipmanAdi,Durum FROM Ekipman;

-- 03 WHERE
SELECT * FROM Ekipman WHERE Durum='Arizali';

-- 04 AND
SELECT * FROM ArizaKaydi WHERE Oncelik='Yuksek' AND Durum='Acik';

-- 05 OR
SELECT * FROM ArizaKaydi WHERE Durum='Acik' OR Durum='Bakimda';

-- 06 NOT
SELECT * FROM Ekipman WHERE NOT Durum='Calisiyor';

-- 07 DISTINCT
SELECT DISTINCT LabID FROM Ekipman;

-- 08 ORDER BY ASC
SELECT EkipmanAdi,AlimYili FROM Ekipman ORDER BY EkipmanAdi ASC;

-- 09 ORDER BY DESC
SELECT EkipmanAdi,AlimYili FROM Ekipman ORDER BY AlimYili DESC;

-- 10 LIMIT
SELECT EkipmanAdi,Adet FROM Ekipman ORDER BY Adet DESC LIMIT 3;

-- 11 LIKE
SELECT * FROM Ekipman WHERE EkipmanAdi LIKE '%Bilgisayar%';

-- 12 BETWEEN
SELECT * FROM Ekipman WHERE AlimYili BETWEEN 2020 AND 2024;

-- 13 IN
SELECT * FROM Ekipman WHERE KategoriID IN (1,3);

-- 14 IS NULL
SELECT * FROM Ogrenci WHERE Telefon IS NULL;

-- 15 COUNT
SELECT COUNT(*) AS EkipmanKaydi FROM Ekipman;

-- 16 SUM
SELECT SUM(Maliyet) AS ToplamBakimMaliyeti FROM BakimKaydi;

-- 17 AVG
SELECT AVG(BakimSuresiSaat) AS OrtalamaBakimSaati FROM BakimKaydi;

-- 18 MIN ve MAX
SELECT MIN(Maliyet) AS EnDusukMaliyet,MAX(Maliyet) AS EnYuksekMaliyet FROM BakimKaydi;

-- 19 GROUP BY
SELECT LabID,COUNT(*) AS EkipmanTuru FROM Ekipman GROUP BY LabID;

-- 20 HAVING
SELECT LabID,COUNT(*) AS EkipmanTuru FROM Ekipman GROUP BY LabID HAVING COUNT(*)>1;

-- 21 INNER JOIN
SELECT Ekipman.EkipmanAdi,Kategori.KategoriAdi FROM Ekipman INNER JOIN Kategori ON Ekipman.KategoriID=Kategori.KategoriID;

-- 22 LEFT JOIN
SELECT Laboratuvar.LabAdi,Ekipman.EkipmanAdi FROM Laboratuvar LEFT JOIN Ekipman ON Laboratuvar.LabID=Ekipman.LabID;

-- 23 Coklu JOIN
SELECT ArizaKaydi.ArizaTarihi,Ekipman.EkipmanAdi,Laboratuvar.LabAdi,Ogrenci.AdSoyad FROM ArizaKaydi JOIN Ekipman ON ArizaKaydi.EkipmanID=Ekipman.EkipmanID JOIN Laboratuvar ON Ekipman.LabID=Laboratuvar.LabID LEFT JOIN Ogrenci ON ArizaKaydi.OgrenciID=Ogrenci.OgrenciID;

-- 24 Tarih filtresi
SELECT * FROM ArizaKaydi WHERE ArizaTarihi>='2026-01-01';

-- 25 Alt sorgu
SELECT EkipmanAdi,Adet FROM Ekipman WHERE Adet>(SELECT AVG(Adet) FROM Ekipman);

-- 26 EXISTS
SELECT AdSoyad FROM Ogrenci o WHERE EXISTS (SELECT 1 FROM ArizaKaydi a WHERE a.OgrenciID=o.OgrenciID);

-- 27 LEFT JOIN ile kaydi olmayanlari bulma
SELECT o.AdSoyad FROM Ogrenci o LEFT JOIN ArizaKaydi a ON a.OgrenciID=o.OgrenciID WHERE a.ArizaID IS NULL;

-- 28 UNION
SELECT EkipmanAdi AS Kayit FROM Ekipman WHERE KategoriID=1 UNION SELECT EkipmanAdi FROM Ekipman WHERE Durum='Arizali';

-- 29 CASE
SELECT EkipmanAdi,Oncelik,CASE WHEN Oncelik='Yuksek' THEN 'Acil' WHEN Oncelik='Orta' THEN 'Normal' ELSE 'Dusuk' END AS OncelikEtiketi FROM ArizaKaydi JOIN Ekipman USING(EkipmanID);

-- 30 VIEW
CREATE OR REPLACE VIEW LaboratuvarArizaRaporu AS SELECT Laboratuvar.LabAdi,Ekipman.EkipmanAdi,COUNT(DISTINCT ArizaKaydi.ArizaID) AS ArizaSayisi,COALESCE((SELECT SUM(BakimKaydi.Maliyet) FROM BakimKaydi JOIN ArizaKaydi AS ArizaToplam ON BakimKaydi.ArizaID=ArizaToplam.ArizaID WHERE ArizaToplam.EkipmanID=Ekipman.EkipmanID),0) AS ToplamBakimMaliyeti FROM Laboratuvar JOIN Ekipman ON Laboratuvar.LabID=Ekipman.LabID LEFT JOIN ArizaKaydi ON Ekipman.EkipmanID=ArizaKaydi.EkipmanID GROUP BY Laboratuvar.LabID,Laboratuvar.LabAdi,Ekipman.EkipmanID,Ekipman.EkipmanAdi;

SELECT * FROM LaboratuvarArizaRaporu ORDER BY ArizaSayisi DESC;




