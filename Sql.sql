USE FAKULTE
SELECT * FROM ogrenci
SELECT adi FROM ogrenci
SELECT ogr_no,adi,soyadi  FROM ogrenci where adi <> 'A%'
SELECT * FROM ogrenci WHERE adi='Emre'
SELECT adi,soyadi FROM ogrenci WHERE cinsiyet = 1
SELECT ogr_no,ders_kodu,vize  FROM  notlar where vize > 70 
SELECT adi,soyadi,dogum_yeri  FROM ogrenci where adi like 'F%'
SELECT adi,soyadi,ogr_no  FROM ogrenci where soyadi like '%OÐLU'
SELECT * FROM ogrenci where adi like '%AY%'
SELECT * FROM ogrenci where adi='Uður' and dogum_yeri='Ýstanbul'
SELECT * FROM ogrenci where adi='Uður' or dogum_yeri='Ýstanbul'
SELECT * FROM ogrenci where adi IN ('Mert','Emre','Burak')
SELECT adi,soyadi,dogum_yeri FROM ogrenci where dogum_yeri='LÜLEBURGAZ' AND cinsiyet=1
SELECT * FROM ogrenci WHERE adi like 'E%' and bol_no=1
SELECT adi,dogum_tar FROM ogrenci WHERE dogum_tar like'%1999%' 
SELECT adi,dogum_tar FROM ogrenci where dogum_tar between '01.01.1997' and '12.31.1997' order by dogum_tar DESC
SELECT * FROM ogrenci WHERE dogum_yeri IN ('Edirne','Çanakkale')
SELeCT ogr_no,ders_kodu,vize,final FROM notlar where ders_kodu IN (102,105)
SELECT adi,soyadi INTO ogrenci_adlari FROM ogrenci 
SELECT adi,soyadi FROM ogrenci ORDER BY adi desc
--• Notlar tablosunu ders koduna göre azalan ve final sýnavýna göre artan olarak sýralayýn
SELECT * FROM notlar ORDER BY ders_kodu DESC , final asc
SELECT DISTINCT dogum_yeri from ogrenci 
SELECT ogr_no as NUMARA,adi as AD,soyadi as SOYAD FROM ogrenci order by dogum_tar asc 
SELECT ogr_no,adi,soyadi,YEAR(GETDATE())-YEAR(dogum_tar) as YAS FROM ogrenci


SELECT ogr_no,adi+' '+soyadi as 'ad soyad' FROM ogrenci order by 'ad soyad' DESC






 Öðrencilerin numarasýný, ad ve soyad bilgilerini (tek alan altýnda 
aralarýnda boþluk býrakarak, ad soyad alanýna göre azalan) ekrandaki 
gibi listeleyen SELECT sorgusunu yazýn



