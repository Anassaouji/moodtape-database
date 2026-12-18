select morceaux.titre, morceaux.artiste, playlists.nom, playlists.mood
from playlists
    inner join morceaux on playlists.id = morceaux.playlist_id;

SELECT playlists.nom, COALESCE(SUM(morceaux.duration), 0) AS duree_totale
FROM playlists
    LEFT JOIN morceaux ON playlists.id = morceaux.playlist_id
GROUP BY
    playlists.id,
    playlists.nom;


-- 3-----------
-- method 1
select playlists.* from playlists left join morceaux on playlists.id = morceaux.playlist_id where morceaux.id is null;
-- method 2
select playlists.* from playlists left join morceaux on playlists.id = morceaux.playlist_id where morceaux.playlist_id is null;

-- 4------------
select playlists.mood,count(morceaux.id) from playlists left join morceaux on playlists.id = morceaux.playlist_id group by playlists.mood;

-- 5--------
