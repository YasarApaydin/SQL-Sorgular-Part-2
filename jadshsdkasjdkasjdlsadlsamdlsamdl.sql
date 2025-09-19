create database okul2;
use okul2;
create table bolumler
(bol_no int PRIMARY KEY,bol_adi varchar(50) );
CREATE TABLE ogrenci(
ogr_no int primary key,
adi varchar(50),
dogum_yeri varchar(50),dogum_tar date,tel varchar(11),
FOREIGN KEY (ogr_no) references bolumler(bol_no));
create table notlar(not_id int primary key ,ogr_no int,ders_kodu int ,foreign key (not_id) references ogrenci(ogr_no));
CREATE TABLE dersler(ders_kodu int primary key ,ders_adi varchar(30),kredisi int , hocasi int , akts int,CONSTRAINT FK_notlar FOREIGN KEY(ders_kodu)  references   notlar(not_id) )
CREATE TABLE hocalar(hoca_no int primary key ,ad varchar(50),soyad varchar(30),unvan varchar(30),CONSTRAINT FK_hoca_no FOREIGN KEY (hoca_no)  references dersler(ders_kodu) )



