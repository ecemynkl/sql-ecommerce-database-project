SELECT TOP 1 K.ad, COUNT(*) AS siparis_sayisi
FROM Siparisler S, Kullanicilar K
WHERE S.kullanici_id = K.id
GROUP BY K.ad
ORDER BY siparis_sayisi DESC;

SELECT TOP 1 U.urun_ad, SUM(adet) toplam
FROM Siparis_Detay SD, Urunler U
WHERE SD.urun_id = U.id
GROUP BY U.urun_ad
ORDER BY toplam DESC;

SELECT urun_ad
FROM Urunler
WHERE id NOT IN (
SELECT urun_id FROM Siparis_Detay
);

SELECT SUM(U.fiyat * SD.adet) toplam_ciro
FROM Siparisler S, Siparis_Detay SD, Urunler U
WHERE S.id = SD.siparis_id
AND SD.urun_id = U.id
AND S.tarih >= DATEADD(DAY,-30,GETDATE());

SELECT K.kategori_ad, SUM(SD.adet) toplam
FROM Siparis_Detay SD, Urunler U, Kategoriler K
WHERE SD.urun_id = U.id
AND U.kategori_id = K.id
GROUP BY K.kategori_ad;