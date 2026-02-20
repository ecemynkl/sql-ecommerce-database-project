INSERT INTO Kategoriler(kategori_ad) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Ev'),
('Spor');

INSERT INTO Kullanicilar(ad,email) VALUES
('Ali','ali@mail.com'),
('Ayşe','ayse@mail.com'),
('Can','can@mail.com'),
('İlkan','ilkan@mail.com'),
('Fazilet','fazilet@mail.com'),
('İrfan','irfan@mail.com'),
('Zeynep','zeynep@mail.com'),
('Mehmet','mehmet@mail.com'),
('Ece','ece@mail.com'),
('Kerem','kerem@mail.com'),
('Berk','berk@mail.com'),
('Selin','selin@mail.com'),
('Okan','okan@mail.com'),
('Burak','burak@mail.com'),
('Gizem','gizem@mail.com'),
('Mert','mert@mail.com'),
('Deniz','deniz@mail.com'),
('Sude','sude@mail.com'),
('Hakan','hakan@mail.com'),
('Derya','derya@mail.com');

INSERT INTO Urunler(urun_ad,fiyat,kategori_id) VALUES
('Laptop',25000,1),
('Telefon',15000,1),
('Kulaklık',2000,1),
('Tshirt',300,2),
('Pantolon',700,2),
('Ceket',1200,2),
('Roman',150,3),
('Defter',50,3),
('Kalem',20,3),
('Masa',2000,4),
('Sandalye',800,4),
('Lamba',400,4),
('Dumbell',600,5),
('Yoga Mat',300,5),
('Koşu Bandı',9000,5),
('Tablet',8000,1),
('Saat',5000,1),
('Mont',1500,2),
('Ayakkabı',1200,2),
('Ansiklopedi',500,3),
('Dolap',4000,4),
('Halı',1000,4),
('Bisiklet',7000,5),
('Top',250,5),
('Mouse',350,1),
('Klavye',900,1),
('Gözlük',600,2),
('Şapka',200,2),
('Dergi',80,3),
('Ayna',650,4);

DECLARE @i INT = 1
WHILE @i <= 50
BEGIN
INSERT INTO Siparisler(kullanici_id,tarih)
VALUES ((ABS(CHECKSUM(NEWID())) % 20)+1 , DATEADD(DAY,-@i,GETDATE()))
SET @i = @i + 1
END


INSERT INTO Siparis_Detay(siparis_id,urun_id,adet)
SELECT id,
       (ABS(CHECKSUM(NEWID())) % 30)+1,
       (ABS(CHECKSUM(NEWID())) % 5)+1
FROM Siparisler;



