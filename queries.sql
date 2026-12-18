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

-- Calculer
-- Le nombre total de morceaux.

SELECT COUNT(*) AS nb_Morceaux FROM Morceaux ;

-- La durée moyenne, en secondes puis en minutes arrondies.

SELECT AVG(Duree) , AVG(Duree)/60 AS Moyenne_Duree FROM Morceaux ;

-- La durée du morceau le plus long et du plus court.

SELECT MIN(Duree) AS Min_Duree , MAX(Duree) As Max_Duree FROM Morceaux ;

-- La durée totale du catalogue en minutes.

SELECT SUM(Duree) AS Total_Morceaux FROM Morceaux ;

-- Combien de morceaux contient la playlist n°1.

SELECT COUNT(*) AS Morceaux_playlist1 FROM Morceaux 
WHERE Playlist_id = 1 ;

-- Regrouper 
-- Le nombre de morceaux par genre.

SELECT Genre, COUNT(*) AS Nb_Morceaux FROM Morceaux 
GROUP BY Genre ;

-- Les écoutes par artiste, du plus au moins écouté.

SELECT Artiste, SUM(Nombre_ecoutes) AS Nb_Ecoutes
FROM Morceaux 
GROUP BY Artiste 
ORDER BY Nb_Ecoutes DESC;

-- Les genres qui ont au moins 3 morceaux.

SELECT Genre ,COUNT(*) As Total_Genre FROM Morceaux 
GROUP BY Genre 
HAVING  COUNT(*) >= 3 ;

-- Le nombre de morceaux de chaque playlist.

SELECT Playlist_id , COUNT(*) AS Nbr_Morceaux FROM Morceaux
GROUP BY Playlist_id ;

-- Les playlists d'au moins 5 morceaux.

SELECT Playlist_id , COUNT(*) AS Nbr_Morceaux FROM Morceaux
GROUP BY Playlist_id 
HAVING COUNT(*)>=5;

-- Bonus_jointures.sql

-- Les morceaux avec le nom et le mood de leur playlist.

SELECT Nom , Mood FROM Playlists 
JOIN Morceaux
ON Playlists.id = Morceaux.Playlist_id;

-- La durée totale de chaque playlist, avec son nom.

SELECT Nom ,SUM(Morceaux.Duree) AS Total_Duree FROM Playlists 
JOIN Morceaux
ON Playlists.id = Morceaux.Playlist_id
GROUP BY Nom ;

-- Les playlists vides.

SELECT Nom ,COUNT(Morceaux.id) AS total FROM Playlists
LEFT JOIN Morceaux
ON Playlists.id = Morceaux.Playlist_id
GROUP BY Playlists.id , Nom
HAVING COUNT(Morceaux.id) = 0;

-- Le nombre de morceaux par mood.

SELECT Mood , COUNT(Morceaux.Titre) AS Total 
FROM Playlists
INNER JOIN Morceaux 
ON Playlists.id =Morceaux.Playlist_id 
GROUP BY Mood;

