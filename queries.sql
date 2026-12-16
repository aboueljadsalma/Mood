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