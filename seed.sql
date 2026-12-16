insert into
    playlists (
        nom,
        creator,
        mood,
        is_public,
        created_at
    )
values (
        'TT',
        'Hmaza',
        'party',
        FALSE,
        current_date
    ),
    (
        'rap',
        'X',
        'gym',
        TRUE,
        current_date
    ),
    (
        'hadikat lainab',
        'SARA',
        'chill',
        FALSE,
        current_date
    ),
    (
        'rap',
        'SmallX',
        'gym',
        FALSE,
        current_date
    );

INSERT INTO
    morceaux (
        titre,
        artiste,
        genre,
        duration,
        annee_sortie,
        nmbr_ecoutes,
        date_ajout,
        playlist_id
    )
VALUES (
        'Nuit Sans Fin',
        'Kairo Zen',
        'Rap',
        210,
        '2024-01-15',
        120,
        '2026-01-10',
        1
    ),
    (
        'Coeur de Minuit',
        'Lina Rose',
        'Pop',
        185,
        '2023-05-20',
        85,
        '2026-01-18',
        2
    ),
    (
        'Desert Rouge',
        'Amir Sol',
        'Raï',
        240,
        '2022-08-12',
        200,
        '2026-02-05',
        1
    ),
    (
        'Echo du Sud',
        'Yanis Flow',
        'Gnaoua',
        265,
        '2024-03-10',
        50,
        '2026-02-14',
        3
    ),
    (
        'Neon Dreams',
        'Maya Sky',
        'Électro',
        195,
        '2023-11-25',
        310,
        '2026-02-22',
        2
    );


INSERT INTO morceaux
(titre, artiste, genre, duration, annee_sortie,nmbr_ecoutes, date_ajout, playlist_id)
VALUES ('Pluie Douce', 'Nour Wave', 'Lo-fi', 175, '2025-01-05', 1, '2026-03-03', 1),
('Dernier Message', 'Sami Blue', 'R&B', 225, '2024-06-18', 1, '2026-03-12', 3),
('Layali', 'Amir Sol', 'Chaâbi', 255, '2022-09-30', 90, '2026-03-20', 2),
('Ville Fantome', 'Kairo Zen', 'Rap', 205, '2025-02-14', 10, '2026-04-02', 1),
('Summer Lights', 'Lina Rose', 'Pop', 190, '2024-07-22', 20, '2026-04-11', 2),
('Sahara Love', 'Yanis Flow', 'Raï', 235, '2023-04-16', 9, '2026-04-19', 3),
('Blue Horizon', 'Maya Sky', 'Électro', 220, '2025-03-08', 8, '2026-05-01', 1),
('Quiet Morning', 'Nour Wave', 'Lo-fi', 180, '2024-12-01', 0, '2026-05-09', 2),
('Sans Retour', 'Sami Blue', 'R&B', 215, '2023-10-10', 8, '2026-05-17', 3),
('Rythme Atlas', 'Amir Sol', 'Gnaoua', 270, '2025-04-20', 1, '2026-06-02', 1),
('Minuit à Casa', 'Kairo Zen', 'Rap', 200, '2024-02-11', 2, '2026-06-10', 2),
('Golden Sky', 'Lina Rose', 'Pop', 195, '2025-05-15', 3, '2026-07-04', 3),
('Nostalgia', 'Yanis Flow', 'Chaâbi', 245, '2023-08-19', 3, '2026-07-12', 1),
('Electric Heart', 'Maya Sky', 'Électro', 230, '2024-09-09', 1, '2026-08-01', 2),
('Moon Silence', 'Nour Wave', 'Lo-fi', 165, '2025-06-25', 0, '2026-08-15', 3);