/* =========================================================
   PARTE 1) DDL: Base de datos y tablas
   ========================================================= */

-- Crea la BD si no existe
IF DB_ID('TALLER4') IS NULL
BEGIN
    CREATE DATABASE TALLER4;
END
GO

USE TALLER4;
GO

/* Limpieza opcional para rehacer todo (descomenta si quieres recrear)
IF OBJECT_ID('dbo.vwCiudades', 'V') IS NOT NULL DROP VIEW dbo.vwCiudades;
IF OBJECT_ID('dbo.tActualizarCapitalPais', 'TR') IS NOT NULL DROP TRIGGER dbo.tActualizarCapitalPais;
IF OBJECT_ID('dbo.tActualizarCapitalRegion', 'TR') IS NOT NULL DROP TRIGGER dbo.tActualizarCapitalRegion;
IF OBJECT_ID('dbo.Ciudad', 'U') IS NOT NULL DROP TABLE dbo.Ciudad;
IF OBJECT_ID('dbo.Region', 'U') IS NOT NULL DROP TABLE dbo.Region;
IF OBJECT_ID('dbo.Pais', 'U') IS NOT NULL DROP TABLE dbo.Pais;
IF OBJECT_ID('dbo.TipoRegion', 'U') IS NOT NULL DROP TABLE dbo.TipoRegion;
IF OBJECT_ID('dbo.Continente', 'U') IS NOT NULL DROP TABLE dbo.Continente;
GO
*/

-----------------------------------------------------------
-- CONTINENTE
-----------------------------------------------------------
IF OBJECT_ID('dbo.Continente', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Continente(
        Id      INT IDENTITY(1,1) NOT NULL CONSTRAINT pkContinente_Id PRIMARY KEY,
        Nombre  NVARCHAR(50) NOT NULL
    );
END
GO

-----------------------------------------------------------
-- TIPO DE REGIÓN
-----------------------------------------------------------
IF OBJECT_ID('dbo.TipoRegion', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.TipoRegion(
        Id         INT IDENTITY(1,1) NOT NULL CONSTRAINT pkTipoRegion_Id PRIMARY KEY,
        TipoRegion NVARCHAR(50) NOT NULL
    );
END
GO

-----------------------------------------------------------
-- PAÍS
-----------------------------------------------------------
IF OBJECT_ID('dbo.Pais', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Pais(
        Id            INT IDENTITY(1,1) NOT NULL CONSTRAINT pkPais_Id PRIMARY KEY,
        Nombre        NVARCHAR(50) NOT NULL,
        IdContinente  INT NOT NULL CONSTRAINT fkPais_IdContinente REFERENCES dbo.Continente(Id),
        IdTipoRegion  INT NOT NULL CONSTRAINT fkPais_IdTipoRegion REFERENCES dbo.TipoRegion(Id),
        Moneda        NVARCHAR(30) NULL
    );
END
GO

-----------------------------------------------------------
-- REGIÓN
-----------------------------------------------------------
IF OBJECT_ID('dbo.Region', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Region(
        Id         INT IDENTITY(1,1) NOT NULL CONSTRAINT pkRegion_Id PRIMARY KEY,
        Nombre     NVARCHAR(50) NOT NULL,
        IdPais     INT NOT NULL CONSTRAINT fkRegion_IdPais REFERENCES dbo.Pais(Id),
        Area       FLOAT NULL,
        Poblacion  INT   NULL
    );
END
GO

-----------------------------------------------------------
-- CIUDAD
-----------------------------------------------------------
IF OBJECT_ID('dbo.Ciudad', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Ciudad(
        Id                INT IDENTITY(1,1) NOT NULL CONSTRAINT pkCiudad_Id PRIMARY KEY,
        Nombre            NVARCHAR(50) NOT NULL,
        IdRegion          INT NOT NULL CONSTRAINT fkCiudad_IdRegion REFERENCES dbo.Region(Id),
        Area              FLOAT NULL,
        Poblacion         INT   NULL,
        CapitalPais       BIT   NOT NULL DEFAULT (0),
        CapitalRegion     BIT   NOT NULL DEFAULT (0),
        AreaMetropolitana BIT   NOT NULL DEFAULT (0)
    );
END
GO