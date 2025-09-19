SELECT * FROM bolumler
SELECT * FROM ogrenci
SElect * from notlar
--INSERT INTO bolumler VALUES(8,'Mimarlýk')
--UPDATE ogrenci SET telefon=5415062981 WHERE ogr_no=1094513146
--DELETE from ogrenci where ogr_no = 1165613036
--DELETE FROM notlar where ogr_no=1165613036
SELECT * FROM ogrenci WHERE  ogr_no=1195613018
 --Vize notu 70 ve üzeri olan öðrencilerin; öðrenci numarasý, ders kodu ve vize notu bilgilerini listeleyelim
 SELECT ogr_no,ders_kodu,vize from notlar WHERE vize>=70
 -- Doðum günü 14 Ekim 1997 olan öðrencilerin bilgilerini listeleyelim.
 SELECT * FROM ogrenci WHERE dogum_tar='1997.10.14'
 -- Adý F ile baþlayan öðrencilerin adýný, soyadýný ve doðum yeri bilgilerini listeleyelim.
 SELECT adi,soyadi,dogum_tar,dogum_yeri from  ogrenci where adi LIKE 'F%'
--Adý Mert, Emre ve Burak olan öðrencileri listeleyelim
SELECT DISTINCT dogum_yeri FROM ogrenci
SELECT adi, soyadi from ogrenci
--Öðrencilerin numara, ad, soyad ve yaþ bilgilerini, yaþa göre küçükten büyüðe listeleyen SQL sorgusunu yazýn.

SELECT adi,soyadi,dogum_tar,Year(GETDATE())-YEAR(dogum_tar) AS YAÞ FROM ogrenci WHERE adi like 'Yaþar%' ORDER BY YAÞ 
-- Öðrencilerin numarasýný, ad ve soyad bilgilerini (tek alan altýnda aralarýnda boþluk býrakarak, ad soyad alanýna göre azalan) ekrandaki gibi listeleyen SELECT sorgusunu yazýn
SELECT ogr_no,adi+' '+soyadi as 'AD SOYAD' from ogrenci order by 'AD SOYAD' desc
--1999 ve 2001 yýllarý arasýnda doðan kýz öðrencilerin adýný, soyadýný ve doðum tarihi bilgilerini doðum tarihine göre artan olacak þekilde ekranda listeleyin

SELECT adi,soyadi,dogum_tar from ogrenci where (YEAR(dogum_tar) BETWEEN  1999 AND 2001) AND cinsiyet=1
SELECT TOP 10 PERCENT  ogr_no,adi,soyadi FROM ogrenci
SELECT adi,soyadi,SUBSTRING(adi,1,2) from ogrenci 
SELECT adi,soyadi,LEN(adi) from ogrenci 
SELECT adi,soyadi,CHARINDEX('Yaþar',adi) from ogrenci 

SELECT adi+' '+soyadi+' '+STR(ogr_no) FROM ogrenci
SELECT adi,soyadi,DATEDIFF(DAY,dogum_tar,GETDATE()) as fark from ogrenci
SELECT adi,soyadi,DATEDIFF(YY,dogum_tar,GETDATE()) as yas from ogrenci
SELECT adi,soyadi,YEAR(DATEADD(YY,3,GETDATE())) as fark from ogrenci
SELECT ABS(-1)
SELECT FLOOR(23.66)
SELECT CEILING(22.10)
SELECT ROUND(12.85,0)
SELECT ROUND(12.355,2)
SELECT ogr_no,vize,final,FLOOR(ROUND(vize*0.4+final*0.6,0)) as 'ORTALAMA BÝLGÝSÝ' from notlar
SELECT POWER(3,2)
SELECT SQRT(225)
SELECT FLOOR(RAND()*10)
SELECT adi,soyadi,CONVERT(varchar,dogum_tar)+' '+adi as 'Adý ve Dogum Tarihi' FROM ogrenci
SELECT adi,soyadi,CAST(dogum_tar as varchar) from ogrenci
-- Öðrencilerin yýlýn kaçýncý günü doðduðunu ekrandaki gibi listeleyen SQL kodunu yazýnýz
SELECT adi,soyadi,DATEPART(Y,dogum_tar) as GÜN from ogrenci order by GÜN
--Öðrencilerin haftanýn kaçýncý günü doðduðunu ekrandaki gibi listeleyen SQL kodunu yazýnýz. 
SELECT adi,soyadi,DATEPART(W,dogum_tar) FROM ogrenci
--. Bugün doðum günü olan öðrencileri listeleyin.
SELECT adi,soyadi,dogum_tar from ogrenci WHERE DATEPART(MONTH,dogum_tar)=DATEPART(MONTH,GETDATE()) and DATEPART(DAY,dogum_tar)=DATEPART(DAY,GETDATE())
SELECT * FROM ogrenci WHERE DAY(dogum_tar)= DAY(GETDATE()) and MONTH(dogum_tar)=MONTH(GETDATE())
 --Bu ay içerisinde doðan öðrencileri listeleyin.
 SELECT adi,soyadi,dogum_tar from ogrenci WHERE DATEPART(MONTH,dogum_tar)=DATEPART(MONTH,GETDATE())
 SELECT * from ogrenci where MONTH(dogum_tar)=MONTH(GETDATE())
--Öðrencilerin doðduklarý günden bugüne kaç gün geçtiðini veren SQL kodunu yazýn
SELECT *,DATEDIFF(DAY,dogum_tar,GETDATE()) FROM ogrenci

SELECT adi+' '+soyadi+' '+STR(ogr_no)  FROM ogrenci
SELECT adi+' '+soyadi+' '+CONVERT(varchar,dogum_tar)  FROM ogrenci
SELECT adi+' '+soyadi+' '+CAST(dogum_tar AS  varchar )  FROM ogrenci