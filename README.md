# Wholesale Channel Insights

Análisis de oportunidades comerciales para un distribuidor mayorista, con enfoque en segmentación de clientes y mezcla de portafolio por canal de venta (Horeca vs. Retail).

## Problema de negocio

¿Qué nos dicen los datos de compra de los clientes sobre dónde están las oportunidades de crecimiento, y cómo debería un distribuidor gestionar diferenciadamente cada canal y cada cuenta?

## Fuente de datos

[Wholesale Customers Dataset](https://archive.ics.uci.edu/dataset/292/wholesale+customers) — UCI Machine Learning Repository. 440 registros de clientes de un distribuidor mayorista, con gasto anual en 6 categorías de producto, canal de venta (Horeca/Retail) y región.

## Arquitectura del proyecto
CSV (UCI) → PostgreSQL (datos crudos) → Python/pandas (transformación) → SQL Server (capa analítica) → Visualización (matplotlib)

- **PostgreSQL**: almacena los datos crudos tal como llegan de la fuente, simulando una capa operativa.
- **Python (pandas/numpy)**: limpieza, cálculo de métricas derivadas (gasto total, % por categoría, etiquetas legibles de canal/región).
- **SQL Server**: almacena los datos ya transformados, simulando una capa analítica/reporting.
- **matplotlib**: visualizaciones de soporte para los insights.

## Estructura del repositorio
├── data_raw/          # Dataset original descargado de UCI
├── notebooks/         # Notebooks de exploración y transformación
├── sql/                # Scripts de creación de tablas (PostgreSQL y SQL Server)
├── outputs/            # Gráficas generadas
└── README.md

## Cómo correrlo

1. Clonar el repositorio.
2. Crear un entorno con las dependencias: `pandas`, `numpy`, `matplotlib`, `sqlalchemy`, `psycopg2-binary`, `pyodbc`.
3. Tener PostgreSQL y SQL Server corriendo localmente.
4. Ejecutar `sql/01_create_table_postgres.sql` en PostgreSQL.
5. Ejecutar `sql/02_create_table_sqlserver.sql` en SQL Server.
6. Correr los notebooks en orden: `01_exploracion.ipynb` → `02_transformacion.ipynb`.

## Insights principales

1. **Distribución de cartera**: 68% de los clientes pertenece al canal Horeca (hoteles/restaurantes/cafés), 32% a Retail.
2. **Concentración de gasto**: se necesita el 57% de los clientes para alcanzar el 80% del gasto total — una cartera diversificada, con bajo riesgo de dependencia de pocas cuentas.
3. **Mezcla de portafolio por canal**: Horeca concentra su gasto en Frescos y Congelados; Retail concentra su gasto en Grocery, Lácteos y Detergentes/Papel — comportamientos de compra estructuralmente distintos.

## Recomendación accionable

Diseñar catálogos y estrategias comerciales diferenciadas por canal, alineadas al comportamiento de compra real de cada segmento, en lugar de una propuesta comercial uniforme.

## Autor

Jason Daniel Martínez — [LinkedIn](http://www.linkedin.com/in/jasondanielmartinezcastro)