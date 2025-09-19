--ASCII
--select ASCII('Y')

--CHAR
--SELECT CHAR(ASCII('Y'))
--SUBSTRING
--SELECT SUBSTRING('YAÞAR APAYDIN',7,7)

--CHARINDEX
--SELECT CHARINDEX('A','YAÞAR APAYDIN',1)
--CONCAT
--SELECT 'YAÞAR' + ' APAYDIN'
--SELECT  CONCAT_WS(' ','YAÞAR','APAYDIN','MERHABA')
/*
USE ETRADE4
SELECT --CONCAT('KULLANICI ADI: ',USERNAME_,' ','ADI SOYADI: ',NAMESURNAME,' ','ÞÝFRE: ',PASSWORD_) ,
CONCAT_WS('  ','KULLANICI ADI:',USERNAME_,'ADI SOYADI:',NAMESURNAME,'ÞÝFRE:',PASSWORD_)
FROM USERS*/

--FORMAT
--SELECT FORMAT(GETDATE(),'d','zh-cn')

/*select left('Yaþar Apaydýn',5)
select RIGHT('YAÞAR APAYDIN',7)
SELECT LEN('1237846387231283')
*/
--SELECT LEFT('YAÞAR APAYDIN',CHARINDEX(' ','YAÞAR APAYDIN')),RIGHT('YAÞAR APAYDIN',LEN('YAÞAR APAYDIN')-CHARINDEX(' ','YAÞAR APAYDIN'))
--TRIM,LTRIM,RTRIM
--SELECT RTRIM(' YAÞAR APAYDIN ')
--LOWER,UPPER,REVERSE,REPLICATE
/*SELECT LOWER('YAÞAR')
SELECT UPPER('yaþar')
select reverse('YAÞAR')
select REPLICATE(0,10)*/
--REPLACE
--SELECT REPLACE('YAÞAR APAYDIN','YAÞAR','AHMET')
DECLARE @CUMLE AS VARCHAR(max)
SET  @CUMLE='Bir yazýyý þekil, anlatým ve noktalama özellikleriyle oluþturan kelimelerin bütününe metin adý verilir. Diðer bir ifadeyle metin, iletiþim kurmak için oluþturulan cümleler topluluðudur. Sözlü ya da yazýlý iletiþim için üretilen anlamlý yapýdýr. Yazar, iletmek istediði mesajý metin aracýlýðýyla ifade eder.Bir metin, aralarýnda anlam, anlatým bakýmýndan iliþki ve bütünlük bulunan paragraflardan oluþur. Ýyi kurgulanmýþ bir metinde, her paragraf bir düþünce birimidir.
Metindeki paragraf sayýsý, o metnin içerdiði düþünce sayýsýný verir.
Bunun nedeniyse her düþüncenin bir paragrafta tam olarak ortaya konmasýdýr. Sözcükler seslerden, cümleler sözcüklerden, paragraflar ise cümlelerden oluþur.'
--set @CUMLE=REPLACE(@CUMLE,'metin','harf')
declare @sayý1 as int 
declare @sayý2 as int 
set @sayý1=len(@CUMLE)
SET @CUMLE=REPLACE(@CUMLE,'metin','')
set @sayý2=len(@CUMLE)
SELECT (@sayý1-@sayý2)/LEN('metin')

--SELECT @CUMLE



