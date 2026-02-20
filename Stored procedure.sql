CREATE PROCEDURE yeni_siparis_ekle
    @kullanici_id INT,
    @tarih DATE
AS
BEGIN
    INSERT INTO Siparisler (kullanici_id, tarih)
    VALUES (@kullanici_id, @tarih)
END;
GO

