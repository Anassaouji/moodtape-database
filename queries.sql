**Niveau 1 — Lire**
select * from playlists;
SELECT titre,artiste from morceaux;
select mood from playlists;
select DISTINCT genre from morceaux;

**Niveau 2 — Filtrer**
select * from morceaux where genre = 'Rap';
select * from morceaux where artiste='Sami Blue';
select * from morceaux where duration > 240;
select * from morceaux where annee_sortie between '2020-01-01' AND '2024-12-31';
select * from morceaux where titre like '%nuit%';
select * from morceaux where genre='rap' or genre='Gnaoua' or genre='Chabi';
select * from playlists where is_public = false and mood='study';
**Niveau 3 — Trier et limiter**

select * from morceaux ORDER BY annee_sortie DESC;
select * from morceaux ORDER BY nmbr_ecoutes desc limit  5;
select * from morceaux order by duration limit 3 ;
select * from morceaux order by genre, titre;
select * from morceaux order by date_ajout desc limit 10;

**Niveau 4 — Calculer**

select count(*) from morceaux;
select avg(duration) FROM morceaux ;
select round(avg(duration) / 60) from morceaux;

-- autre methode
select avg(duration) as moyenne_seconde , round(avg(duration) / 60 ) as moyenne_munit from morceaux ;

select max(duration) as long_duree , min(duration) as court_duree from morceaux;

select sum(nmbr_ecoutes) from morceaux;

select sum(duration)/60 as duree_total_minutes  from morceaux;

select count(*) as nombre_morceaux from morceaux where playlist_id = 1;

**Niveau 5 — Regrouper :**
select genre, count(*) as nombre_par_group from morceaux group by genre;
select artiste,sum(nmbr_ecoutes) as total_ecoutes from morceaux group by artiste order by total_ecoutes ;

select genre,count(*) as nombre_morceaux from morceaux group by genre having nombre_morceaux >=3;

select playlist_id,count(*) from morceaux group by playlist_id;
select playlist_id,count(*) from morceaux group by playlist_id having count(*)>=5;