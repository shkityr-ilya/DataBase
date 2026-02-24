-- Создание таблицы "Жанр"
CREATE TABLE IF NOT EXISTS Genre (
	genre_id SERIAL  PRIMARY KEY,
	title VARCHAR (50) NOT NULL
	);

-- Создание таблицы "Исполнитель"
CREATE TABLE IF NOT EXISTS Performer (
	performer_id SERIAL  PRIMARY KEY,
	name VARCHAR (50) NOT NULL
	);

-- Создание таблицы "Альбом"
CREATE TABLE IF NOT EXISTS Album (
	album_id SERIAL  PRIMARY KEY,
	title VARCHAR (50) NOT NULL,
	year_of_release SMALLINT NOT NULL
	);

-- Создание таблицы "Трек"
CREATE TABLE IF NOT EXISTS Track (
	track_id SERIAL PRIMARY KEY,
	title VARCHAR (50) NOT NULL,
	duration INTERVAL NOT NULL,
	album_id INT REFERENCES Album (album_id)
);

-- Создание таблицы "Жанр_Исполнитель"
CREATE TABLE IF NOT EXISTS Genre_Performer (
	genre_performer_id SERIAL PRIMARY KEY,
	genre_id INT REFERENCES Genre (genre_id),
	performer_id INT REFERENCES Performer (performer_id)
);

-- Создание таблицы "Альбом_Исполнитель"
CREATE TABLE IF NOT EXISTS Album_Performer (
	album_performer_id SERIAL PRIMARY KEY,
	album_id INT REFERENCES Album (album_id),
	performer_id INT REFERENCES Performer (performer_id)
);

-- Создание таблицы "Сборник"
CREATE TABLE IF NOT EXISTS Collection (
	collection_id SERIAL PRIMARY KEY,
	title VARCHAR (50) NOT NULL,
	year_of_release SMALLINT NOT NULL
);

-- Создание таблицы "Трек_Сборник"
CREATE TABLE IF NOT EXISTS Track_Collection (
	track_collection_id SERIAL PRIMARY KEY,
	track_id INT REFERENCES Track (track_id),
	collection_id INT REFERENCES Collection (collection_id)
);