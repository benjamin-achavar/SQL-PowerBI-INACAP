# 📊 Mini Data Warehouse AquaSafe — SQL Server + Power BI

[![SQL Server](https://img.shields.io/badge/SQL%20Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/sql-server)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![Power Query](https://img.shields.io/badge/ETL-Power%20Query-217346?style=for-the-badge)](#arquitectura-del-proyecto)
[![Star Schema](https://img.shields.io/badge/Modelo-Esquema%20Estrella-4B8BBE?style=for-the-badge)](#modelo-dimensional-esquema-estrella)
[![Release v1.0.0](https://img.shields.io/badge/Informe%20PDF-Release%20v1.0.0-success?style=for-the-badge&logo=github)](https://github.com/benjamin-achavar/SQL-PowerBI-INACAP/releases/tag/v1.0.0)
[![License: MIT](https://img.shields.io/badge/Licencia-MIT-yellow.svg?style=for-the-badge)](./LICENSE)

**Proyecto Académico INACAP — Arquitectura y Almacenamiento de Datos**  
Diseño, implementación, proceso ETL y visualización ejecutiva de un **Mini Data Warehouse (`Aqua_Safe`)** construido en **SQL Server (T-SQL)** y conectado a **Power BI** mediante **Power Query**.

---

## 📁 Estructura del Repositorio

```text
SQL-PowerBI-INACAP/
├── database/
│   ├── DB_Scripts.sql      # Script DDL/DML completo (creación de BD, tablas, relaciones y carga de datos)
│   └── queries_kpi.sql     # Consultas analíticas T-SQL de KPIs (ventas, producción y proyectos)
├── powerbi/
│   └── AquaSafe.pbix       # Informe interactivo de Power BI conectado a SQL Server
├── docs/
│   └── AquaSafe.pdf        # Versión exportada en PDF del dashboard para consulta sin Power BI Desktop
├── .gitattributes          # Configuración de detección T-SQL y archivos binarios
├── LICENSE
└── README.md
```

---

## ⭐ Modelo Dimensional (Esquema Estrella)

La base de datos `Aqua_Safe` implementa un modelo multidimensional compuesto por **3 tablas de hechos** y **7 dimensiones** para analizar ventas, producción de dispositivos IoT y costos de proyectos:

```mermaid
erDiagram
    dim_cliente ||--o{ hechos_ventas : "id_cliente"
    dim_empleado ||--o{ hechos_ventas : "id_empleado"
    dim_producto ||--o{ hechos_ventas : "id_producto"
    dim_tiempo ||--o{ hechos_ventas : "fecha"

    dim_dispositivo ||--o{ hechos_produccion : "id_dispositivo"
    dim_empleado ||--o{ hechos_produccion : "id_empleado"
    dim_tiempo ||--o{ hechos_produccion : "fecha"

    dim_proyecto ||--o{ hechos_proyectos : "id_proyecto"
    dim_recurso ||--o{ hechos_proyectos : "id_recurso"
    dim_empleado ||--o{ hechos_proyectos : "id_empleado"
    dim_tiempo ||--o{ hechos_proyectos : "fecha"

    hechos_ventas {
        bigint id_venta PK
        varchar id_cliente FK
        varchar id_empleado FK
        bigint id_producto FK
        date fecha FK
        int cantidad
        decimal total_venta
    }
    hechos_produccion {
        bigint id_produccion PK
        bigint id_dispositivo FK
        varchar id_empleado FK
        bigint id_fabrica
        date fecha FK
        int unidades
        decimal costo_total
    }
    hechos_proyectos {
        bigint id_proyecto PK
        bigint id_recurso PK
        varchar id_empleado PK
        date fecha PK
        bigint horas_trabajo
        decimal costo_total
    }
```

| Tipo | Tabla | Descripción |
| :--- | :--- | :--- |
| **Hechos** | `hechos_ventas` | Transacciones de venta, cantidad y monto total. |
| **Hechos** | `hechos_produccion` | Unidades producidas por dispositivo, fábrica y costo total. |
| **Hechos** | `hechos_proyectos` | Horas trabajadas y costos asociados por proyecto, recurso y empleado. |
| **Dimensión** | `dim_cliente` | Catálogo de clientes y datos de contacto. |
| **Dimensión** | `dim_dispositivo` | Sensores/dispositivos IoT por tipo y ubicación. |
| **Dimensión** | `dim_empleado` | Personal por cargo, departamento, tipo de contrato e ingreso. |
| **Dimensión** | `dim_producto` | Productos, categorías, tipo de sensor y precio unitario. |
| **Dimensión** | `dim_proyecto` | Proyectos registrados, estado y fecha de inicio. |
| **Dimensión** | `dim_recurso` | Recursos asignados a proyectos y su costo unitario. |
| **Dimensión** | `dim_tiempo` | Calendario analítico (año, mes, día, nombre de mes y día de semana). |

---

## 🏗️ Arquitectura del Proyecto

<img width="920" height="681" alt="Arquitectura AquaSafe Data Warehouse" src="https://github.com/user-attachments/assets/78e75ae6-6b91-449e-866b-3f69380a46f2" />

### 1. Base de Datos en SQL Server
- Creación de 10 tablas (7 dimensiones + 3 hechos) con claves primarias, claves foráneas e integridad referencial.
- Carga de datos mediante el script [`database/DB_Scripts.sql`](./database/DB_Scripts.sql).
- Consultas analíticas listas para validar KPIs en [`database/queries_kpi.sql`](./database/queries_kpi.sql).

### 2. ETL con Power Query (Power BI)
- Conexión directa desde Power BI Desktop hacia la instancia local de SQL Server.
- Limpieza y estandarización de datos: tipificación de columnas, eliminación de duplicados y normalización de valores.
- Configuración del modelo relacional en estrella para habilitar segmentadores cruzados.

### 3. Informe Ejecutivo en Power BI
- Dashboard principal con KPIs de ventas, producción y costos de proyectos.
- Tablas dinámicas, gráficos comparativos y segmentadores temporales/por categoría.
- Disponible en formato editable ([`powerbi/AquaSafe.pbix`](./powerbi/AquaSafe.pbix)) y exportado en PDF ([`docs/AquaSafe.pdf`](./docs/AquaSafe.pdf)).

![Dashboard AquaSafe Power BI](https://github.com/user-attachments/assets/a12fdf10-82f1-4cdd-9285-2d29f6d53432)

---

## 🚀 Cómo Ejecutar este Proyecto

### 1) Crear y Poblar la Base de Datos
1. Abrir **SQL Server Management Studio (SSMS)**.
2. Abrir [`database/DB_Scripts.sql`](./database/DB_Scripts.sql).
   > 💡 *Nota:* El bloque `CREATE DATABASE` apunta por defecto a la ruta de archivos de `MSSQL16.SQLEXPRESS`. Si usas otra instancia o versión de SQL Server, ajusta las rutas `FILENAME` del `.mdf` y `.ldf` antes de ejecutar.
3. Ejecutar el script completo para generar las 10 tablas y cargar los registros.
4. *(Opcional)* Ejecutar [`database/queries_kpi.sql`](./database/queries_kpi.sql) para inspeccionar los KPIs agregados directamente desde T-SQL.

### 2) Abrir el Informe en Power BI
1. Abrir [`powerbi/AquaSafe.pbix`](./powerbi/AquaSafe.pbix) en **Power BI Desktop** (o revisar [`docs/AquaSafe.pdf`](./docs/AquaSafe.pdf) si no tienes Power BI instalado).
2. En *Transformar datos → Configuración de origen de datos*, apuntar al nombre de tu servidor SQL Server local.
3. Presionar **Actualizar (Refresh)** para cargar las métricas desde tu base de datos.

---

## 🛠️ Tecnologías Utilizadas

- **SQL Server & T-SQL** (modelado dimensional, DDL/DML y consultas analíticas)
- **Power Query** (extracción, transformación y carga ETL)
- **Power BI Desktop** (modelado estrella y visualización de datos)

---

## 👤 Autor y Licencia

**Benjamín Arriagada Achavar** — [@benjamin-achavar](https://github.com/benjamin-achavar)  
INACAP — 2025 · Contacto: [benja105.achavar@gmail.com](mailto:benja105.achavar@gmail.com)  
Distribuido bajo licencia **MIT** ([LICENSE](./LICENSE)).
