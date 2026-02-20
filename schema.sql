CREATE TABLE Kullanicilar(
    id INT PRIMARY KEY IDENTITY(1,1),
    ad VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE Kategoriler(
    id INT PRIMARY KEY IDENTITY(1,1),
    kategori_ad VARCHAR(50)
);

CREATE TABLE Urunler(
    id INT PRIMARY KEY IDENTITY(1,1),
    urun_ad VARCHAR(100),
    fiyat DECIMAL(10,2),
    kategori_id INT,
    FOREIGN KEY (kategori_id) REFERENCES Kategoriler(id)
);

CREATE TABLE Siparisler(
    id INT PRIMARY KEY IDENTITY(1,1),
    kullanici_id INT,
    tarih DATE,
    FOREIGN KEY (kullanici_id) REFERENCES Kullanicilar(id)
);

CREATE TABLE Siparis_Detay(
    id INT PRIMARY KEY IDENTITY(1,1),
    siparis_id INT,
    urun_id INT,
    adet INT,
    FOREIGN KEY (siparis_id) REFERENCES Siparisler(id),
    FOREIGN KEY (urun_id) REFERENCES Urunler(id)
);