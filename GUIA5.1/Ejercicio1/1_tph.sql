Use MASTER

GO

DROP DATABASE IF EXISTS Guia5_1_EJERCICIO1_JUANFER_DB

GO

CREATE DATABASE Guia5_1_EJERCICIO1_JUANFER_DB

GO

USE Guia5_1_EJERCICIO1_JUANFER_DB

GO

CREATE TABLE Figuras
(
	Id INT IDENTITY,
	Area DECIMAL (18,2) DEFAULT 0,	
	Tipo	INT NOT NULL,
	Ancho DECIMAL (18,2),
	Largo DECIMAL (18,2),
	Radio DECIMAL (18,2),
	CONSTRAINT PK_Figuras PRIMARY KEY (Id)

);

GO

INSERT INTO Figuras (Tipo, Ancho, Largo,Radio)
VALUES
(1,1,1,NULL),
(1,1,2, NULL),
(1,2.2,1,NULL),
(2,NULL,NULL,1),
(2,NULL,NULL,2.1);

SELECT f.Id,
		Tipo=	CASE WHEN f.Tipo=1 THEN 'rectangulo'
				WHEN f.Tipo=2 THEN 'circulo'
				Else 'desconocido'
		end,


		f.Area,
		f.Ancho,
		f.Largo,
		f.Radio
from Figuras f
order by f.Tipo desc 

GO

create procedure sp_Calcular_Area 
(	
	@Id Int
)
as 
begin

--update Figuras set Area=Ancho*Largo
--where Id=@Id and Tipo=1;

--update Figuras set Area=3.1415*Radio*Radio
--where Id=@Id and Tipo=2;
update Figuras SET Area =CASE WHEN Tipo=1 then Ancho*Largo
							  WHEN Tipo=2 THEN 3.1415*Radio*Radio
							  Else 0 END
		WHERE Id=@Id;

end

GO

EXEC sp_Calcular_Area @Id=1
EXEC sp_Calcular_Area @Id=4
SELECT *FROM Figuras

GO

DECLARE Figura_CURSOR CURSOR FOR SELECT f.Id FROM Figuras f;
OPEN Figura_CURSOR;
DECLARE @Id INT;
FETCH NEXT FROM Figura_CURSOR INTO @Id;
WHILE @@FETCH_STATUS=0
BEGIN
	EXEC sp_Calcular_Area @Id=@Id;
	FETCH NEXT FROM Figura_CURSOR INTO @Id;

END
CLOSE Figura_CURSOR;
DEALLOCATE Figura_CURSOR;


GO

SELECT f.Id,
		Tipo=	CASE WHEN f.Tipo=1 THEN 'rectangulo'
				WHEN f.Tipo=2 THEN 'circulo'
				Else 'desconocido'
		end,


		f.Area,
		f.Ancho,
		f.Largo,
		f.Radio
from Figuras f
order by f.Tipo desc 

GO
USE MASTER