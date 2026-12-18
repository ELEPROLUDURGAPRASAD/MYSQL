create database first;
show databases;
drop database movies;
use first;
CREATE TABLE first(
movies_id INT,
tittle VARCHAR(100),
relase_year YEAR,
language VARCHAR(50),
duration_minutes INT,
rating DECIMAL(3,1),
DIRECTOR_ID INT
);

SHOW TABLES;
SELECT * from first;
CREATE DATABASE MOVIE;
USE  MOVIE;
drop  table movies;
drop table directors;
CREATE TABLE Movies(
movie_id INT PRIMARY KEY AUTO_INCREMENT,
MOVIE_NAME VARCHAR(200) NOT NULL,
RELEASE_YEAR YEAR,
BUDGET BIGINT,
COLLECTION BIGINT,
RATING DECIMAL(3,2),
DIRECTOR_ID INT,
FOREIGN KEY (DIRECTOR_ID)
 REFERENCES DIRECTORS(director_iD) 
);
CREATE TABLE DIRECTORS(
director_ID int PRIMARY KEY AUTO_INCREMENT,  
name VARCHAR(225) NOT NULL,
DOB DATE,
gender CHAR(1),
NATIONALITY VARCHAR(100),
DEBUT_YEAR YEAR
);
create table actors(
actor_id int primary key auto_increment,
name varchar(200) not null,
dob date,
gender char(1),
nationality varchar(100)
);

CREATE TABLE MOVIE_CAST(
MOVIE_ID INT,
ACTor_ID int ,
ROLE_NAME VARCHAR(225),
SCREEN_TIME_MINUTES INT,
FOREIGN KEY (MOVIE_ID)REFERENCES MOVIES(MOVIE_ID),
FOREIGN KEY(ACTOR_ID) REFERENCES ACTORS(ACTOR_ID),
PRIMARY KEY(MOVIE_ID,ACTOR_ID)
);
CREATE TABLE BOX_OFFICE(
MOVIE_ID INT primary key,
BUJECT BIGINT,
BOX_OFFICE_COLLECTION BIGINT,
DOMESTIC_COLLECTION BIGINT,
INTERNATIONAL_COLLECTION bigint,
FOREIGN KEY(MOVIE_ID)REFERENCES MOVIES(MOVIE_ID)
);
insert into directors(name ,DOB,NATIONALITY ,gender,debut_year)values
('s.s.rajampuli','1908-10-10','indian','m',2025),
('trivikeam srinivas','1966-11-07','indian','m' ,2014);
insert into directors(name ,DOB,NATIONALITY ,DEBUT_YEAR)values 
('Sukumar', '1970-01-11', 'Indian', 2004),
('Koratala Siva', '1975-06-15', 'Indian', 2013),
('Puri Jagannadh', '1966-09-28', 'Indian', 2000),
('Boyapati Srinu', '1970-04-25', 'Indian', 2005),
('V. V. Vinayak', '1972-10-09', 'Indian', 2002),
('Krish Jagarlamudi', '1978-11-11', 'Indian', 2008),
('Shekhar Kammula', '1972-02-04', 'Indian', 2000),
('Gautham Vasudev Menon', '1973-02-25', 'Indian', 2001);
INSERT INTO ACTORS (name, dob, gender, nationality)
VALUES
('Prabhas', '1979-10-23', 'M', 'Indian'),
('Allu Arjun', '1982-04-08', 'M', 'Indian'),
('Ram Charan', '1985-03-27', 'M', 'Indian'),
('Jr NTR', '1983-05-20', 'M', 'Indian'),
('Mahesh Babu', '1975-08-09', 'M', 'Indian'),
('Pawan Kalyan', '1971-09-02', 'M', 'Indian'),
('Nani', '1984-02-24', 'M', 'Indian'),
('Vijay Deverakonda', '1989-05-09', 'M', 'Indian'),
('Chiranjeevi', '1955-08-22', 'M', 'Indian'),
('Ravi Teja', '1968-01-26', 'M', 'Indian');
INSERT INTO MOVIES
(MOVIE_NAME, RELEASE_YEAR, BUDGET, COLLECTION, RATING, DIRECTOR_ID)
VALUES
('Baahubali: The Beginning', 2015, 180000000, 650000000, 8.0, 1),
('RRR', 2022, 550000000, 1200000000, 8.0, 1),
('Pushpa: The Rise', 2021, 200000000, 350000000, 7.6, 3),
('Ala Vaikunthapurramuloo', 2020, 100000000, 260000000, 7.3, 2),
('Pokiri', 2006, 120000000, 670000000, 8.0, 4),
('Srimanthudu', 2015, 400000000, 2000000000, 7.5, 5),
('Legend', 2014, 50000000, 100000000, 6.5, 6),
('Tagore', 2003, 100000000, 200000000, 7.9, 7),
('Fidaa', 2017, 130000000, 900000000, 7.4, 8),
('Mahanati', 2018, 250000000, 800000000, 8.4, 10);
INSERT INTO MOVIE_CAST
(MOVIE_ID, ACTOR_ID, ROLE_NAME, SCREEN_TIME_MINUTES)
VALUES
(1, 1, 'Baahubali', 150),
(2, 2, 'Pushpa Raj', 160),
(3, 3, 'Ram', 140),
(4, 4, 'Komaram Bheem', 155),
(5, 5, 'Ajay', 130),
(6, 6, 'Gabbar Singh', 145),
(7, 7, 'Surya', 135),
(8, 8, 'Vijay', 125),
(9, 9, 'Siddha', 150),
(10, 10, 'Ravi', 140);
INSERT INTO BOX_OFFICE
(MOVIE_ID, BUJECT, BOX_OFFICE_COLLECTION,
DOMESTIC_COLLECTION, INTERNATIONAL_COLLECTION)
VALUES
(1, 180000000, 650000000, 350000000, 300000000),
(2, 200000000, 350000000, 250000000, 100000000),
(3, 500000000, 1200000000, 700000000, 500000000),
(4, 550000000, 1200000000, 650000000, 550000000),
(5, 150000000, 300000000, 200000000, 100000000),
(6, 70000000, 150000000, 120000000, 30000000),
(7, 30000000, 100000000, 80000000, 20000000),
(8, 50000000, 100000000, 70000000, 30000000),
(9, 300000000, 500000000, 300000000, 200000000),
(10, 50000000, 150000000, 100000000, 50000000);
SELECT * FROM ACTORS;
select * from DIRECTORS;
DELETE FROM DIRECTORS
WHERE director_ID > 10;
SELECT * FROM MOVIES;
SELECT * FROM MOVIE_CAST;
SELECT * FROM BOX_OFFICE;
DELETE FROM ACTORS
WHERE actor_id > 0;
select * from BOX_OFFICE;
select * from directors;
SELECT * FROM MOVIES;
drop table actors;
show tables;
SELECT actor_id, name FROM ACTORS;

SELECT actor_id, name FROM ACTORS;

 