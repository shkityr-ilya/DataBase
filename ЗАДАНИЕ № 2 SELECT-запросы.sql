-- Задание № 2

-- 1.	Название и продолжительность самого длительного трека.
SELECT title, duration
FROM track
ORDER BY duration desc
LIMIT 1

-- 2.	Название треков, продолжительность которых не менее 3 минут 30 секунд.
SELECT title, duration
FROM track
WHERE duration >= '00:03:30'
-- 3.	Названия сборников, вышедших в период с 2018 по 2020 год включительно.
SELECT title, year_of_release
FROM collection
WHERE year_of_release BETWEEN 2018 AND 2020

-- 4.	Исполнители, чьё имя состоит из одного слова.
SELECT name
FROM performer
WHERE name NOT LIKE '% %'; 

-- 5.	Название треков, которые содержат слово «мой» или «my».
SELECT title
FROM track
WHERE title ILIKE 'my' 
    OR title ILIKE 'my %'
    OR title ILIKE '% my'
    OR title ILIKE '% my %'
    OR title ILIKE 'мой' 
    OR title ILIKE 'мой %'
    OR title ILIKE '% мой'
    OR title ILIKE '% мой %';

