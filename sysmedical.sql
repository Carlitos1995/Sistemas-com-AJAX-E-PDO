-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 08-Out-2020 às 00:24
-- Versão do servidor: 10.1.38-MariaDB
-- versão do PHP: 7.3.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sysmedical`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `especializacoes`
--

CREATE TABLE `especializacoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `especializacoes`
--

INSERT INTO `especializacoes` (`id`, `nome`) VALUES
(1, 'Pediatra'),
(3, 'Ortopedista'),
(4, 'clÃ­nico Geral'),
(5, 'CiÃºrgiÃ£o');

-- --------------------------------------------------------

--
-- Estrutura da tabela `medicos`
--

CREATE TABLE `medicos` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `especialidade` int(11) NOT NULL,
  `crm` varchar(20) NOT NULL,
  `cpf` varchar(20) NOT NULL,
  `telefone` varchar(20) NOT NULL,
  `email` varchar(25) NOT NULL,
  `turno` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `medicos`
--

INSERT INTO `medicos` (`id`, `nome`, `especialidade`, `crm`, `cpf`, `telefone`, `email`, `turno`) VALUES
(2, 'Domingos Kandenbe', 5, 'nmmm', '333.333.333-44', '(77) 878', 'domi@gmail.com', 'Tarde'),
(4, 'Maria', 1, '7878', '667', '(56) 56', 'maria@gmail.com', ''),
(6, 'Pedro', 1, '677', '333.333.333-49', '(77) 878', 'pedro@gmail.com', ''),
(7, 'Luzia Agostinho', 1, 'nmmm', '333.333.333-43', '(98) 76546-37', 'ingrid@gmail.com', ''),
(8, 'Bela', 1, 'jkvkfkf', '112.222.223-3', '(99) 99999-9999', 'bela@gmail.com', 'Noite'),
(11, 'Paula Manuel', 1, 'nmmm', '889', '(45) 64374', 'paula@gmail.com', ''),
(12, 'Chiquinho', 1, '1122', '222', '(22) 2', 'chiquinho@gmail.com', 'Noite'),
(13, 'Laura Ma', 1, '123', '123', '(99) 99999-9999', 'laura@gmail.com', ''),
(16, 'Luzia Ambriz Agostinho', 3, 'nmmm', '333.333.333-42', '(98) 76546-37', 'ingrid@gmail.com', ''),
(18, 'Irina Neto', 4, '677', '333.333.36', '(77) 87899-9999', 'irina@gmail.com', 'ManhÃ£'),
(19, 'Tania', 1, '111', '199.519.95', '', 'tania@gmail.com', 'ManhÃ£'),
(20, 'Santito', 3, '677', '123.43', '(98) 87747-4', 'sa@gmail.com', 'ManhÃ£'),
(21, 'Rita', 4, '677', '199.5', '(11) 111', 'rita@gmail.com', 'ManhÃ£'),
(22, 'Domingos Kandenbe', 5, 'nmmm', '132', '(99) 99999-9999', 'hh@gmail.com', 'ManhÃ£'),
(23, 'Ludi', 4, '677', '333.333.333-00', '(77) 878', 'ludi@gmail.com', 'ManhÃ£'),
(24, 'bhdndbcnc', 5, '677', '11', '(1', 'hhdd@gmail.com', 'ManhÃ£'),
(25, 'Domingos Kandenbe', 5, '677', '118.7', '(11', 'hhdf@gmail.com', 'ManhÃ£'),
(26, 'Carla Silva', 4, 'nmmm', '33', '(12', 'carlasilva@gmail.com', 'Tarde'),
(27, 'Vina', 5, '111', '10', '(12', 'vina@gmail.com', 'Tarde');

-- --------------------------------------------------------

--
-- Estrutura da tabela `utilizadores`
--

CREATE TABLE `utilizadores` (
  `id` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `utilizador` varchar(40) NOT NULL,
  `senha` varchar(200) NOT NULL,
  `senha_original` varchar(25) NOT NULL,
  `nivel` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Extraindo dados da tabela `utilizadores`
--

INSERT INTO `utilizadores` (`id`, `nome`, `utilizador`, `senha`, `senha_original`, `nivel`) VALUES
(2, 'Irina Neto', 'irinaneto@gmail.com', '123', '123', 'medico'),
(8, 'Carlos neto', 'carlosneto@neto.gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(9, 'Domingos Kandenbe', 'domingos@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(10, 'Filomena AdÃ£o', 'filome2@gmail.com', '827ccb0eea8a706c4c34a16891f84e7b', '12345', 'admin'),
(11, 'Garcia CortezÃ£o', 'garcia@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(13, 'Bonifacio Candudo', 'boni@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(14, 'Gilberto Ferreira', 'ferreira@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(15, 'Luzia Agostinho', 'luzia@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(16, 'Roodney Luvau', 'rodney@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(18, 'Jo', 'jo@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin'),
(20, 'Maura', 'maura@gmail.com', '202cb962ac59075b964b07152d234b70', '123', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `especializacoes`
--
ALTER TABLE `especializacoes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `medicos`
--
ALTER TABLE `medicos`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `utilizadores`
--
ALTER TABLE `utilizadores`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `especializacoes`
--
ALTER TABLE `especializacoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `medicos`
--
ALTER TABLE `medicos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `utilizadores`
--
ALTER TABLE `utilizadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
