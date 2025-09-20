/* =========================================================
   PARTE 3) Índices + Vista + Triggers
   ========================================================= */
USE TALLER4;
GO

--------------------------
-- ÍNDICES (evitan duplicados lógicos y aceleran consultas)
--------------------------
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='ixContinente_Nombre' AND object_id=OBJECT_ID('dbo.Continente'))
    CREATE UNIQUE INDEX ixContinente_Nombre      ON dbo.Continente(Nombre);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='ixTipoRegion_TipoRegion' AND object_id=OBJECT_ID('dbo.TipoRegion'))
    CREATE UNIQUE INDEX ixTipoRegion_TipoRegion  ON dbo.TipoRegion(TipoRegion);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='ixPais_Nombre' AND object_id=OBJECT_ID('dbo.Pais'))
    CREATE UNIQUE INDEX ixPais_Nombre            ON dbo.Pais(Nombre);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='ixRegion_IdPais_Nombre' AND object_id=OBJECT_ID('dbo.Region'))
    CREATE UNIQUE INDEX ixRegion_IdPais_Nombre   ON dbo.Region(IdPais, Nombre);

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name='ixCiudad_IdRegion_Nombre' AND object_id=OBJECT_ID('dbo.Ciudad'))
    CREATE UNIQUE INDEX ixCiudad_IdRegion_Nombre ON dbo.Ciudad(IdRegion, Nombre);
GO

--------------------------
-- VISTA País–Región–Ciudad (con flags de capital)
--------------------------
IF OBJECT_ID('dbo.vwCiudades', 'V') IS NOT NULL
    DROP VIEW dbo.vwCiudades;
GO
CREATE VIEW dbo.vwCiudades AS
SELECT 
    C.Id      AS IdCiudad,
    C.Nombre  AS Ciudad,
    R.Id      AS IdRegion,
    R.Nombre  AS Region,
    P.Id      AS IdPais,
    P.Nombre  AS Pais,
    C.CapitalPais,
    C.CapitalRegion
FROM dbo.Pais   AS P
LEFT JOIN dbo.Region AS R ON R.IdPais   = P.Id
LEFT JOIN dbo.Ciudad AS C ON C.IdRegion = R.Id;
GO

--------------------------
-- TRIGGERS: Garantizan ÚNICA capital por Región y por País
--------------------------

-- (Recrear por si existían)
IF OBJECT_ID('dbo.tActualizarCapitalRegion', 'TR') IS NOT NULL
    DROP TRIGGER dbo.tActualizarCapitalRegion;
GO
CREATE TRIGGER dbo.tActualizarCapitalRegion
ON dbo.Ciudad
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Si alguna fila entra/queda con CapitalRegion=1,
    -- apaga CapitalRegion en el resto de ciudades de la misma región
    UPDATE c
    SET c.CapitalRegion = 0
    FROM dbo.Ciudad c
    INNER JOIN inserted i
        ON c.IdRegion = i.IdRegion
    WHERE i.CapitalRegion = 1
      AND c.Id <> i.Id
      AND c.CapitalRegion = 1;
END
GO

IF OBJECT_ID('dbo.tActualizarCapitalPais', 'TR') IS NOT NULL
    DROP TRIGGER dbo.tActualizarCapitalPais;
GO
CREATE TRIGGER dbo.tActualizarCapitalPais
ON dbo.Ciudad
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Si alguna fila entra/queda con CapitalPais=1,
    -- apaga CapitalPais en TODAS las ciudades de TODAS las regiones del mismo país.
    UPDATE c
    SET c.CapitalPais = 0
    FROM dbo.Ciudad c
    INNER JOIN dbo.Region rC ON rC.Id = c.IdRegion
    INNER JOIN inserted   i  ON 1 = 1
    INNER JOIN dbo.Region rI ON rI.Id = i.IdRegion
    WHERE i.CapitalPais = 1
      AND rC.IdPais = rI.IdPais
      AND c.Id <> i.Id
      AND c.CapitalPais = 1;
END
GO