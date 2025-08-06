-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Tempo de geração: 06/08/2025 às 17:09
-- Versão do servidor: 9.3.0
-- Versão do PHP: 8.2.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `GA`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `cursos`
--

CREATE TABLE `cursos` (
  `id` int NOT NULL,
  `nome` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `descricao` text,
  `data_inicio` date DEFAULT NULL,
  `habilitacao` varchar(250) DEFAULT NULL,
  `unidade` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `cursos`
--

INSERT INTO `cursos` (`id`, `nome`, `descricao`, `data_inicio`, `habilitacao`, `unidade`) VALUES
(1, 'Licenciatura', 'Licencitura em informatica', NULL, 'licenciado', 'Colinas do Tocantins'),
(9, 'ai', 'ia', '2025-02-06', 'tecno', 'bd'),
(10, 'ai', 'ia', '2025-02-06', 'tecno', 'bd'),
(11, 'Ads', 'analise', '2025-02-06', 'Tecnologico', 'Colinas'),
(13, 'h', 'gyygy', '2025-02-06', 'yy', 'yyyy');

-- --------------------------------------------------------

--
-- Estrutura para tabela `disciplina`
--

CREATE TABLE `disciplina` (
  `id` int NOT NULL,
  `nome` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `periodo` int DEFAULT NULL,
  `sigla` varchar(100) DEFAULT NULL,
  `carga_horaria_total` decimal(6,1) DEFAULT NULL,
  `carga_horaria_semanal` decimal(6,1) DEFAULT NULL,
  `bibliografia_basica` text,
  `bibliografia_complementar` text,
  `grade_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `disciplina`
--

INSERT INTO `disciplina` (`id`, `nome`, `periodo`, `sigla`, `carga_horaria_total`, `carga_horaria_semanal`, `bibliografia_basica`, `bibliografia_complementar`, `grade_id`) VALUES
(1, 'Informatica Basica', 6, NULL, 80.0, 30.0, 'livro', 'livro', 1),
(7, 'POO 21', 5, 'POO as', 120.0, 6.0, 'asdad', 'complemtn', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `grades`
--

CREATE TABLE `grades` (
  `id` int NOT NULL,
  `ano` int DEFAULT NULL,
  `modalidade` varchar(250) DEFAULT NULL,
  `periodicidade_ingresso` varchar(250) DEFAULT NULL,
  `turno` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ch_presencial` decimal(6,1) DEFAULT NULL,
  `ch_distancia` decimal(6,1) DEFAULT NULL,
  `duracao_aula` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `duracao_minima` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `duracao_maxima` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `vagas_ofertadas` int DEFAULT NULL,
  `cursos_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `grades`
--

INSERT INTO `grades` (`id`, `ano`, `modalidade`, `periodicidade_ingresso`, `turno`, `ch_presencial`, `ch_distancia`, `duracao_aula`, `duracao_minima`, `duracao_maxima`, `vagas_ofertadas`, `cursos_id`) VALUES
(1, 2023, 'Licenciado', '2 anos', 'noturno', 2000.0, 100.0, '50', '30', '2 anos', 35, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `livros`
--

CREATE TABLE `livros` (
  `id` int NOT NULL,
  `titulo` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `autor` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `editora` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ano` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `local_publicacao` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `referencia_bibliografica` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `livros`
--

INSERT INTO `livros` (`id`, `titulo`, `autor`, `editora`, `ano`, `local_publicacao`, `referencia_bibliografica`) VALUES
(1, 'informatica e sociedade', 'Alceu', 'Localeditora', '2021', 'colinas', 'alceu'),
(5, 'livro', 'ari', 'omasd', '2013', 'coliasdas', 'asdasd as asd das'),
(6, 'LIvro 12', 'joao', 'editora ifto', '2013', 'colinas', 'ABNT 1123123');

-- --------------------------------------------------------

--
-- Estrutura para tabela `professores`
--

CREATE TABLE `professores` (
  `id` int NOT NULL,
  `matricula` int DEFAULT NULL,
  `nome` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `area` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `titulacao` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `nomeacao` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `professores`
--

INSERT INTO `professores` (`id`, `matricula`, `nome`, `area`, `titulacao`, `nomeacao`) VALUES
(20, 798489, 'ljhiu', 'jhgvbuyg', 'Bacharel', 'Concursado'),
(24, 786, 'jj', 'jhgvbuyg', 'Especialista', 'concursado'),
(25, 56898, 'op', 'bh', 'Bacharel', NULL),
(26, 23234, 'aiadd', 'tec', 'Bacharel', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `professores_has_turmas`
--

CREATE TABLE `professores_has_turmas` (
  `professores_id` int NOT NULL,
  `turmas_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `turmas`
--

CREATE TABLE `turmas` (
  `id` int NOT NULL,
  `codigo_turma` varchar(250) DEFAULT NULL,
  `periodo` varchar(250) DEFAULT NULL,
  `semestre` varchar(250) DEFAULT NULL,
  `sigla` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `sala` varchar(45) DEFAULT NULL,
  `dias_aulas` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cursos_id` int NOT NULL,
  `disciplina_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int NOT NULL,
  `login` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `e_mail` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `senha` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `nome` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `funcao` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `login`, `e_mail`, `senha`, `nome`, `funcao`) VALUES
(1, 'neto', 'ari@estudante.ifto@@', '$2y$12$F.KDGh4kiDSqXREc6JXy8uLbpXldxEtjcDfI2Jy.3aJbLF6t7uEY2', 'ari', 'neto'),
(2, 'mateus', 'mateus@mail.com', '$2y$12$lyDxQQa.5v0xTDoBnifgaOi3qYbjwS09y4MYR9gKOofQOMRgdS2za', 'AMateus', 'ProfessorA'),
(6, 'jhon', 'ari@gmail.com', '$2y$12$oVEmX3pwQpAGFaA2DUYHAu6DPy54Vs8x1TF2wUDoxPB5gyANuiJcu', 'jho', 'tcno');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `disciplina`
--
ALTER TABLE `disciplina`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_disciplina_grade1_idx` (`grade_id`);

--
-- Índices de tabela `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_grade_cursos1_idx` (`cursos_id`);

--
-- Índices de tabela `livros`
--
ALTER TABLE `livros`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `professores`
--
ALTER TABLE `professores`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `professores_has_turmas`
--
ALTER TABLE `professores_has_turmas`
  ADD PRIMARY KEY (`professores_id`,`turmas_id`),
  ADD KEY `fk_professores_has_turmas_turmas1_idx` (`turmas_id`),
  ADD KEY `fk_professores_has_turmas_professores1_idx` (`professores_id`);

--
-- Índices de tabela `turmas`
--
ALTER TABLE `turmas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_turmas_cursos1_idx` (`cursos_id`),
  ADD KEY `fk_turmas_disciplina1_idx` (`disciplina_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de tabela `disciplina`
--
ALTER TABLE `disciplina`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de tabela `grades`
--
ALTER TABLE `grades`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `livros`
--
ALTER TABLE `livros`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `professores`
--
ALTER TABLE `professores`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT de tabela `turmas`
--
ALTER TABLE `turmas`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `disciplina`
--
ALTER TABLE `disciplina`
  ADD CONSTRAINT `fk_disciplina_grade1` FOREIGN KEY (`grade_id`) REFERENCES `grades` (`id`);

--
-- Restrições para tabelas `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `fk_grade_cursos1` FOREIGN KEY (`cursos_id`) REFERENCES `cursos` (`id`);

--
-- Restrições para tabelas `professores_has_turmas`
--
ALTER TABLE `professores_has_turmas`
  ADD CONSTRAINT `fk_professores_has_turmas_professores1` FOREIGN KEY (`professores_id`) REFERENCES `professores` (`id`),
  ADD CONSTRAINT `fk_professores_has_turmas_turmas1` FOREIGN KEY (`turmas_id`) REFERENCES `turmas` (`id`);

--
-- Restrições para tabelas `turmas`
--
ALTER TABLE `turmas`
  ADD CONSTRAINT `fk_turmas_cursos1` FOREIGN KEY (`cursos_id`) REFERENCES `cursos` (`id`),
  ADD CONSTRAINT `fk_turmas_disciplina1` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplina` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
