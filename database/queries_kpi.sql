-- ============================================================================
-- AquaSafe Data Warehouse — Consultas Analíticas KPI (T-SQL / SQL Server)
-- ============================================================================
USE [Aqua_Safe];
GO

-- 1. Ventas totales y unidades vendidas por categoría de producto y año
SELECT
    t.[año] AS Anio,
    p.categoria AS Categoria,
    COUNT(v.id_venta) AS TotalTransacciones,
    SUM(v.cantidad) AS UnidadesVendidas,
    SUM(v.total_venta) AS IngresosTotales
FROM dbo.hechos_ventas AS v
INNER JOIN dbo.dim_producto AS p ON v.id_producto = p.id_producto
INNER JOIN dbo.dim_tiempo AS t ON v.fecha = t.fecha
GROUP BY t.[año], p.categoria
ORDER BY Anio DESC, IngresosTotales DESC;
GO

-- 2. Top 10 clientes por volumen de compra
SELECT TOP 10
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS Cliente,
    COUNT(v.id_venta) AS ComprasRealizadas,
    SUM(v.cantidad) AS UnidadesCompradas,
    SUM(v.total_venta) AS MontoTotal
FROM dbo.hechos_ventas AS v
INNER JOIN dbo.dim_cliente AS c ON v.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY MontoTotal DESC;
GO

-- 3. Producción y costo unitario promedio por tipo de dispositivo y ubicación
SELECT
    d.tipo AS TipoDispositivo,
    d.ubicacion AS Ubicacion,
    SUM(pr.unidades) AS TotalUnidadesProducidas,
    SUM(pr.costo_total) AS CostoTotalProduccion,
    CAST(SUM(pr.costo_total) * 1.0 / NULLIF(SUM(pr.unidades), 0) AS DECIMAL(10, 2)) AS CostoUnitarioPromedio
FROM dbo.hechos_produccion AS pr
INNER JOIN dbo.dim_dispositivo AS d ON pr.id_dispositivo = d.id_dispositivo
GROUP BY d.tipo, d.ubicacion
ORDER BY TotalUnidadesProducidas DESC;
GO

-- 4. Horas trabajadas y costos acumulados por proyecto y estado
SELECT
    py.nombre AS Proyecto,
    py.estado AS Estado,
    r.tipo AS TipoRecurso,
    SUM(hp.horas_trabajo) AS HorasTotales,
    SUM(hp.costo_total) AS CostoAcumulado
FROM dbo.hechos_proyectos AS hp
INNER JOIN dbo.dim_proyecto AS py ON hp.id_proyecto = py.id_proyecto
INNER JOIN dbo.dim_recurso AS r ON hp.id_recurso = r.id_recurso
GROUP BY py.nombre, py.estado, r.tipo
ORDER BY CostoAcumulado DESC;
GO

-- 5. Desempeño de ventas por empleado y departamento
SELECT
    e.id_empleado,
    e.nombre AS Empleado,
    e.cargo AS Cargo,
    e.departamento AS Departamento,
    COUNT(v.id_venta) AS VentasCerradas,
    SUM(v.total_venta) AS MontoVendido
FROM dbo.hechos_ventas AS v
INNER JOIN dbo.dim_empleado AS e ON v.id_empleado = e.id_empleado
GROUP BY e.id_empleado, e.nombre, e.cargo, e.departamento
ORDER BY MontoVendido DESC;
GO
