INSERT INTO Playlists ( Nom , Pseudo , Mood , Date_creation)
VALUES ('Summer vibes','Wael','party','2026-12-12'),
('Best of stromae','Stromae','chill','2026-01-01'),
('Gym motivation','The weekend','gym','2024-05-05'),
('Rap Marocain', 'ElGrandeToto', 'gym','2026-02-15'),
('Best of Gims', 'Gims', 'chill','2026-03-10'),
('Morroco vibes' , 'Hamawi', 'party' , '2026-05-03');


INSERT INTO Morceaux (Titre, Artiste, Genre, Duree, Annee_sortie, Playlist_id)
VALUES
('Papa outai', 'Stromae', 'Pop', 232, 2013, 1),
('Ya Rayah', 'Rachid Taha', 'Raï', 470, 1997, 6),
('Lfakhama','Hajib','Chaabi', 970, 2016, 6 ),
('Pablo', 'ElGrandeToto', 'Rap', 290, 2021, 4),
('Sapés comme jamais', 'Gims', 'Rap', 213, 2015, 5),
('Lose Yourself', 'Eminem', 'Rap', 326, 2002, 3),
('Alors on danse', 'Stromae', 'Électro', 506, 2009, 2),
('Despacito', 'Luis Fonsi', 'Pop', 229, 2017, 1),
('Waka Waka', 'Shakira', 'Pop', 202, 2010, 1),
('Papaoutai', 'Stromae', 'Pop', 232, 2013, 2),
('Till I Collapse', 'Eminem', 'Rap', 297, 2002, 3),
('Formidable', 'Stromae', 'Pop', 218, 2013, 2),
('Mghayer', 'ElGrandeToto', 'Rap', 198, 2020, 4),
('J me tire', 'Gims', 'Pop', 720, 2013, 5),
('Stronger', 'Kanye West', 'Rap', 312, 2007, 3),
('Blue Love', 'ElGrandeToto', 'Rap', 605, 2022, 4),
('Lmima', 'Hajib', 'Chaâbi', 860, 2015, 6);

SELECT * FROM Playlists;
SELECT * FROM Morceaux;
