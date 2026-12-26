INSERT INTO desarrolladores (Nombre, Pais) VALUE
('Naughty dog' , 'Estados Unidos'),
('Nintendo', 'Japon'),
('CD Projekt Red', 'Polonia');

## Insertando datos en tabla de plataformas
INSERT INTO Plataformas (Nombre, Tipo) VALUES
('Playstation 4', 'Consola'),
('Nintendo Switch', 'Consola'),
('PC' , 'Computadora');

## Insertando datos en la tabla juegos
INSERT INTO juegos (Titulo, AnoLanzamiento, DesarrolladorID, PlataformaID) VALUES
('The Last of Us Part II', 2020, 1, 1),
('The Legen of Zelda', '2017', 2, 2),
('Cyberpunk 2077',2020, 3, 3);

SELECT * FROM Plataformas;