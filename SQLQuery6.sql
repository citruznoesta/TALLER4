/* =========================================================
   PARTE 2) DML: Inserción de datos
   ========================================================= */
USE TALLER4;
GO

--------------------------
-- CONTINENTE
--------------------------
SET IDENTITY_INSERT dbo.Continente ON;
INSERT INTO dbo.Continente (Id, Nombre) VALUES
 (1, N'AMERICA'),
 (2, N'EUROPA'),
 (3, N'AFRICA'),
 (4, N'ASIA'),
 (5, N'OCEANIA');
SET IDENTITY_INSERT dbo.Continente OFF;
GO

--------------------------
-- TIPO DE REGIÓN
--------------------------
SET IDENTITY_INSERT dbo.TipoRegion ON;
INSERT INTO dbo.TipoRegion (Id, TipoRegion) VALUES
 (1, N'ESTADO'),
 (2, N'PROVINCIA'),
 (3, N'DEPARTAMENTO');
SET IDENTITY_INSERT dbo.TipoRegion OFF;
GO

--------------------------
-- PAÍS
--------------------------
SET IDENTITY_INSERT dbo.Pais ON;
INSERT INTO dbo.Pais (Id, Nombre, IdContinente, IdTipoRegion, Moneda) VALUES
 ( 1, N'COLOMBIA', 1, 3, N'PESO COLOMBIANO'),
 ( 2, N'ARGENTINA', 1, 1, N'PESO ARGENTINO'),
 ( 3, N'MÉXICO', 1, 1, N'PESO MEXICANO'),
 ( 4, N'VENEZUELA', 1, 1, N'BOLÍVAR'),
 ( 5, N'CANADÁ', 1, 1, N'DÓLAR CANADIENSE'),
 (21, N'REINO UNIDO', 2, 1, N'LIBRA'),
 (22, N'ESPAÑA', 2, 1, N'EURO'),
 (23, N'ITALIA', 2, 1, N'EURO'),    -- Europa (CORRECTO)
 (24, N'FRANCIA', 2, 1, N'EURO'),   -- Europa (CORRECTO)
 (25, N'AUSTRALIA', 5, 1, N'DÓLAR AUSTRALIANO');
SET IDENTITY_INSERT dbo.Pais OFF;
GO

--------------------------
-- REGIÓN
-- (IDs fijos para FK de Ciudad)
--------------------------
SET IDENTITY_INSERT dbo.Region ON;
-- COLOMBIA (IdPais=1)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 ( 1, N'Antioquia',        1, NULL, NULL),
 ( 2, N'Cundinamarca',     1, NULL, NULL),
 ( 3, N'Valle del Cauca',  1, NULL, NULL);

-- ARGENTINA (IdPais=2)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 ( 4, N'Ciudad Autónoma de Buenos Aires', 2, NULL, NULL),
 ( 5, N'Buenos Aires (Provincia)',        2, NULL, NULL);

-- MÉXICO (IdPais=3)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 ( 6, N'Ciudad de México', 3, NULL, NULL),
 ( 7, N'Jalisco',          3, NULL, NULL),
 ( 8, N'Estado de México', 3, NULL, NULL);

-- VENEZUELA (IdPais=4)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 ( 9, N'Distrito Capital', 4, NULL, NULL);

-- CANADÁ (IdPais=5)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 (10, N'Ontario', 5, NULL, NULL),
 (11, N'Quebec',  5, NULL, NULL);

-- ESPAÑA (IdPais=22)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 (12, N'Comunidad de Madrid', 22, NULL, NULL),
 (13, N'Cataluña',            22, NULL, NULL);

-- ITALIA (IdPais=23)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 (14, N'Lazio', 23, NULL, NULL);

-- FRANCIA (IdPais=24)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 (15, N'Île-de-France', 24, NULL, NULL);

-- AUSTRALIA (IdPais=25)
INSERT INTO dbo.Region (Id, Nombre, IdPais, Area, Poblacion) VALUES
 (16, N'New South Wales', 25, NULL, NULL);
SET IDENTITY_INSERT dbo.Region OFF;
GO

--------------------------
-- CIUDAD
-- CapitalRegion = 1 → única por región
-- CapitalPais   = 1 → única por país
--------------------------
SET IDENTITY_INSERT dbo.Ciudad ON;
-- COLOMBIA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 ( 1, N'Medellín',  1, NULL, NULL, 0, 1, 1), -- capital de Antioquia
 ( 2, N'Envigado',  1, NULL, NULL, 0, 0, 1),
 ( 3, N'Bogotá',    2, NULL, NULL, 1, 1, 1), -- capital de Colombia y de Cundinamarca
 ( 4, N'Soacha',    2, NULL, NULL, 0, 0, 1),
 ( 5, N'Cali',      3, NULL, NULL, 0, 1, 1), -- capital del Valle
 ( 6, N'Palmira',   3, NULL, NULL, 0, 0, 1);

-- ARGENTINA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 ( 7, N'Buenos Aires', 4, NULL, NULL, 1, 1, 1), -- capital de Argentina (CABA)
 ( 8, N'La Plata',     5, NULL, NULL, 0, 1, 1); -- capital de la prov. Buenos Aires

-- MÉXICO
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 ( 9,  N'Ciudad de México', 6, NULL, NULL, 1, 1, 1), -- capital de México
 (10, N'Guadalajara',       7, NULL, NULL, 0, 1, 1), -- capital de Jalisco
 (11, N'Tlaquepaque',       7, NULL, NULL, 0, 0, 1),
 (12, N'Toluca',            8, NULL, NULL, 0, 1, 1); -- capital del Edo. de México

-- VENEZUELA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 (13, N'Caracas', 9, NULL, NULL, 1, 1, 1);

-- CANADÁ
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 (14, N'Toronto', 10, NULL, NULL, 0, 1, 1),
 (15, N'Ottawa',  10, NULL, NULL, 1, 0, 1), -- capital de Canadá (en Ontario)
 (16, N'Montreal',11, NULL, NULL, 0, 1, 1);

-- ESPAÑA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 (17, N'Madrid',     12, NULL, NULL, 1, 1, 1), -- capital de España
 (18, N'Barcelona',  13, NULL, NULL, 0, 1, 1);

-- ITALIA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 (19, N'Roma', 14, NULL, NULL, 1, 1, 1); -- capital de Italia

-- FRANCIA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 (20, N'París', 15, NULL, NULL, 1, 1, 1); -- capital de Francia

-- AUSTRALIA
INSERT INTO dbo.Ciudad (Id, Nombre, IdRegion, Area, Poblacion, CapitalPais, CapitalRegion, AreaMetropolitana) VALUES
 (21, N'Sydney', 16, NULL, NULL, 0, 1, 1);
SET IDENTITY_INSERT dbo.Ciudad OFF;
GO