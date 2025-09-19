create database okul5
use okul5
CREATE TABLE uye(uye_no int primary key,uye_adi varchar(30), uye_soyadi varchar(30), adres varchar(50), aktifMi int)
create table odunc(odunc_no int primary key, kitap_no varchar(30), uye_no varchar(30), verme_tarihi date, verme_suresi time, geldimi int FOREIGN KEY (odunc_no) references uye(uye_no))
create table tur(tur_no int primary key,
	tur_aciklama varchar(30))
create table kitap_tur(kitap_tur_no int primary key,
	kitap_no varchar(30),
	tur_no varchar(30),
	foreign key (kitap_tur_no) references tur(tur_no))
create table yazar(yazar_no int primary key,
	yazar_adi varchar(30),
	yazar_soyadi varchar(30),
	dogum_tar date,
	biyografi varchar(30))
create table kitap_yazar (kitap_yazar_no int primary key,
	yazar_no varchar(30),
	kitap_no varchar(30),
	foreign key(kitap_yazar_no) references yazar(yazar_no))
create table kitap(kitap_no int primary key,
	kitap_adi varchar(30),
	isbn_no varchar(30),
	sayfa_sayisi varchar(4),
	kitap_ozeti varchar(50),
	foreign key (kitap_no) references kitap_tur(kitap_tur_no),
	foreign key(kitap_no) references odunc(odunc_no),
	foreign key (kitap_no) references kitap_yazar(kitap_yazar_no));
