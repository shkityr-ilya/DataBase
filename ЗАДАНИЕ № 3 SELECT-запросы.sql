-- Задание № 3

-- 1.	Количество исполнителей в каждом жанре.
SELECT genre.title, COUNT(performer.performer_id)
FROM genre
JOIN genre_performer ON genre.genre_id = genre_performer.genre_id
JOIN performer ON genre_performer.performer_id = performer.performer_id
GROUP BY genre.genre_id, genre.title
ORDER BY COUNT(DISTINCT performer.performer_id) DESC;

-- 2.	Количество треков, вошедших в альбомы 2019–2020 годов.
SELECT COUNT (track.track_id)
FROM track
JOIN album ON track.album_id = album.album_id
WHERE album.year_of_release IN (2019, 2020);

-- 3.	Средняя продолжительность треков по каждому альбому.
SELECT album.title, AVG(track.duration) AS avg_track_duration
FROM track
JOIN album ON track.album_id = album.album_id
GROUP BY album.album_id, album.title
ORDER BY album.title;

-- 4.	Все исполнители, которые не выпустили альбомы в 2020 году.
SELECT name 
FROM performer 
WHERE performer_id NOT IN (
    SELECT DISTINCT performer_id 
    FROM album_performer 
    JOIN album ON album_performer.album_id = album.album_id 
    WHERE album.year_of_release = 2020
);

-- 5.	Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами).
SELECT DISTINCT collection.title
FROM collection
JOIN track_collection ON collection.collection_id = track_collection.collection_id
JOIN track ON track_collection.track_id = track.track_id
JOIN album ON track.album_id = album.album_id
JOIN album_performer ON album.album_id = album_performer.album_id
JOIN performer ON album_performer.performer_id = performer.performer_id
WHERE performer.name = 'Eminem'
