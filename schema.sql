


-- lance le conteneur moodtape-db;
-- docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -d mysql:8.0

-- connecte à MySQL :
-- docker exec -it moodtape-db mysql -u root -p;

create table playlists (
    id int auto_increment primary key,
    nom varchar(50) not null,
    creator varchar(50) not null,
    mood ENUM(
        'study',
        'gym',
        'chill',
        'road_trip',
        'party'
    ),
    is_public boolean default true,
    created_at date default(current_date)
);

create table morceaux (
    id int auto_increment primary key,
    titre varchar(200) not null,
    artiste varchar(150) not null,
    genre varchar(60) not null,
    duration int not null check (duration > 0),
    annee_sortie DATE,
    nmbr_ecoutes int default 0 check (nmbr_ecoutes >= 0),
    date_ajout DATE default(current_date),
    playlist_id int not null,
    FOREIGN KEY (playlist_id) REFERENCES playlists (id) on delete CASCADE
);

