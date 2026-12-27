# Análisis de Ventas, Rentabilidad y Retención en E-Commerce (SQL + Power BI)

## Problema de Negocio
Analizar la actividad de clientes, la rentabilidad por producto y el desempeño regional de una tienda de comercio electrónico utilizando MySQL y Power BI Desktop.

## Esquema de Datos
- `regions`: regiones geográficas de ventas
- `customers`: cuentas de clientes registrados
- `products`: catálogo de productos, precios unitarios y costos
- `sales`: registros de órdenes y descuentos aplicados

## Análisis SQL
Las 7 consultas de negocio están documentadas en [`queries.sql`](queries.sql), cubriendo ingresos netos, ganancia neta por producto, desempeño por región, crecimiento mensual con CTE y `LAG()`, y detección de clientes registrados sin compras (como Elena Vance y Marco Polo).

## Dashboard
<img width="1327" height="741" alt="dashboard" src="https://github.com/user-attachments/assets/36398584-2e78-4c58-bd51-18157a13c9de" />


## Hallazgos Clave
- **Ingresos Netos (Net Revenue):** 52.12K
- **Ganancia Neta (Net Profit):** 26.44K
- **Margen de Ganancia (Profit Margin):** 50.7%
- Las cuentas registradas sin órdenes completadas representan un segmento inmediato de reactivación.

## Recomendaciones
- Contactar a los clientes inactivos (como Elena Vance y Marco Polo) con un incentivo para su primera compra.
- Priorizar el presupuesto comercial en los productos y regiones que mantienen márgenes iguales o superiores al 50.7%.
