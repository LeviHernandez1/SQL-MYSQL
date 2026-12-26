-- Inicializacion de la base de datos en terminal
-- sudo mysql -u root -p

USE blogdb;

## Creacion de tabla usuarios
CREATE TABLE `blogdb`. `usuarios` (
`UserID` INT NOT NULL AUTO_INCREMENT,
`Nombre` VARCHAR(45) NULL,
`Email` VARCHAR(45) NULL,
`FechaRegistro` DATE NULL,
PRIMARY KEY (`UserID`));

## Creacion de tabla de publicaciones
CREATE TABLE `blogdb` . `publicaciones` (
`PostID` INT NOT NULL AUTO_INCREMENT,
`Titulo` VARCHAR(45),
`Contenido` VARCHAR(45),
`FechaPublicacion` DATE,
PRIMARY KEY (`PostID`));


-- Clave foranea
-- Aplicando script para agregar las referencias foraneas en tablas.alter
-- para usuario
ALTER TABLE `blogdb`.`Comentarios` 
CHANGE COLUMN `UserID` `UserID` INT NULL DEFAULT NULL ,
ADD INDEX `userid_idx` (`UserID` ASC) VISIBLE;
;
ALTER TABLE `blogdb`.`Comentarios` 
ADD CONSTRAINT `userid`
  FOREIGN KEY (`UserID`)
  REFERENCES `blogdb`.`usuarios` (`UserID`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;
-- Para post
ALTER TABLE `blogdb`.`Comentarios` 
CHANGE COLUMN `PostID` `PostID` INT NULL DEFAULT NULL ,
ADD INDEX `postid_idx` (`PostID` ASC) VISIBLE;
;
ALTER TABLE `blogdb`.`Comentarios` 
ADD CONSTRAINT `postid`
  FOREIGN KEY (`PostID`)
  REFERENCES `blogdb`.`publicaciones` (`PostID`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

-- Terminamos las tablas basicas del blog

SELECT * FROM usuarios;
SHOW tables;

