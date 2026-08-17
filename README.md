# Consultas SQL: CRUD y JOIN

**Autor:** Ricardo Ulises Castro Rodríguez

## 📄 Descripción

Este repositorio contiene el desarrollo de una tarea académica enfocada en la práctica de consultas SQL, incluyendo operaciones **CRUD** (Create, Read, Update, Delete) y consultas con **JOIN**, aplicadas sobre una base de datos de tipo hospedaje/reservas (hospitality & booking).

El objetivo del proyecto es demostrar el manejo de consultas para insertar, actualizar, eliminar y combinar datos de múltiples tablas relacionadas, mostrando resultados que reflejan el comportamiento típico de un sistema de gestión de alojamientos y reservaciones.

## 🗂️ Contenido del repositorio

| Archivo | Descripción |
|---|---|
| `consultas_ulises.sql` | Archivo principal con todas las consultas SQL desarrolladas para la tarea (CRUD y JOIN). |
| `consultas_ulises.pdf` | Documento en PDF que detalla el proceso realizado: explicación de cada consulta, capturas de pantalla y resultados obtenidos. |

## 🗄️ Estructura de la base de datos

La base de datos utilizada corresponde a un esquema de hospedaje/reservas, compuesto por las siguientes tablas principales:

- `owners` – Propietarios de los alojamientos
- `accommodations` – Alojamientos disponibles
- `bookings` – Reservaciones realizadas
- `guests` – Huéspedes
- `reviews` – Reseñas de los alojamientos
- `payments` – Pagos asociados a las reservaciones
- Tablas de referencia/catálogo relacionadas

## 🛠️ Tecnologías utilizadas

- **SQL** (PostgreSQL)
- **pgAdmin** como herramienta de administración y ejecución de consultas

## ▶️ Cómo usar este repositorio

1. Clona o descarga este repositorio.
2. Abre pgAdmin y conéctate a tu servidor de PostgreSQL.
3. Crea la base de datos correspondiente (si aún no existe).
4. Ejecuta el archivo `consultas_ulises.sql` para correr las consultas CRUD y JOIN.
5. Consulta el archivo `consultas_ulises.pdf` para ver la explicación detallada del proceso y los resultados esperados.

## 📌 Notas

- Las consultas incluyen operaciones de inserción, actualización, eliminación y combinación de datos entre tablas mediante distintos tipos de `JOIN` (INNER JOIN, LEFT JOIN, etc.).
- El PDF sirve como evidencia del proceso de desarrollo y ejecución de las consultas.

---

**Ricardo Ulises Castro Rodríguez**
