-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 10/12/2026 às 22:01
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `trabalho_final`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `machasultrassonicopav`
--

CREATE TABLE `machasultrassonicopav` (
  `idleitura` int(10) UNSIGNED NOT NULL,
  `sensorpav_idsensorpav` int(10) UNSIGNED NOT NULL,
  `macpav_idmacpav` int(10) UNSIGNED NOT NULL,
  `datahora` datetime DEFAULT current_timestamp(),
  `valor` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `macpav`
--

CREATE TABLE `macpav` (
  `idmacpav` int(10) UNSIGNED NOT NULL,
  `nome` varchar(20) DEFAULT NULL,
  `ativo` tinyint(1) DEFAULT NULL,
  `contador` int(10) UNSIGNED DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Acionadores `macpav`
--
DELIMITER $$
CREATE TRIGGER `excluir_ultrassonico_sem_mac` BEFORE DELETE ON `macpav` FOR EACH ROW DELETE FROM machasultrassonicopav
WHERE macpav_idmacpav = OLD.idmacpav
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `rgbpav`
--

CREATE TABLE `rgbpav` (
  `idRGBpav` int(10) UNSIGNED NOT NULL,
  `cor` int(10) UNSIGNED DEFAULT NULL,
  `pino` int(10) UNSIGNED DEFAULT NULL,
  `nome` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Acionadores `rgbpav`
--
DELIMITER $$
CREATE TRIGGER `excluir_sensor_sem_rgb` BEFORE DELETE ON `rgbpav` FOR EACH ROW DELETE FROM sensorpav
WHERE RGBpav_idRGBpav = OLD.idRGBpav
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estrutura para tabela `sensorpav`
--

CREATE TABLE `sensorpav` (
  `idsensorpav` int(10) UNSIGNED NOT NULL,
  `RGBpav_idRGBpav` int(10) UNSIGNED NOT NULL,
  `distancia` float DEFAULT NULL,
  `display` varchar(16) DEFAULT NULL,
  `buzzer_tom` int(11) DEFAULT NULL,
  `buzzer_tempo` int(10) UNSIGNED DEFAULT NULL,
  `nome` varchar(25) DEFAULT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `contador` int(10) UNSIGNED DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Acionadores `sensorpav`
--
DELIMITER $$
CREATE TRIGGER `excluir_registros_sem_sensor` BEFORE DELETE ON `sensorpav` FOR EACH ROW DELETE FROM machasultrassonicopav
WHERE sensorpav_idsensorpav = OLD.idsensorpav
$$
DELIMITER ;

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `machasultrassonicopav`
--
ALTER TABLE `machasultrassonicopav`
  ADD PRIMARY KEY (`idleitura`),
  ADD KEY `mac_has_ultrassonico_FKIndex1` (`macpav_idmacpav`),
  ADD KEY `mac_has_ultrassonico_FKIndex2` (`sensorpav_idsensorpav`),
  ADD KEY `leitura_sensor_placa` (`sensorpav_idsensorpav`,`macpav_idmacpav`),
  ADD KEY `leitura_datahora` (`datahora`);

--
-- Índices de tabela `macpav`
--
ALTER TABLE `macpav`
  ADD PRIMARY KEY (`idmacpav`);

--
-- Índices de tabela `rgbpav`
--
ALTER TABLE `rgbpav`
  ADD PRIMARY KEY (`idRGBpav`);

--
-- Índices de tabela `sensorpav`
--
ALTER TABLE `sensorpav`
  ADD PRIMARY KEY (`idsensorpav`),
  ADD KEY `sensor_FKIndex1` (`RGBpav_idRGBpav`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `machasultrassonicopav`
--
ALTER TABLE `machasultrassonicopav`
  MODIFY `idleitura` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `macpav`
--
ALTER TABLE `macpav`
  MODIFY `idmacpav` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `rgbpav`
--
ALTER TABLE `rgbpav`
  MODIFY `idRGBpav` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de tabela `sensorpav`
--
ALTER TABLE `sensorpav`
  MODIFY `idsensorpav` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
