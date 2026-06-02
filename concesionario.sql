-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307:3307
-- Tiempo de generación: 31-05-2026 a las 12:32:07
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `concesionario`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `nif` varchar(9) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido1` varchar(50) NOT NULL,
  `apellido2` varchar(50) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`nif`, `nombre`, `apellido1`, `apellido2`, `direccion`, `telefono`, `email`) VALUES
('44444444D', 'Pedro', 'Gómez', 'Torres', 'Calle Mayor 3, Madrid', '611222333', 'pedro.gomez@email.com'),
('55555555E', 'María', 'Rodríguez', 'Fernández', 'Calle Real 8, Almería', '622333444', 'maria.rod@email.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `coches`
--

CREATE TABLE `coches` (
  `matricula` varchar(10) NOT NULL,
  `modelo` varchar(50) NOT NULL,
  `tipo_vehiculo` enum('km0','segunda_mano','nuevo') NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `color` varchar(30) DEFAULT NULL,
  `kilometros` int(11) DEFAULT 0,
  `garantia_meses` int(11) DEFAULT NULL,
  `antiguo_propietario` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `coches`
--

INSERT INTO `coches` (`matricula`, `modelo`, `tipo_vehiculo`, `precio`, `color`, `kilometros`, `garantia_meses`, `antiguo_propietario`) VALUES
('1234BBB', 'Seat Ibiza', 'nuevo', 17500.00, 'Rojo', 0, 36, NULL),
('5678CCC', 'Renault Megane', 'segunda_mano', 12000.00, 'Gris', 65000, 12, 'Manuel Asensio'),
('9012DDD', 'Volkswagen Golf', 'km0', 22000.00, 'Blanco', 15, 24, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `nif` varchar(9) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido1` varchar(50) NOT NULL,
  `apellido2` varchar(50) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `sueldo` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`nif`, `nombre`, `apellido1`, `apellido2`, `direccion`, `telefono`, `email`, `sueldo`) VALUES
('11111111A', 'Juan', 'López', 'García', 'Calle Alborán 14, Almería', '600111222', 'juan.lopez@concesionario.com', 1575.00),
('22222222B', 'Ana', 'Martínez', 'Ruiz', 'Av. del Mediterráneo 45, Almería', '600333444', 'ana.martinez@concesionario.com', 1890.53),
('33333333C', 'Carlos', 'Sánchez', 'Pérez', 'Paseo de la Castellana 120, Madrid', '600555666', 'carlos.sanchez@concesionario.com', 2205.00);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`nif`);

--
-- Indices de la tabla `coches`
--
ALTER TABLE `coches`
  ADD PRIMARY KEY (`matricula`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`nif`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
