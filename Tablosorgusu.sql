SELECT 
    K.ad AS Kullanici,
    U.urun_ad AS Urun,
    SD.adet AS Adet,
    U.fiyat AS Birim_Fiyat,
    (U.fiyat * SD.adet) AS Toplam_Tutar,
    S.tarih AS Siparis_Tarihi
FROM Siparis_Detay SD
JOIN Siparisler S ON SD.siparis_id = S.id
JOIN Kullanicilar K ON S.kullanici_id = K.id
JOIN Urunler U ON SD.urun_id = U.id
ORDER BY S.tarih DESC;