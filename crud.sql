INSERT INTO morceaux(titre, artiste, genre, duration, annee_sortie,nmbr_ecoutes, date_ajout, playlist_id)
VALUES ('crud Playlist', 'ANASS', 'Dev', 120, '2026-01-05', 4, '2026-03-03', 1);

select * from morceaux where id = 20;
update morceaux set nmbr_ecoutes = nmbr_ecoutes+1 where id = 20;


select * from morceaux where id = 19;
delete from morceaux where id = 19;
