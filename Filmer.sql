CREATE DATABASE Filmer
GO

USE Filmer
GO

CREATE TABLE Filmer
(	
	Id INT IDENTITY PRIMARY KEY,
	Titel NVARCHAR(100),
	Genre NVARCHAR(50),
	Utgivningsår INT,
	Betyg DECIMAL(3,1)

	CHECK (Betyg >= 0 AND Betyg <= 10)
)

CREATE TABLE Skådespelare
(
	Id INT IDENTITY PRIMARY KEY,
	Förnamn NVARCHAR (50),
	Efternamn NVARCHAR(50),
	Födelseår INT
)

CREATE TABLE Roller
(	
	FilmId INT,
	SkådespelareId INT,
	Rollnamn NVARCHAR(50),

	CONSTRAINT PK_Roller PRIMARY KEY (FilmId, SkådespelareId),
	CONSTRAINT FK_RollerFilmId FOREIGN KEY (FilmId) REFERENCES Filmer (Id),
	CONSTRAINT FK_RollerSkådespelareId FOREIGN KEY (SkådespelareId) REFERENCES Skådespelare (Id)

)
