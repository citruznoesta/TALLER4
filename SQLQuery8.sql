-- Ver todo con nombres:
SELECT * FROM dbo.vwCiudades ORDER BY Pais, Region, Ciudad;

-- Ver capitales de país:
SELECT p.Nombre AS Pais, c.Nombre AS CapitalPais
FROM dbo.Ciudad c
JOIN dbo.Region r ON r.Id = c.IdRegion
JOIN dbo.Pais   p ON p.Id = r.IdPais
WHERE c.CapitalPais = 1
ORDER BY p.Nombre;

-- Ver capitales de región:
SELECT p.Nombre AS Pais, r.Nombre AS Region, c.Nombre AS CapitalRegion
FROM dbo.Ciudad c
JOIN dbo.Region r ON r.Id = c.IdRegion
JOIN dbo.Pais   p ON p.Id = r.IdPais
WHERE c.CapitalRegion = 1
ORDER BY p.Nombre, r.Nombre;