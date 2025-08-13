-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Tempo de geração: 11/08/2025 às 20:21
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
(1, 'Licenciatura em computação', 'Licenciatura em computaçã', '2018-02-06', 'licenciado', 'Colinas do Tocantins'),
(11, 'Ads', 'Analise e desenvolvimento de sistemas', '2025-02-06', 'Tecnologico', 'Colinas');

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
(1, 'Informatica Basica', 6, '', 80.0, 30.0, 'livro', 'livro', 1),
(7, 'POO 21', 5, 'POO as', 120.0, 6.0, 'asdad', 'complemtn', 1),
(8, 'Banco de dados', 3, 'TCN.0722', 80.0, 4.0, 'SILBERSCHATZ, Abraham; KORTH, Henry F.; SUDARSHAN, S. Sistemas de Banco de Dados. 6. ed. São Paulo: McGraw-Hill, 2013.\r\nELMASRI, Ramez; NAVATHE, Shamkant B. Sistemas de Banco de Dados. 7. ed. São Paulo: Pearson, 2019.\r\nDATE, C. J. Introdução a Sistemas de Bancos de Dados. 8. ed. Rio de Janeiro: LTC, 2004.\r\n\r\n', 'HEUSER, Carlos Alberto. Projeto de Banco de Dados. 6. ed. Porto Alegre: Bookman, 2009.\r\nPRIMO, Tadeu. SQL – Guia Prático. Rio de Janeiro: Elsevier, 2016.\r\nMACHADO, Felipe Nery Rodrigues. Sistemas de Gerenciamento de Banco de Dados. 2. ed. Rio de Janeiro: LTC, 2018.', 1),
(9, 'Interface homem-computador', 4, 'TCN.0727', 80.0, 4.0, 'BARBOSA, Simone; SILVA, Bruno. Interação Humano-Computador. 2. ed. Rio de Janeiro: Elsevier, 2021.\r\nNIELSEN, Jakob. Usabilidade na Web: Projetando Websites com Qualidade. Rio de Janeiro: Elsevier, 2000.\r\nROGERS, Yvonne; SHARP, Helen; PREECE, Jennifer. Design de Interação: Além da Interação Humano-Computador. 5. ed. Porto Alegre: Bookman, 2023.', 'GARRETT, Jesse James. The Elements of User Experience: User-Centered Design for the Web and Beyond. 2nd ed. Berkeley: New Riders, 2010.\r\nKRUG, Steve. Não me Faça Pensar: Atualizado. 3. ed. Rio de Janeiro: Alta Books, 2014.\r\nTULLIS, Thomas; ALBERT, William. Measuring the User Experience. 2nd ed. Burlington: Morgan Kaufmann, 2013.', 13),
(10, 'Laboratório de prátrica de ensino 3', 5, 'TCN.0063', 40.0, 2.0, 'LIBÂNEO, José Carlos. Didática. 2. ed. São Paulo: Cortez, 2013.\r\nANASTASIOU, Léa das Graças Camargos; ALVES, Leonir Pessate. Estratégias de Ensino: Diferentes Conceitos, Novas Idéias. 3. ed. Petrópolis: Vozes, 2015.\r\nVEIGA, Ilma Passos Alencastro (org.). Didática: O Ensino e suas Relações. 7. ed. Campinas: Papirus, 2012.', 'PIMENTA, Selma Garrido. Didática e Formação de Professores: Percursos e Perspectivas no Brasil e no Mundo. São Paulo: Cortez, 2017.\r\nMORAN, José Manuel; MASETTO, Marcos T.; BEHRENS, Marilda Aparecida. Novas Tecnologias e Mediação Pedagógica. 23. ed. Campinas: Papirus, 2021.\r\nFREIRE, Paulo. Pedagogia da Autonomia: Saberes Necessários à Prática Educativa. São Paulo: Paz e Terra, 2019.', 13),
(11, 'Progamação orientada a objeto', 6, 'TCN.0723', 80.0, 4.0, 'DEITEL, Paul; DEITEL, Harvey. Java: Como Programar. 11. ed. São Paulo: Pearson, 2019.\r\nECKEL, Bruce. Thinking in Java. 4th ed. Upper Saddle River: Prentice Hall, 2006.\r\nHORSTMANN, Cay S. Core Java Volume I – Fundamentals. 12th ed. Hoboken: Pearson, 2021.', 'GAMMA, Erich; HELM, Richard; JOHNSON, Ralph; VLISSIDES, John. Padrões de Projeto: Soluções Reutilizáveis de Software Orientado a Objetos. Porto Alegre: Bookman, 2000.\r\nMARTIN, Robert C. Código Limpo: Habilidades Práticas do Agile Software. São Paulo: Alta Books, 2009.', 1),
(12, 'Computação grafica', 4, 'TCN.0188', 80.0, 4.0, 'FOLEY, James D.; VAN DAM, Andries; FEINER, Steven K.; HUGHES, John F. Computer Graphics: Principles and Practice. 3rd ed. Upper Saddle River: Addison-Wesley, 2014.\r\nHUGHES, John F.; VAN DAM, Andries; MCGUIRE, Morgan; SKLAR, David; FOLEY, James D.; FEINER, Steven K.; AKELEY, Kurt. Computer Graphics: Principles and Practice in C. 2nd ed. Boston: Addison-Wesley, 1996.', 'MARSCHNER, Steve; SHIRLEY, Peter. Fundamentals of Computer Graphics. 5th ed. Boca Raton: CRC Press, 2021.\r\n', 13),
(13, 'Libras', 6, 'LIC.0086', 80.0, 4.0, 'QUADROS, Ronice Müller de; KARNOPP, Lodenir Becker. Língua de Sinais Brasileira: Estudos Linguísticos. Porto Alegre: Artmed, 2004.\r\nBRASIL. Decreto nº 5.626, de 22 de dezembro de 2005.', 'CAPOVILLA, Fernando C.; RAPHAEL, Walkiria D. Dicionário Enciclopédico Ilustrado Trilíngue da Língua de Sinais Brasileira. 3. ed. São Paulo: Edusp, 2011.\r\nPERLIN, Gladis; QUADROS, Ronice Müller de (orgs.). Aspectos da Cultura Surda. 2. ed. Florianópolis: Editora UFSC, 2006.', 13),
(14, 'Inglês instrumental ', 1, 'LIC.0019', 80.0, 33.0, 'HUTCHINSON, Tom; WATERS, Alan. English for Specific Purposes: A Learning-Centred Approach. Cambridge: Cambridge University Press, 1987.', 'CARTER, Ronald; NUNAN, David. The Cambridge Guide to Teaching English to Speakers of Other Languages. Cambridge: Cambridge University Press, 2001.', 13),
(15, 'Progamação 2', 1, 'LIC.0321', 67.0, 4.0, 'CORMEN, Thomas H.; LEISERSON, Charles E.; RIVEST, Ronald L.; STEIN, Clifford. Introduction to Algorithms. 3rd ed. Cambridge: MIT Press, 2009.\r\nSEDGEWICK, Robert; WAYNE, Kevin. Algorithms. 4th ed. Addison-Wesley, 2011.', 'LAFORE, Robert. Data Structures and Algorithms in Java. 2nd ed. Sams Publishing, 2002.\r\n', 13),
(16, 'Progamação 3', 3, 'LIC.1220', 67.0, 2.0, 'SILBERSCHATZ, Abraham; GALVIN, Peter B.; GAGNE, Greg. Sistemas Operacionais: Conceitos e Design. 10ª ed. Rio de Janeiro: LTC, 2018.', 'BLOCH, Joshua. Effective Java. 3rd ed. Addison-Wesley, 2018.', 13),
(17, 'Segurança de sistema', 4, 'LIC.0909', 80.0, 4.0, 'STALLINGS, William. Segurança da Informação: Princípios e Práticas. 5. ed. Pearson, 2011.', 'MENEZES, Alfred J.; VAN OORSCHOT, Paul C.; VANSTONE, Scott A. Handbook of Applied Cryptography. CRC Press, 1996.', 13),
(18, 'Desenvolvimento web', 5, 'TCN.0731', 120.0, 6.0, 'BOX, Robin Nixon. Learning PHP, MySQL & JavaScript: With jQuery, CSS & HTML5. 5th ed. O\'Reilly Media, 2018.', 'MCCORMICK, Dave. JavaScript: The Good Parts. O\'Reilly Media, 2008.', 1),
(19, 'Arquitetura de solfware', 7, 'TCN.0726', 40.0, 4.0, 'BUSS, André Luis et al. Arquitetura de Software: Fundamentos, Casos de Uso e Padrões. Rio de Janeiro: Elsevier, 2018.\r\nSHARMA, Mukesh. Software Architecture and Design. 2nd ed. Wiley, 2018.', 'ISO/IEC/IEEE 42010:2011 – Systems and software engineering — Architecture description.\r\nRICHARDSON, Chris. Microservices Patterns: With Examples in Java. Manning Publications, 2018.', 1),
(20, 'Probabilidade e estatística', 2, 'LIC.0310', 40.0, 4.0, 'WACKS, Shirley L. Estatística Básica. 5. ed. São Paulo: Pearson, 2016.', 'PEARSON, Karl. The Grammar of Science. New York: Macmillan, 1900.', 1);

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
(1, 2023, 'Tecnologo', 'anual', 'noturno', 3000.0, 200.0, '50', '4', '8', 35, 11),
(13, 2018, 'licenciatura', 'anual', 'noturno', 3500.0, 400.0, '50', '4', '8', 34, 1);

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
(20, 798489, 'ALceu Nonato', 'Informatica', 'Mestre', 'concursado'),
(24, 6587415, 'Gilmar Souza', 'Linguas ', 'Especialista', 'concursado'),
(25, 5689845, 'Severina ', 'Tecnologo', 'Especialista', 'substituto'),
(26, 2323423, 'Antonia Silva', 'Informatica', 'Especialista', 'temporario');

-- --------------------------------------------------------

--
-- Estrutura para tabela `professores_has_turmas`
--

CREATE TABLE `professores_has_turmas` (
  `professores_id` int NOT NULL,
  `turmas_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `professores_has_turmas`
--

INSERT INTO `professores_has_turmas` (`professores_id`, `turmas_id`) VALUES
(20, 5),
(24, 5),
(20, 6),
(26, 6),
(25, 7),
(20, 8),
(26, 8),
(25, 9),
(24, 10),
(20, 11),
(25, 11),
(24, 12),
(25, 13),
(26, 14),
(24, 15);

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

--
-- Despejando dados para a tabela `turmas`
--

INSERT INTO `turmas` (`id`, `codigo_turma`, `periodo`, `semestre`, `sigla`, `sala`, `dias_aulas`, `cursos_id`, `disciplina_id`) VALUES
(5, '2383', '2023', '2', 'LIC.0075', '100', 'Segunda', 11, 9),
(6, '20095', '2025', '2', 'TCN.0726', '125', 'Terça', 11, 18),
(7, '15837', '2025', '1', 'TCN.0722', '203', 'Quarta', 11, 19),
(8, '15838', '2023', '1', 'TCN.0723', '101', 'Quinta', 11, 11),
(9, '2391', '2024', '1', 'LIC.0188', '105', 'Sexta', 1, 12),
(10, '2514', '2023', '1', 'LIC.0019', '111', 'Terça ', 1, 14),
(11, '6925', '2023', '2', 'LIC.0086', '106', 'Quarta', 1, 13),
(12, '8918', '2025', '1', 'LIC.0321', '107', 'Quinta', 1, 15),
(13, '2222', '2023', '2', 'LIC.1220', '108', 'Sexta', 1, 16),
(14, '20075', '2022', '1', 'LIC.0909', '109', 'Segunda', 11, 17),
(15, '2025', '2024', '1', 'TCN.0726', '103', 'Quinta', 1, 14);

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de tabela `grades`
--
ALTER TABLE `grades`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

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
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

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
