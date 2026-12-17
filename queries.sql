--Tout le catalogue.

SELECT * FROM Morceaux ;

--Le titre et l'artiste de chaque morceaux

SELECT Titre , Artiste 
From Morceaux ;

-- Les playlists avec leur mood 

SELECT Nom , Mood 
FROM Playlists ;

-- Les genres sans doublon 

SELECT DISTINCT Genre 
FROM Morceaux ;

-- Filtrage du morceaux de Rap.

SELECT * FROM Morceaux
WHERE Genre = 'Rap';

--Les morceaux d'un artiste précis.

SELECT * FROM Morceaux 
WHERE Artiste = 'Gims';

-- Les morceaux de plus de 4 minutes.

SELECT * FROM Morceaux 
WHERE Duree > 4;

-- Les morceaux sortis entre 2020 et 2024.

SELECT * FROM Morceaux 
WHERE Annee_sortie BETWEEN 2020 AND 2024 ;

-- Les titres qui contiennent « You ».

SELECT * FROM Morceaux 
WHERE Titre LIKE '%You%';

-- Le Raï, le Gnaoua et le Chaâbi en une seule requête.

SELECT * FROM Morceaux
WHERE Genre IN ('Rai','Gnaoua','Chaabi');

-- Les playlists privées au mood study.

SELECT * FROM Playlists
WHERE Publique = 0 
AND Mood ='study';

-- Trier et limiter
-- Les morceaux du plus récent au plus ancien.

SELECT * FROM Morceaux 
ORDER BY Annee_sortie DESC ;

-- Le Top 5 des morceaux les plus écoutés.

SELECT * FROM Morceaux
ORDER BY Nombre_ecoutes DESC LIMIT 5;

-- Les 3 morceaux les plus courts.

SELECT * FROM Morceaux
ORDER BY Duree ASC LIMIT 3 ;

-- Les morceaux triés par genre, puis par titre.

SELECT * FROM Morceaux
ORDER BY Genre , Titre ASC ;

-- Les 10 derniers morceaux ajoutés.

SELECT * FROM Morceaux
ORDER BY Date_ajout DESC LIMIT 10 ;




