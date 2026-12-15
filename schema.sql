DROP DATABASE IF EXISTS Moodtape ;
CREATE DATABASE Moodtape ;
USE Moodtape ;

CREATE TABLE Playlists (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    Nom VARCHAR(100) NOT NULL,
    Pseudo VARCHAR(50) NOT null,
    Mood VARCHAR(20) NOT NULL CHECK (Mood IN ("study", "gym", "chill", "road_trip", "party")),
    Publique BOOLEAN NOT NULL DEFAULT TRUE ,
    Date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
    
);

CREATE TABLE Morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY ,
    Titre VARCHAR(150) NOT NULL ,
    Artiste VARCHAR(100) NOT NULL,
    Genre VARCHAR(50) NOT NULL ,
    Duree INT NOT NULL CHECK (Duree > 0),
    Annee_sortie INT ,
    Nombre_ecoutes INT NOT NULL DEFAULT 0 CHECK (Nombre_ecoutes >= 0),
    Date_ajout DATE NOT NULL DEFAULT (CURRENT_DATE),
    Playlist_id INT NOT NULL ,
    FOREIGN KEY (playlist_id) REFERENCES Playlists(id) ON DELETE CASCADE
);
