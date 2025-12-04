   SELECT 
       COUNT(DISTINCT ar.primary_genre) AS "Unique Genres",
       COUNT(DISTINCT ar.artist_id) AS " Unique Artist Id",
       COUNT(DISTINCT ap.play_id) AS "Total Plays",
       (COUNT(DISTINCT ar.primary_genre) * 100.0 / COUNT(DISTINCT ar.artist_id)) AS "Diversity Score",
       u.user_id AS "User Id",
       u.username AS "Username",
       u.subscription_type
   FROM users u JOIN 
   album_plays ap ON u.user_id = ap.user_id
   JOIN albums al ON ap.album_id = al.album_id
   JOIN artists ar ON al.artist_id = ar.artist_id
   GROUP BY u.user_id, u.username, u.subscription_type
HAVING COUNT(ap.play_id) >= 20

ORDER BY "Diversity Score" DESC
LIMIT 100;