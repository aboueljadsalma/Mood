-- Ajouter des nouveaux lignes 

INSERT INTO Morceaux (Titre, Artiste, Genre, Duree, Annee_sortie,  Nombre_ecoutes , Playlist_id)
VALUES ('Ah W Noss', 'Nancy Ajram', 'Pop', 240, 2004, 150, 1),
('Ya Ghayeb', 'Fadel Chaker', 'Pop', 260, 2003, 200, 1),
('Nassam Alayna El Hawa', 'Fairuz', 'Pop', 220, 1975, 180, 2),
('Kifak Inta', 'Fairuz', 'Pop', 245, 1991, 120, 2),
('Badna Nwalee El Jaw', 'Nancy Ajram', 'Pop', 220, 2018, 90, 3),
('Ma Bada El Kalam', 'Fadel Chaker', 'Pop', 250, 2004, 100, 3),
('River Flows in You', 'Yiruma', 'Lo-fi', 180, 2001, 50, 3),
('Peaceful Guitar', 'Acoustic Guitar', 'Lo-fi', 300, 2024, 30, 3);

-- Modification de Nombre d'ecoutes

UPDATE Morceaux SET  Nombre_ecoutes=25  where id=1;
UPDATE Morceaux SET  Nombre_ecoutes=1140  where id=2;
UPDATE Morceaux SET  Nombre_ecoutes=78540  where id=3;
UPDATE Morceaux SET  Nombre_ecoutes=985  where id=4;
UPDATE Morceaux SET  Nombre_ecoutes=97421  where id=5;
UPDATE Morceaux SET  Nombre_ecoutes=1000054  where id=6;
UPDATE Morceaux SET  Nombre_ecoutes=1954  where id=7;
UPDATE Morceaux SET  Nombre_ecoutes=8954  where id=8;
UPDATE Morceaux SET  Nombre_ecoutes=897454  where id=9;
UPDATE Morceaux SET  Nombre_ecoutes=17454  where id=10;
UPDATE Morceaux SET  Nombre_ecoutes=18781  where id=11;
UPDATE Morceaux SET  Nombre_ecoutes=2411  where id=12;
UPDATE Morceaux SET  Nombre_ecoutes=87961  where id=13;
UPDATE Morceaux SET  Nombre_ecoutes=141  where id=14;
UPDATE Morceaux SET  Nombre_ecoutes=279142  where id=15;
UPDATE Morceaux SET  Nombre_ecoutes=112  where id=16;
UPDATE Morceaux SET  Nombre_ecoutes=99999975  where id=17;

-- Modification de genre 

UPDATE Morceaux SET  Genre='Rap'  where id=2;

-- +1 a tous les nombres d'écoutes 

UPDATE Morceaux SET Nombre_ecoutes= Nombre_ecoutes + 1 ;


-- lire le tableau Morceaux

SELECT * FROM Morceaux;

-- Je retire un morceau de ma playlist 

DELETE FROM Morceaux 
WHERE id = 17 ;
