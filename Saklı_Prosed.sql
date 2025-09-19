create procedure ogrenci_listele
as
SELECT  ogr_no,adi,soyadi,bol_adi  from ogrenci,bolumler where ogrenci.bol_no=bolumler.bol_no

exec ogrenci_listele

create procedure  ogrencileri_list
(
@numara INT
)
as 
SELECT ogr_no, adi, soyadi, bol_adi FROM ogrenci, bolumler
WHERE ogrenci.bol_no = bolumler.bol_no AND ogr_no = @numara

exec ogrencileri_list 1094513146


create procedure ogrenci_ad
(
@ad VARCHAR(20)

)AS 
SELECT ogr_no,adi,soyadi,bol_adi from ogrenci,bolumler where bolumler.bol_no=ogrenci.bol_no and ogrenci.adi like @ad+'%'

exec ogrenci_ad 'Y'



create procedure ogrenci_ekle1
(
@numara int,
@adi varchar(20),
@soyadi varchar(20),
@dog_tar date,
@dog_yer varchar(30),
@cins bit,
@adres varchar(20),
@tel varchar(11),
@bolum int
 )
as
IF EXISTS(SELECT * from ogrenci where ogr_no=@numara)
Begin
Print ('Sistemde Öðrenci No Mevcut. Ekleme Yapýlamaz!')
END
else 
begin 
INSERT INTO ogrenci values (@numara,@adi,@soyadi,@dog_yer,@dog_tar,@cins,@adres,@tel,@bolum)
end



exec  ogrenci_ekle1 1094513145,'dsk','ssa','hatay','19991105',0,'dasas','12345678909',2


select * from ogrenci order by ogr_no asc


 --FAKULTE veritabanýnda ogrenci tablosuna ogr_no parametre olarak alan güncelleme yapýlacak 
 --herhangi bir kayýt için güncelleme iþlemini gerçekleþtiren ogrenci_guncelle saklý prosedürünü yazalým

 create procedure ogrenci_guncelle2
 (
 @numara bigint,
@adi varchar(25),
@soyadi varchar(20),
@dog_yer varchar(50),
@dog_tar date,
@cins bit,
@adres varchar(MAX),
@tel varchar(11),
@bolum int
 )as
UPDATE ogrenci SET adi=@adi,soyadi=@soyadi,dogum_yeri=@dog_yer,dogum_tar=@dog_tar,cinsiyet=@cins,adres=@adres,telefon=@tel,bol_no=@bolum
where ogr_no=@numara


SELECT * from ogrenci where ogr_no= 1095613033

exec ogrenci_guncelle2 1095613033,'Merve','Akkaya','Ýstanbul','05.16.1998',1,' ',' ',1

select * from ogrenci


 --ogrenci tablosu için ogr_no parametre olarak alan ve silme iþlemini gerçekleþtiren ogrenci_silsaklý prosedürünü yazalým


create procedure ogrenci_sil
(
@numara int
)
as
if exists(Select * from ogrenci where ogr_no=@numara)
 begin
   Delete from ogrenci where ogr_no=@numara
   print 'ogrenci silindi'
 end
else 
  begin
  print'Tabloda girdiðiniz ogr_no ile uyuþan bir öðrenci blunmamaktadýr.'
 end


exec ogrenci_sil 1095613034332

create procedure sp_ogrenci_bul2
as

DECLARE @numara int
DECLARE @adi varchar(20)
DECLARE @soyadi varchar(20)

SELECT * FROM ogrenci where ogr_no=@numara or adi like @adi + '%' or  soyadi like @soyadi + '%'




 exec sp_ogrenci_bul2 1095613033
