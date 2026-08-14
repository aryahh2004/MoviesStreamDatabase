CREATE DATABASE MovieStreamDB;

use MovieStreamDB;

create table Movies (
    Movie_ID int primary key,
    Movie_Name varchar(50) not null,
    Genre varchar(30) not null,
    Language varchar(30) not null,
    Rating decimal(3,1),
    Duration_Min int,
    Release_Year int
);

insert into Movies
(Movie_ID, Movie_Name, Genre, Language, Rating, Duration_Min, Release_Year)
values
(101, 'Leo', 'Action', 'Tamil', 8.2, 164, 2023),
(102, 'Premalu', 'Romance', 'Malayalam', 8.5, 156, 2024),
(103, 'KGF', 'Action', 'Kannada', 8.4, 168, 2018),
(104, 'Drishyam', 'Thriller', 'Malayalam', 8.6, 160, 2013),
(105, 'Jawan', 'Action', 'Hindi', 7.4, 169, 2023),
(106, '96', 'Romance', 'Tamil', 8.5, 158, 2018);


select * from Movies;
select Movie_Name, Rating from Movies;

select distinct Genre from Movies;

select  distinct Language from Movies;

select * from Movies limit 3;

select * from Movies order by Rating desc limit 2;

select * from Movies where Rating > 8.0;

select * from Movies where Release_Year > 2020;

select * from Movies where Genre = 'Action';

select * from Movies order by Rating desc;

select * from Movies order by Release_Year asc;

select max(Rating) as Maximum_Rating from Movies;

select min(Duration_Min) as Minimum_Duration from Movies;

select avg(Rating) as Average_Rating from Movies;

select Genre, count(*) as Movie_Count from Movies group by Genre;

select Language, avg(Rating) as Average_Rating from Movies group by Language;

select Language, avg(Rating) as Average_Rating from Movies group by Language;

select Genre, count(*) as Movie_Count from Movies group by  Genre having count(*) > 1;

select Language, count(*) as Movie_Count from Movies group by Language having count(*) > 1;