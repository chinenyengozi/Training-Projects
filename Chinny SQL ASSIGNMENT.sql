create table if not exists spotify(
track_name VARCHAR(100) NOT NULL,
artist_name VARCHAR(100) NOT NULL,
artist_count SMALLINT NOT NULL,	
released_year INT NOT NULL,
released_month SMALLINT NOT NULL,
released_day SMALLINT NOT NULL,
in_spotify_playlists BIGINT NOT NULL,	
in_spotify_charts 	SMALLINT NOT NULL,
streams BIGINT NOT NULL,	
in_apple_playlists INT NOT NULL,	
in_apple_charts INT NOT NULL,	
in_deezer_playlists	INT NOT NULL,
in_deezer_charts SMALLINT NOT NULL,	
in_shazam_charts INT NOT NULL,	
bpm	INT NOT NULL,
music_key VARCHAR(5) NOT NULL,
mode VARCHAR(10) NOT NULL,	
danceability_	smallINT NOT NULL,
valence_	SMALLINT NOT NULL,
energy_	SMALLINT NOT NULL,
acousticness_	SMALLINT NOT NULL,
instrumentalness_	SMALLINT NOT NULL,
liveness_	SMALLINT NOT NULL,
speechiness_	SMALLINT NOT NULL,
cover_url	TEXT NOT NULL
);						

------------ TASKS --------------------
SELECT * FROM spotify;

------ 1. Display the first 20 records from the dataset. 
SELECT * FROM spotify
ORDER BY track_name asc
limit 20;

----- 2. Count the total number of songs and unique artists.
SELECT
   count(*) as total_songs
   FROM
    spotify;
  SELECT 
   COUNT(DISTINCT(artist_name)) as Total_unique_artist
FROM
    spotify;

------ 3. Find the top 10 most popular songs. 
  SELECT *
FROM
    spotify
ORDER BY streams desc
limit 10;
   
 --- 4. Find the top 5 artists with the highest average popularity.   
SELECT 
   artist_name,
   AVG(streams) AS average_popularity
FROM 
   spotify
GROUP BY artist_name 
ORDER BY average_popularity DESC
LIMIT 5;

--------- 5. List songs with danceability greater than 0.8.
SELECT
     track_name
FROM
     spotify
where "danceability_" > 80;

-- 6. Find songs with high energy (above 0.75) and high popularity (above 75). 
SELECT 
   track_name
   artist_name
FROM 
   spotify
WHERE "energy_" > 75 AND popularity > 75;

-- 7. Convert song duration from milliseconds to minutes and find the average duration. 
     
     
     
----- 8. Find songs longer than 5 minutes. 




--- 9. Group songs by popularity ranges (0–20, 21–40, 41–60, 61–80, 81–100) and count songs in each range.  
  
  
  
----- 10. Identify the artist with the highest number of songs. 
SELECT
  artist_name,
  COUNT(*) AS song_count
FROM 
   spotify
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;