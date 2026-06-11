-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-06-2026 a las 02:54:36
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `hrms_enterprise`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asistencia`
--

CREATE TABLE `asistencia` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `hora_entrada` time DEFAULT NULL,
  `hora_salida` time DEFAULT NULL,
  `estado` enum('presente','tarde','ausente') DEFAULT NULL,
  `horas_extras` decimal(5,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contratos`
--

CREATE TABLE `contratos` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) DEFAULT NULL,
  `tipo_contrato` varchar(50) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contratos`
--

INSERT INTO `contratos` (`id`, `empleado_id`, `tipo_contrato`, `fecha_inicio`, `fecha_fin`) VALUES
(1, 33, 'Temporal', '2026-06-20', '2027-06-20');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `departamentos`
--

CREATE TABLE `departamentos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ubicacion` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `departamentos`
--

INSERT INTO `departamentos` (`id`, `nombre`, `ubicacion`) VALUES
(1, 'Recursos Humanos', ''),
(2, 'Auditoria', NULL),
(3, 'Finanzas', NULL),
(4, 'Tecnologia', NULL),
(5, 'Administracion', NULL),
(7, 'Contabilidad', NULL),
(8, 'Logística y Distribución', NULL),
(9, 'Ventas', NULL),
(10, 'Marketing y Publicidad', NULL),
(11, 'Atención al Cliente', NULL),
(12, 'Soporte Técnico', NULL),
(13, 'Calidad y Procesos', NULL),
(14, 'Legal y Cumplimiento', NULL),
(15, 'Compras y Abastecimiento', NULL),
(16, 'Operaciones', NULL),
(17, 'Desarrollo de Negocios', NULL),
(18, 'Comunicación Interna', NULL),
(19, 'Relaciones Públicas', NULL),
(20, 'Seguridad de la Información', NULL),
(21, 'Infraestructura y Redes', NULL),
(22, 'Investigación y Desarrollo', NULL),
(23, 'Innovación y Transformación Digital', NULL),
(24, 'Producción', NULL),
(25, 'Mantenimiento y Servicios Generales', NULL),
(26, 'Seguridad e Higiene', NULL),
(27, 'Planeación Estratégica', NULL),
(28, 'Gestión del Talento', NULL),
(29, 'Capacitación y Desarrollo', NULL),
(30, 'Nóminas y Compensaciones', NULL),
(31, 'Bienestar Laboral', NULL),
(32, 'Auditoría Interna', NULL),
(33, 'Riesgos y Control', NULL),
(34, 'Comercio Exterior', NULL),
(35, 'E-commerce', NULL),
(36, 'Inteligencia de Negocios (BI)', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos`
--

CREATE TABLE `documentos` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) DEFAULT NULL,
  `tipo_documento` enum('curriculum','recomendacion','despido') DEFAULT NULL,
  `archivo_url` varchar(255) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `documentos_legales`
--

CREATE TABLE `documentos_legales` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) NOT NULL,
  `tipo` enum('recomendacion','despido','amonestacion','constancia') NOT NULL,
  `contenido_plantilla` longtext DEFAULT NULL,
  `fecha_emision` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `dni` varchar(20) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `departamento_id` int(11) DEFAULT NULL,
  `puesto_id` int(11) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `curriculum` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`id`, `nombre`, `apellido`, `dni`, `fecha_nacimiento`, `departamento_id`, `puesto_id`, `foto`, `curriculum`) VALUES
(33, 'maria', 'Gomez', '1309090-8', '2009-02-21', 1, 1, '1780873370_3.PNG', '1780873370_GUÍA DE TRABAJO-BD-MARIADB (1).pdf'),
(35, 'Leticia', 'Trejo', '029375-0', '2026-06-24', 2, 4, '1781106542_3.PNG', '1781106542_documentacion.pdf'),
(36, 'Juan', 'Pérez', '010190-1', '1990-05-12', 1, 1, '1781131201_businessman-profile-cartoon_18591-58481.avif', '1781130950_documentacion.pdf'),
(37, 'María', 'Gómez', '010190-2', '1993-08-24', 2, 4, '1781131268_pngtree-cute-drawing-cartoon-girl-for-profile-picture-vector-png-image_6650753.png', '1781131268_Laboratorio Practico.pdf'),
(38, 'Carlos', 'López', '010190-3', '1988-11-02', 4, 4, '1781131435_formal-suit-man-in-simple-flat-personal-profile-icon-or-symbol-people-concept-illustration-vector.jpg', '1781131411_Laboratorio Practico.pdf'),
(39, 'Ana', 'Martínez', '010190-4', '1995-01-15', 1, 4, '1781131467_pngtree-cute-drawing-cartoon-girl-for-profile-picture-vector-png-image_6650753.png', '1781131467_Laboratorio Practico.pdf'),
(40, 'Luis', 'Rodríguez', '010190-5', '1992-07-30', 2, 1, '1781131487_vector-professional-businessman-suit-tie_978047-797.avif', '1781131487_Laboratorio Practico.pdf'),
(41, 'Laura', 'Sánchez', '010190-6', '1994-03-22', 4, 1, '1781131522_formal-suit-man-in-simple-flat-personal-profile-icon-or-symbol-people-concept-illustration-vector.jpg', '1781131522_Laboratorio Practico.pdf'),
(42, 'Pedro', 'Ramírez', '010190-7', '1989-09-18', 1, 4, '1781131664_businessman-profile-cartoon_18591-58481.avif', '1781131664_Laboratorio Practico.pdf'),
(43, 'Elena', 'Flores', '010190-8', '1991-12-05', 2, 4, '1781131941_images.jpg', '1781131941_Laboratorio Practico.pdf'),
(44, 'Miguel', 'Benítez', '010190-9', '1987-04-14', 4, 4, '1781132146_businessman-profile-cartoon_18591-58481.avif', NULL),
(45, 'Sofia', 'Herrera', '010191-0', '1996-06-25', 1, 1, '1781132164_pngtree-cute-drawing-cartoon-girl-for-profile-picture-vector-png-image_6650753.png', '1781132164_Laboratorio Practico.pdf'),
(46, 'Diego', 'Torres', '010191-1', '1993-02-10', 2, 4, '1781132184_formal-suit-man-in-simple-flat-personal-profile-icon-or-symbol-people-concept-illustration-vector.jpg', '1781132184_Laboratorio Practico.pdf'),
(47, 'Paula', 'Díaz', '010191-2', '1990-10-22', 4, 1, '1781132515_11.webp', '1781132515_Laboratorio Practico.pdf'),
(48, 'Jorge', 'Castro', '010191-3', '1992-05-19', 1, 4, '1781132534_5.jpg', '1781132534_Laboratorio Practico.pdf'),
(49, 'Lucía', 'Álvarez', '010191-4', '1994-08-08', 2, 4, '1781132562_12.jpg', '1781132562_Laboratorio Practico.pdf'),
(50, 'Andrés', 'Romero', '010191-5', '1985-11-30', 4, 4, '1781132738_vector-professional-businessman-suit-tie_978047-797.avif', '1781132738_codigo mysql.docx'),
(51, 'Marta', 'Ruiz', '010191-6', '1991-03-14', 1, 1, '1781132582_13.avif', '1781132582_Laboratorio Practico.pdf'),
(52, 'Kevin', 'Suárez', '010191-7', '1997-07-17', 2, 4, '1781132611_2.png', '1781132611_11.webp'),
(53, 'Camila', 'Ortega', '010191-8', '1995-09-02', 4, 4, '1781132629_pngtree-cute-drawing-cartoon-girl-for-profile-picture-vector-png-image_6650753.png', '1781132629_Laboratorio Practico.pdf'),
(54, 'Daniel', 'Morales', '010191-9', '1989-01-28', 1, 4, '1781132680_3.jpg', '1781132680_Laboratorio Practico.pdf'),
(55, 'Valeria', 'Jiménez', '010192-0', '1993-12-12', 2, 1, '1781132764_13.avif', '1781132764_Laboratorio Practico.pdf'),
(56, 'Alejandro', 'Silva', '010192-1', '1992-04-05', 4, 4, '1781132780_4.webp', '1781132780_Laboratorio Practico.pdf'),
(57, 'Gabriela', 'Ríos', '010192-2', '1994-10-15', 1, 4, '1781132804_5.jpg', '1781132804_Laboratorio Practico.pdf'),
(58, 'Ricardo', 'Mendoza', '010192-3', '1986-06-20', 2, 1, '1781132968_3.jpg', '1781132968_Laboratorio Practico.pdf'),
(59, 'Natalia', 'Espinoza', '010192-4', '1991-02-28', 4, 1, '1781132998_12.jpg', '1781132998_Laboratorio Practico.pdf'),
(60, 'Manuel', 'Peralta', '010192-5', '1990-08-11', 1, 4, '1781133027_vector-professional-businessman-suit-tie_978047-797.avif', '1781133027_2.png'),
(61, 'Vanessa', 'Cordero', '010192-6', '1995-11-07', 2, 4, '1781133048_11.webp', '1781133048_Laboratorio Practico.pdf'),
(62, 'Gabriel', 'Delgado', '010192-7', '1988-03-19', 4, 4, '1781133077_businessman-profile-cartoon_18591-58481.avif', '1781133077_2.png'),
(63, 'Daniela', 'Miranda', '010192-8', '1993-05-23', 1, 1, '1781133096_13.avif', '1781133096_Laboratorio Practico.pdf'),
(64, 'Francisco', 'Cáceres', '010192-9', '1987-09-09', 2, 4, '1781132702_3.jpg', '1781132702_vector-professional-businessman-suit-tie_978047-797.avif'),
(65, 'Isabella', 'Guzmán', '010193-0', '1996-01-31', 4, 1, '1781133150_13.avif', '1781133150_Laboratorio Practico.pdf'),
(66, 'Santiago', 'Salazar', '010193-1', '1992-07-14', 1, 4, '1781133172_4.webp', '1781133172_Laboratorio Practico.pdf'),
(67, 'Mariana', 'Acosta', '010193-2', '1994-12-03', 2, 4, '1781133356_12.jpg', '1781133356_Laboratorio Practico.pdf'),
(68, 'Javier', 'Garrido', '010193-3', '1989-10-10', 4, 4, '1781133385_3.jpg', '1781133385_Laboratorio Practico.pdf'),
(69, 'Sara', 'Guerrero', '010193-4', '1991-04-25', 1, 1, '1781133426_13.avif', '1781133406_Laboratorio Practico.pdf'),
(70, 'Héctor', 'Medina', '010193-5', '1990-03-17', 2, 4, '1781133480_3.jpg', '1781133480_Laboratorio Practico.pdf'),
(71, 'Claudia', 'Cortés', '010193-6', '1995-08-29', 4, 4, '1781133526_images.jpg', '1781133526_Laboratorio Practico.pdf'),
(72, 'Mateo', 'Rubio', '010193-7', '1993-06-11', 1, 4, '1781133553_2.png', '1781133553_Laboratorio Practico.pdf'),
(73, 'Fernanda', 'Cano', '010193-8', '1992-02-20', 2, 1, '1781133584_images.jpg', '1781133584_Laboratorio Practico.pdf'),
(74, 'José', 'Marín', '010193-9', '1986-11-13', 4, 4, '1781133614_vector-professional-businessman-suit-tie_978047-797.avif', '1781133614_codigo mysql.docx'),
(75, 'Antonia', 'Vargas', '010194-0', '1994-09-05', 1, 4, '1781133779_13.avif', '1781133779_Laboratorio Practico.pdf'),
(76, 'Tomás', 'Ochoa', '010194-1', '1991-01-22', 2, 1, '1781133819_3.jpg', '1781133800_Laboratorio Practico.pdf'),
(77, 'Paulina', 'Molina', '010194-2', '1996-04-18', 4, 1, '1781133846_13.avif', '1781133846_Laboratorio Practico.pdf'),
(78, 'Esteban', 'Pardo', '010194-3', '1989-07-07', 1, 4, '1781134895_5.jpg', '1781134895_Laboratorio Practico.pdf'),
(79, 'Adriana', 'Tapia', '010194-4', '1993-10-30', 2, 4, '1781135075_13.avif', '1781135075_Laboratorio Practico.pdf'),
(80, 'Rodrigo', 'Bustos', '010194-5', '1987-05-14', 4, 4, '1781135114_5.jpg', '1781135114_Laboratorio Practico.pdf'),
(81, 'Carolina', 'Miranda', '010194-6', '1995-02-26', 1, 1, '1781135152_11.webp', '1781135152_Laboratorio Practico.pdf'),
(82, 'Cristian', 'Fuentes', '010194-7', '1990-12-09', 2, 4, '1781135173_businessman-profile-cartoon_18591-58481.avif', '1781135173_Laboratorio Practico.pdf'),
(83, 'Loreto', 'Soto', '010194-8', '1992-08-15', 4, 1, '1781135203_4.webp', '1781135203_Laboratorio Practico.pdf'),
(84, 'Álvaro', 'Sepúlveda', '010194-9', '1988-06-03', 1, 4, '1781135225_2.png', '1781135225_Laboratorio Practico.pdf'),
(85, 'Camila', 'Concha', '010195-0', '1994-03-11', 2, 4, '1781136663_5.jpg', '1781136663_Laboratorio Practico.pdf'),
(86, 'Sebastián', 'Reyes', '010195-1', '1991-11-21', 4, 4, '1781136773_5.jpg', '1781136773_Laboratorio Practico.pdf'),
(87, 'Bárbara', 'Vera', '010195-2', '1993-09-04', 1, 1, '1781136798_13.avif', '1781136798_Laboratorio Practico.pdf'),
(88, 'Ignacio', 'Muñoz', '010195-3', '1989-04-19', 2, 4, '1781136818_3.jpg', '1781136818_Laboratorio Practico.pdf'),
(89, 'Valentina', 'Contreras', '010195-4', '1996-07-12', 4, 4, '1781136851_12.jpg', '1781136851_Laboratorio Practico.pdf'),
(90, 'Felipe', 'Sandoval', '010195-5', '1992-01-08', 1, 4, '1781136874_2.png', '1781136874_Laboratorio Practico.pdf'),
(91, 'Constanza', 'Espinoza', '010195-6', '1994-05-27', 2, 1, '1781136895_pngtree-cute-drawing-cartoon-girl-for-profile-picture-vector-png-image_6650753.png', '1781136895_Laboratorio Practico.pdf'),
(92, 'Gonzalo', 'Carrasco', '010195-7', '1987-10-16', 4, 4, '1781136926_5.jpg', '1781136926_Laboratorio Practico.pdf'),
(93, 'Catalina', 'San Martín', '010195-8', '1995-12-14', 1, 4, '1781136966_11.webp', '1781136966_Laboratorio Practico.pdf'),
(94, 'Hugo', 'Navarro', '010195-9', '1990-02-02', 2, 1, '1781137000_vector-professional-businessman-suit-tie_978047-797.avif', '1781137000_Laboratorio Practico.pdf'),
(95, 'Montserrat', 'Chávez', '010196-0', '1993-08-09', 4, 1, '1781137025_12.jpg', '1781137025_Laboratorio Practico.pdf'),
(96, 'Diego', 'Gutiérrez', '010196-1', '1988-04-23', 1, 4, '1781137047_4.webp', '1781137047_Laboratorio Practico.pdf'),
(97, 'Javiera', 'Bustamante', '010196-2', '1994-11-17', 2, 4, '1781137099_pngtree-cute-drawing-cartoon-girl-for-profile-picture-vector-png-image_6650753.png', '1781137099_Laboratorio Practico.pdf'),
(98, 'Matías', 'Venegas', '010196-3', '1991-06-30', 4, 4, '1781137143_3.jpg', '1781137143_codigo mysql.docx'),
(99, 'Florencia', 'Salinas', '010196-4', '1996-03-05', 1, 1, '1781137171_13.avif', '1781137171_Laboratorio Practico.pdf'),
(100, 'Nicolás', 'Pizarro', '010196-5', '1989-09-13', 2, 4, '1781137230_businessman-profile-cartoon_18591-58481.avif', '1781137230_Laboratorio Practico.pdf'),
(101, 'Isidora', 'Araneda', '010196-6', '1992-12-25', 4, 1, NULL, NULL),
(102, 'Benjamín', 'Farías', '010196-7', '1995-05-18', 1, 4, NULL, NULL),
(103, 'Emilia', 'Toledo', '010196-8', '1993-01-21', 2, 4, NULL, NULL),
(104, 'Samuel', 'Poblete', '010196-9', '1987-07-11', 4, 4, NULL, NULL),
(105, 'Amanda', 'Vergara', '010197-0', '1994-10-04', 1, 1, NULL, NULL),
(106, 'Joaquín', 'Araya', '010197-1', '1991-02-14', 2, 4, NULL, NULL),
(107, 'Agustina', 'Maldonado', '010197-2', '1996-08-22', 4, 4, NULL, NULL),
(108, 'Lucas', 'Lagos', '010197-3', '1990-05-09', 1, 4, NULL, NULL),
(109, 'Violenta', 'Olivares', '010197-4', '1992-03-16', 2, 1, NULL, NULL),
(110, 'Maximiano', 'Alarcón', '010197-5', '1988-12-01', 4, 4, NULL, NULL),
(111, 'Julieta', 'Gallardo', '010197-6', '1995-06-13', 1, 4, NULL, NULL),
(112, 'Martín', 'Saavedra', '010197-7', '1993-11-27', 2, 1, NULL, NULL),
(113, 'Antonella', 'Donoso', '010197-8', '1991-04-04', 4, 1, NULL, NULL),
(114, 'Vicente', 'Bravo', '010197-9', '1989-08-21', 1, 4, NULL, NULL),
(115, 'Maite', 'Orellana', '010198-0', '1994-01-07', 2, 4, NULL, NULL),
(116, 'Simón', 'Valenzuela', '010198-1', '1992-10-19', 4, 4, NULL, NULL),
(117, 'Regina', 'Sáez', '010198-2', '1996-05-24', 1, 1, NULL, NULL),
(118, 'Bastián', 'Palacios', '010198-3', '1990-07-02', 2, 4, NULL, NULL),
(119, 'Pía', 'Garrido', '010198-4', '1993-03-15', 4, 1, NULL, NULL),
(120, 'Renato', 'Leiva', '010198-5', '1987-12-29', 1, 4, NULL, NULL),
(121, 'Renata', 'Yáñez', '010198-6', '1995-09-08', 2, 4, NULL, NULL),
(122, 'Ashton', 'Urrutia', '010198-7', '1991-06-12', 4, 4, '1781133123_3.jpg', '1781133123_codigo mysql.docx'),
(123, 'Trinidad', 'Ibáñez', '010198-8', '1994-02-17', 1, 1, NULL, NULL),
(124, 'Gaspar', 'Cárdenas', '010198-9', '1989-11-04', 2, 4, NULL, NULL),
(125, 'Clara', 'Vidal', '010199-0', '1992-04-26', 4, 4, NULL, NULL),
(126, 'Emilio', 'Jara', '010199-1', '1990-08-20', 1, 4, NULL, NULL),
(127, 'Mia', 'Moya', '010199-2', '1996-01-11', 3, 1, NULL, NULL),
(128, 'Sandro', 'Solís', '010199-3', '1988-10-01', 4, 4, NULL, NULL),
(129, 'Aylin', 'Valdés', '010199-4', '1993-07-14', 1, 4, NULL, NULL),
(130, 'Damián', 'Salazar', '010199-5', '1991-03-29', 2, 1, NULL, NULL),
(131, 'Luisa', 'Villegas', '010199-6', '1995-12-02', 4, 1, NULL, NULL),
(132, 'Mateo', 'Acuña', '010199-7', '1989-05-25', 1, 4, NULL, NULL),
(133, 'Amparo', 'Burgos', '010199-8', '1994-09-16', 2, 4, NULL, NULL),
(134, 'Claudio', 'Fierro', '010199-9', '1992-02-12', 4, 4, NULL, NULL),
(136, 'Carlos', 'López', '120975-2', '1995-04-10', 1, 1, '1781132653_2.png', '1781132653_Laboratorio Practico.pdf');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `indemnizaciones`
--

CREATE TABLE `indemnizaciones` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) NOT NULL,
  `monto_calculado` decimal(12,2) NOT NULL,
  `fecha_calculo` timestamp NOT NULL DEFAULT current_timestamp(),
  `motivo` varchar(255) DEFAULT NULL,
  `estado_pago` enum('pendiente','pagado') DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `indemnizaciones`
--

INSERT INTO `indemnizaciones` (`id`, `empleado_id`, `monto_calculado`, `fecha_calculo`, `motivo`, `estado_pago`) VALUES
(2, 33, 86.00, '2026-06-08 17:33:00', 'buen trabajo', 'pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puestos`
--

CREATE TABLE `puestos` (
  `id` int(11) NOT NULL,
  `nombre_puesto` varchar(100) DEFAULT NULL,
  `salario_base` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `puestos`
--

INSERT INTO `puestos` (`id`, `nombre_puesto`, `salario_base`) VALUES
(1, 'Gerente', 1200.00),
(2, 'Supervisor', 900.00),
(3, 'Asistente', 700.00),
(4, 'Programador', 1500.00),
(5, 'Auditor', 1000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reportes_generados`
--

CREATE TABLE `reportes_generados` (
  `id` int(11) NOT NULL,
  `nombre_reporte` varchar(100) DEFAULT NULL,
  `fecha_generacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `usuario_id` int(11) DEFAULT NULL,
  `ruta_archivo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salarios`
--

CREATE TABLE `salarios` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) NOT NULL,
  `monto_base` decimal(12,2) NOT NULL,
  `bonificaciones` decimal(12,2) DEFAULT 0.00,
  `deducciones` decimal(12,2) DEFAULT 0.00,
  `fecha_pago` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `salarios`
--

INSERT INTO `salarios` (`id`, `empleado_id`, `monto_base`, `bonificaciones`, `deducciones`, `fecha_pago`) VALUES
(4, 33, 150.00, 0.00, 0.00, '2026-06-21'),
(5, 33, 150.00, 0.00, 0.00, '2026-06-21'),
(7, 35, 600.00, 75.00, 40.00, '2026-06-21'),
(8, 36, 350.00, 0.00, 15.00, '2026-06-21'),
(9, 37, 800.00, 120.00, 65.00, '2026-06-21'),
(10, 38, 420.00, 30.00, 20.00, '2026-06-21'),
(11, 39, 550.00, 60.00, 35.00, '2026-06-21'),
(12, 40, 900.00, 150.00, 80.00, '2026-06-21'),
(13, 41, 380.00, 0.00, 18.00, '2026-06-21'),
(14, 42, 720.00, 100.00, 55.00, '2026-06-21'),
(15, 43, 480.00, 45.00, 22.00, '2026-06-21'),
(16, 44, 500.00, 50.00, 30.00, '2026-06-21'),
(17, 45, 650.00, 80.00, 45.00, '2026-06-21'),
(18, 46, 300.00, 0.00, 12.00, '2026-06-21'),
(19, 47, 850.00, 130.00, 70.00, '2026-06-21'),
(20, 48, 400.00, 25.00, 20.00, '2026-06-21'),
(21, 49, 520.00, 55.00, 28.00, '2026-06-21'),
(22, 50, 950.00, 200.00, 95.00, '2026-06-21'),
(23, 51, 360.00, 0.00, 15.00, '2026-06-21'),
(24, 52, 700.00, 90.00, 50.00, '2026-06-21'),
(25, 53, 460.00, 40.00, 25.00, '2026-06-21'),
(26, 54, 510.00, 45.00, 30.00, '2026-06-21'),
(27, 55, 620.00, 70.00, 40.00, '2026-06-21'),
(28, 56, 310.00, 0.00, 10.00, '2026-06-21'),
(29, 57, 880.00, 140.00, 75.00, '2026-06-21'),
(30, 58, 430.00, 35.00, 22.00, '2026-06-21'),
(31, 59, 540.00, 60.00, 32.00, '2026-06-21'),
(32, 60, 920.00, 160.00, 85.00, '2026-06-21'),
(33, 61, 370.00, 0.00, 16.00, '2026-06-21'),
(34, 62, 740.00, 110.00, 60.00, '2026-06-21'),
(35, 63, 490.00, 50.00, 25.00, '2026-06-21'),
(36, 64, 530.00, 50.00, 32.00, '2026-06-21'),
(37, 65, 660.00, 85.00, 45.00, '2026-06-21'),
(38, 66, 320.00, 0.00, 14.00, '2026-06-21'),
(39, 67, 820.00, 115.00, 65.00, '2026-06-21'),
(40, 68, 410.00, 30.00, 20.00, '2026-06-21'),
(41, 69, 560.00, 65.00, 35.00, '2026-06-21'),
(42, 70, 970.00, 210.00, 100.00, '2026-06-21'),
(43, 71, 390.00, 0.00, 18.00, '2026-06-21'),
(44, 72, 710.00, 95.00, 52.00, '2026-06-21'),
(45, 73, 470.00, 42.00, 24.00, '2026-06-21'),
(46, 74, 515.00, 48.00, 28.00, '2026-06-21'),
(47, 75, 640.00, 75.00, 42.00, '2026-06-21'),
(48, 76, 330.00, 0.00, 15.00, '2026-06-21'),
(49, 77, 860.00, 135.00, 72.00, '2026-06-21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tbl_usuarios`
--

CREATE TABLE `tbl_usuarios` (
  `id` int(11) NOT NULL,
  `usuario` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tbl_usuarios`
--

INSERT INTO `tbl_usuarios` (`id`, `usuario`, `password`) VALUES
(2, 'admin', '12345'),
(3, 'jgarcia', 'pass2026'),
(4, 'mrodriguez', 'secure99'),
(5, 'alopez', 'admin123'),
(6, 'pbenitez', 'p@ssword'),
(7, 'lmartinez', '987654321'),
(8, 'csanchez', 'carlos26'),
(9, 'eflores', 'flow2026'),
(10, 'dtorres', 'diego93'),
(11, 'vjimenez', 'val2026'),
(12, 'andres_r', 'romero85');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vacaciones`
--

CREATE TABLE `vacaciones` (
  `id` int(11) NOT NULL,
  `empleado_id` int(11) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `dias_solicitados` int(11) DEFAULT NULL,
  `estado` enum('pendiente','aprobado','rechazado') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vacaciones`
--

INSERT INTO `vacaciones` (`id`, `empleado_id`, `fecha_inicio`, `fecha_fin`, `dias_solicitados`, `estado`) VALUES
(2, 33, '2026-06-30', '2026-07-09', 20, 'aprobado'),
(3, 33, '2026-06-19', '2026-06-23', 20, 'aprobado');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- Indices de la tabla `contratos`
--
ALTER TABLE `contratos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- Indices de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `documentos`
--
ALTER TABLE `documentos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- Indices de la tabla `documentos_legales`
--
ALTER TABLE `documentos_legales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dni` (`dni`),
  ADD KEY `departamento_id` (`departamento_id`),
  ADD KEY `puesto_id` (`puesto_id`);

--
-- Indices de la tabla `indemnizaciones`
--
ALTER TABLE `indemnizaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- Indices de la tabla `puestos`
--
ALTER TABLE `puestos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reportes_generados`
--
ALTER TABLE `reportes_generados`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `salarios`
--
ALTER TABLE `salarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- Indices de la tabla `tbl_usuarios`
--
ALTER TABLE `tbl_usuarios`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `vacaciones`
--
ALTER TABLE `vacaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empleado_id` (`empleado_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asistencia`
--
ALTER TABLE `asistencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `contratos`
--
ALTER TABLE `contratos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `departamentos`
--
ALTER TABLE `departamentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `documentos`
--
ALTER TABLE `documentos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `documentos_legales`
--
ALTER TABLE `documentos_legales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `empleados`
--
ALTER TABLE `empleados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT de la tabla `indemnizaciones`
--
ALTER TABLE `indemnizaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `puestos`
--
ALTER TABLE `puestos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `reportes_generados`
--
ALTER TABLE `reportes_generados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `salarios`
--
ALTER TABLE `salarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT de la tabla `tbl_usuarios`
--
ALTER TABLE `tbl_usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `vacaciones`
--
ALTER TABLE `vacaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asistencia`
--
ALTER TABLE `asistencia`
  ADD CONSTRAINT `asistencia_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`);

--
-- Filtros para la tabla `contratos`
--
ALTER TABLE `contratos`
  ADD CONSTRAINT `contratos_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`);

--
-- Filtros para la tabla `documentos`
--
ALTER TABLE `documentos`
  ADD CONSTRAINT `documentos_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`);

--
-- Filtros para la tabla `documentos_legales`
--
ALTER TABLE `documentos_legales`
  ADD CONSTRAINT `documentos_legales_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD CONSTRAINT `empleados_ibfk_1` FOREIGN KEY (`departamento_id`) REFERENCES `departamentos` (`id`),
  ADD CONSTRAINT `empleados_ibfk_2` FOREIGN KEY (`puesto_id`) REFERENCES `puestos` (`id`);

--
-- Filtros para la tabla `indemnizaciones`
--
ALTER TABLE `indemnizaciones`
  ADD CONSTRAINT `indemnizaciones_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `salarios`
--
ALTER TABLE `salarios`
  ADD CONSTRAINT `salarios_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `vacaciones`
--
ALTER TABLE `vacaciones`
  ADD CONSTRAINT `vacaciones_ibfk_1` FOREIGN KEY (`empleado_id`) REFERENCES `empleados` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
