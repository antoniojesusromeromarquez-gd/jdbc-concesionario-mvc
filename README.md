# Sistema de Gestión de Concesionario - Java JDBC

Este proyecto es una aplicación de escritorio desarrollada en **Java** utilizando la API **JDBC** para la persistencia y gestión de datos en un servidor **MySQL**. El diseño del software sigue estrictamente el patrón arquitectónico **MVC (Modelo-Vista-Controlador)** y el patrón **DAO (Data Access Object)** para garantizar un código modular, limpio y escalable.

## 🚀 Características y Requisitos Resueltos

- **Arquitectura desacoplada:** Separación total de responsabilidades en paquetes (`modelo`, `dao`, `controlador`) sin aplicar herencia en los POJOs según los requisitos de diseño.
- **Consultas avanzadas con PreparedStatements:**
  - Filtrado y búsqueda dinámica de empleados por localidad empleando operadores de coincidencia (`LIKE`).
  - Recuperación de modelos de vehículos indexados por su clave primaria (matrícula).
- **Optimización y Requisito Especial (Updatable ResultSet):** - Implementación de una actualización dinámica y concurrente para incrementar de manera masiva un 5% el salario de los empleados directamente a través del cursor de la base de datos utilizando `ResultSet.TYPE_SCROLL_SENSITIVE` y `ResultSet.CONCUR_UPDATABLE`.
- **Seguridad en Persistencia:** Control estricto de claves primarias duplicadas (`Duplicate entry`) integrado en el flujo.

## 🛠️ Tecnologías utilizadas

- **Lenguaje:** Java SE (JDK 17)
- **IDE:** Eclipse IDE
- **Base de Datos:** MySQL (XAMPP) gestionado vía phpMyAdmin
- **Conector:** `mysql-connector-j-8.4.0.jar`

## 📦 Estructura del Proyecto

```text
📁 src
 └── 📁 modelo      # Clases de entidad puras (POJOs: Empleado, Cliente, Coche)
 └── 📁 dao         # Lógica de persistencia y conexión (ConexionBD, DAOs independientes)
 └── 📁 controlador # Punto de entrada de la aplicación (Main.java)
📂 database         # Contiene el script de la base de datos (concesionario.sql)
