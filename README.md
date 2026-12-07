# Desafío 3 - Consultas en Múltiples Tablas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-003B57?style=for-the-badge&logo=databricks&logoColor=white)
![Desafío Latam](https://img.shields.io/badge/Desaf%C3%ADo%20Latam-73A942?style=for-the-badge)
![Estado](https://img.shields.io/badge/Estado-Completado-brightgreen?style=for-the-badge)

Solución del **Desafío 3: Consultas en Múltiples Tablas** de la Academia **Desafío Latam**.  
El proyecto implementa en **PostgreSQL** el esquema relacional de un blog (`usuarios`, `posts` y `comentarios`) y resuelve 10 requerimientos prácticos combinando cruces de tablas (`INNER JOIN`, `LEFT JOIN`), funciones de agregado (`COUNT`, `MAX`), agrupación (`GROUP BY`), filtrado de grupos (`HAVING`), ordenamiento (`ORDER BY`, `LIMIT`) y subconsultas.

---

## Tabla de Contenidos

- [Modelo de Datos](#modelo-de-datos)
- [Estructura del Repositorio](#estructura-del-repositorio)
- [Requisitos Previos](#requisitos-previos)
- [Cómo Ejecutar el Script](#cómo-ejecutar-el-script)
- [Requerimientos Resueltos](#requerimientos-resueltos)
- [Consideraciones Técnicas](#consideraciones-técnicas)
- [Autor](#autor)

---

## Modelo de Datos

La base de datos `desafio3_jorge_leiva_111` se compone de tres tablas relacionadas entre sí:

```mermaid
erDiagram
    USUARIOS ||--o{ POSTS : escribe
    USUARIOS ||--o{ COMENTARIOS : redacta
    POSTS ||--o{ COMENTARIOS : contiene

    USUARIOS {
        serial id
        varchar email
        varchar nombre
        varchar apellido
        varchar rol
    }

    POSTS {
        serial id
        varchar titulo
        text contenido
        timestamp fecha_creacion
        timestamp fecha_actualizacion
        boolean destacado
        bigint usuario_id
    }

    COMENTARIOS {
        serial id
        text contenido
        timestamp fecha_creacion
        bigint usuario_id
        bigint post_id
    }
```

### Detalle del Setup de Datos

| Tabla | Registros | Reglas del Desafío Cumplidas |
| :--- | :---: | :--- |
| **`usuarios`** | 5 | `id` autoincremental (`SERIAL`), al menos un usuario con rol `'administrador'` (`id = 1`) y el resto `'usuario'` (`id = 2..5`). |
| **`posts`** | 5 | Posts `1` y `2` asignados al administrador (`usuario_id = 1`), posts `3` y `4` a usuarios no administradores (`usuario_id = 2` y `3`), y post `5` sin autor (`usuario_id = NULL`). |
| **`comentarios`** | 5 | Comentarios `1`, `2` y `3` asociados al post `1` (usuarios `1`, `2` y `3` respectivamente); comentarios `4` y `5` asociados al post `2` (usuarios `1` y `2` respectivamente). |

---

## Estructura del Repositorio

```text
desafio-3-consultas-en-multiples-tablas/
├── desafio3_jorge_leiva_111.sql   # Script completo con setup y los 10 requerimientos
└── README.md                      # Documentación del proyecto
```

---

## Requisitos Previos

- **PostgreSQL** (v12 o superior)
- Cliente SQL de preferencia: **pgAdmin 4**, **DBeaver** o terminal **`psql`**

---

## Cómo Ejecutar el Script

### Opción 1: Usando pgAdmin 4

1. Abre una ventana de **Query Tool** y ejecuta únicamente la creación de la base de datos:
   ```sql
   CREATE DATABASE desafio3_jorge_leiva_111;
   ```
2. En el panel izquierdo (**Object Explorer**), haz clic derecho sobre **Databases** → **Refresh**.
3. Haz clic derecho sobre **`desafio3_jorge_leiva_111`** → **Query Tool**.
4. Abre el archivo `desafio3_jorge_leiva_111.sql` en esa pestaña y ejecuta el script desde `CREATE TABLE usuarios` hacia abajo *(la línea `-- \c desafio3_jorge_leiva_111;` viene comentada justamente para facilitar su ejecución en pgAdmin 4)*.

### Opción 2: Usando la terminal (`psql`)

1. Clona este repositorio:
   ```bash
   git clone https://github.com/jleival/desafio-3-consultas-en-multiples-tablas.git
   cd desafio-3-consultas-en-multiples-tablas
   ```
2. Descomenta la línea `\c desafio3_jorge_leiva_111;` en `desafio3_jorge_leiva_111.sql` y ejecuta:
   ```bash
   psql -U postgres -f desafio3_jorge_leiva_111.sql
   ```
   *(Reemplaza `postgres` por tu usuario de PostgreSQL si utilizas otro).*

---

## Requerimientos Resueltos

Todas las consultas están diseñadas para funcionar de manera dinámica con cualquier conjunto de datos (sin IDs ni fechas fijas).

| # | Requerimiento | Conceptos SQL Aplicados | Resultado con el Setup |
| :-: | :--- | :--- | :--- |
| **1** | Crear la base de datos `desafio3_jorge_leiva_111`, las tablas `usuarios`, `posts` y `comentarios` e insertar 5 registros en cada una. | `CREATE DATABASE`, `CREATE TABLE`, `INSERT INTO` | 3 tablas creadas con 5 registros cada una. |
| **2** | Cruzar `usuarios` y `posts` mostrando `nombre`, `email`, `titulo` y `contenido`. | `INNER JOIN`, `tabla.columna` | 4 filas correspondientes a los posts `1` al `4` con su autor. |
| **3** | Mostrar `id`, `titulo` y `contenido` de los posts de los administradores (cualquier `id`). | `INNER JOIN`, `WHERE usuarios.rol = 'administrador'` | 2 filas: posts `1` y `2`. |
| **4** | Contar la cantidad de posts de cada usuario mostrando `id`, `email` y cantidad. | `LEFT JOIN` (desde `usuarios`), `COUNT(posts.id)`, `GROUP BY` | 5 filas: usuario `1` (`2`), usuarios `2` y `3` (`1`), usuarios `4` y `5` (`0`). |
| **5** | Mostrar el `email` del usuario que ha creado más posts (único registro y sola columna). | `INNER JOIN`, `GROUP BY`, `ORDER BY COUNT(...) DESC`, `LIMIT 1` | `jorge.leiva@email.com` |
| **6** | Mostrar la fecha del último post de cada usuario usando `MAX`. | `INNER JOIN`, `MAX(posts.fecha_creacion)`, `GROUP BY` | 3 filas con la fecha más reciente de los usuarios `1`, `2` y `3`. |
| **7** | Mostrar `titulo` y `contenido` del post con más comentarios. | `INNER JOIN`, `GROUP BY`, `ORDER BY COUNT(...) DESC`, `LIMIT 1` | `Introducción a SQL` (3 comentarios). |
| **8** | Mostrar título y contenido de cada post, contenido de cada comentario asociado y el email de quien lo escribió. | Doble `INNER JOIN` (`posts` → `comentarios` → `usuarios`) | 5 filas (todos los comentarios de los posts `1` y `2` con su autor). |
| **9** | Mostrar el contenido del último comentario de cada usuario. | `INNER JOIN`, subconsulta correlacionada en `WHERE` con `MAX(fecha_creacion)` | 3 filas con el comentario más reciente de los usuarios `1`, `2` y `3`. |
| **10** | Mostrar los emails de los usuarios que no han escrito ningún comentario usando `HAVING`. | `LEFT JOIN`, `GROUP BY`, `HAVING COUNT(comentarios.id) = 0` | `ana.torres@email.com` y `pedro.rojas@email.com`. |

---

## Consideraciones Técnicas

- **Elección correcta del `JOIN` y conteo de `NULL`:** En los requerimientos 4 y 10 se utiliza `LEFT JOIN` partiendo desde `usuarios` junto con `COUNT(columna)` (en lugar de `COUNT(*)`), evitando contar filas nulas como `1` y descartando posts huérfanos (`usuario_id IS NULL`).
- **Independencia de datos:** Ninguna consulta depende de un `id` específico de administrador ni de fechas escritas a mano; el filtro de administradores se resuelve mediante `usuarios.rol = 'administrador'`.
- **Diferenciación entre `WHERE` y `HAVING`:** `WHERE` se emplea para filtrar registros individuales antes de agrupar (requerimientos 3 y 9), mientras que `HAVING` filtra grupos ya agregados tras `GROUP BY` (requerimiento 10).
- **Nombres de columnas limpios:** Se omiten tildes y caracteres especiales en identificadores SQL (`titulo`, `fecha_creacion`, `fecha_actualizacion`) para garantizar portabilidad sin comillas dobles.

---

## Autor

**Jorge Leiva**  
GitHub: [@jleival](https://github.com/jleival)
