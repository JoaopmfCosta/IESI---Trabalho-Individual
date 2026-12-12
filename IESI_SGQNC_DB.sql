-- --------------------------------------------------------
-- Anfitrião:                   127.0.0.1
-- Versão do servidor:          13.0.2-MariaDB - Homebrew
-- SO do servidor:               osx10.21
-- HeidiSQL Versão:             12.21.1.1
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- A despejar estrutura da base de dados para SGQNC
CREATE DATABASE IF NOT EXISTS `SGQNC` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `SGQNC`;

-- A despejar estrutura para tabela SGQNC.AcaoCorretiva
CREATE TABLE IF NOT EXISTS `AcaoCorretiva` (
  `idAcao` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` text NOT NULL,
  `data` date NOT NULL,
  `prazo` date NOT NULL,
  `estado` enum('Pendente','EmCurso','Concluida') NOT NULL DEFAULT 'Pendente',
  `idResponsavel` int(11) NOT NULL,
  `idNaoConformidade` int(11) NOT NULL,
  PRIMARY KEY (`idAcao`),
  KEY `fk_acaocorretiva_responsavel` (`idResponsavel`),
  KEY `fk_acaocorretiva_naoconformidade` (`idNaoConformidade`),
  CONSTRAINT `fk_acaocorretiva_naoconformidade` FOREIGN KEY (`idNaoConformidade`) REFERENCES `NaoConformidade` (`idNaoConformidade`) ON UPDATE CASCADE,
  CONSTRAINT `fk_acaocorretiva_responsavel` FOREIGN KEY (`idResponsavel`) REFERENCES `Responsavel` (`idResponsavel`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.AcaoCorretiva: ~20 rows (aproximadamente)
INSERT INTO `AcaoCorretiva` (`idAcao`, `descricao`, `data`, `prazo`, `estado`, `idResponsavel`, `idNaoConformidade`) VALUES
	(1, 'Ajustar os parâmetros do processo e repetir o controlo dimensional.', '2026-11-04', '2026-11-10', 'Pendente', 1, 1),
	(2, 'Rever o polimento do molde e inspecionar novo lote de peças.', '2026-11-08', '2026-11-14', 'EmCurso', 1, 2),
	(3, 'Ajustar a pressão e o tempo de injeção.', '2026-11-11', '2026-11-16', 'Concluida', 2, 3),
	(4, 'Verificar o alinhamento e o fecho do molde.', '2026-11-12', '2026-11-18', 'EmCurso', 2, 4),
	(5, 'Confirmar a dosagem de material e repetir a pesagem.', '2026-11-13', '2026-11-19', 'Pendente', 3, 5),
	(6, 'Rever o tempo de arrefecimento e as condições de extração.', '2026-11-14', '2026-11-20', 'EmCurso', 1, 6),
	(7, 'Verificar a humidade da matéria-prima.', '2026-11-15', '2026-11-21', 'Pendente', 3, 7),
	(8, 'Uniformizar a mistura de cor e validar uma amostra.', '2026-11-16', '2026-11-22', 'Concluida', 1, 8),
	(9, 'Inspecionar a zona do molde e avaliar a causa da fissura.', '2026-11-17', '2026-11-24', 'EmCurso', 2, 9),
	(10, 'Ajustar a temperatura do processo e verificar o material.', '2026-11-18', '2026-11-25', 'Pendente', 1, 10),
	(11, 'Verificar o posicionamento dos postiços que fazem o furo na peça.', '2026-11-19', '2026-11-26', 'EmCurso', 2, 11),
	(12, 'Rever a manutenção do molde e repetir a inspeção visual.', '2026-11-20', '2026-11-27', 'Pendente', 3, 12),
	(13, 'Ajustar as dimensões do encaixe e validar a montagem.', '2026-11-21', '2026-11-28', 'Concluida', 2, 13),
	(14, 'Calibrar o processo e confirmar as dimensões produzidas.', '2026-11-22', '2026-11-29', 'Pendente', 1, 14),
	(15, 'Verificar a superfície de contacto do molde.', '2026-11-23', '2026-11-30', 'EmCurso', 3, 15),
	(16, 'Reavaliar a refrigeração e o tempo de arrefecimento.', '2026-11-24', '2026-12-01', 'Pendente', 2, 16),
	(17, 'Rever a secagem da matéria-prima antes da produção.', '2026-11-25', '2026-12-02', 'EmCurso', 1, 17),
	(18, 'Validar a mistura e a percentagem do corante.', '2026-11-26', '2026-12-03', 'Concluida', 3, 18),
	(19, 'Analisar a causa da fissura e verificar a integridade do molde.', '2026-11-27', '2026-12-04', 'Pendente', 2, 19),
	(20, 'Ajustar os parâmetros de enchimento e validar nova produção.', '2026-11-28', '2026-12-05', 'EmCurso', 1, 20);

-- A despejar estrutura para tabela SGQNC.Artigo
CREATE TABLE IF NOT EXISTS `Artigo` (
  `idArtigo` int(11) NOT NULL AUTO_INCREMENT,
  `referencia` varchar(50) NOT NULL,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`idArtigo`),
  UNIQUE KEY `uq_artigo_referencia` (`referencia`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.Artigo: ~20 rows (aproximadamente)
INSERT INTO `Artigo` (`idArtigo`, `referencia`, `nome`) VALUES
	(1, 'ART001', 'Peça de plástico A'),
	(2, 'ART002', 'Peça de plástico B'),
	(3, 'ART003', 'Peça de plástico C'),
	(4, 'ART004', 'Tampa de proteção A'),
	(5, 'ART005', 'Tampa de proteção B'),
	(6, 'ART006', 'Suporte plástico A'),
	(7, 'ART007', 'Suporte plástico B'),
	(8, 'ART008', 'Componente de encaixe A'),
	(9, 'ART009', 'Componente de encaixe B'),
	(10, 'ART010', 'Corpo plástico A'),
	(11, 'ART011', 'Corpo plástico B'),
	(12, 'ART012', 'Invólucro plástico A'),
	(13, 'ART013', 'Invólucro plástico B'),
	(14, 'ART014', 'Peça técnica A'),
	(15, 'ART015', 'Peça técnica B'),
	(16, 'ART016', 'Conector plástico A'),
	(17, 'ART017', 'Conector plástico B'),
	(18, 'ART018', 'Tampa técnica A'),
	(19, 'ART019', 'Tampa técnica B'),
	(20, 'ART020', 'Suporte técnico A');

-- A despejar estrutura para tabela SGQNC.CriterioQualidade
CREATE TABLE IF NOT EXISTS `CriterioQualidade` (
  `idCriterio` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `descricao` text NOT NULL,
  `valorReferencia` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idCriterio`),
  UNIQUE KEY `uq_criterio_nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.CriterioQualidade: ~11 rows (aproximadamente)
INSERT INTO `CriterioQualidade` (`idCriterio`, `nome`, `descricao`, `valorReferencia`) VALUES
	(1, 'Dimensões dentro dos valores definidos', 'Verificar se as dimensões da peça respeitam os valores definidos na especificação.', 'Conforme desenho técnico'),
	(2, 'Ausência de fissuras ou rachas', 'Verificar se a peça não apresenta fissuras ou rachas visíveis.', NULL),
	(3, 'Ausência de deformações', 'Verificar se a peça mantém a forma prevista e não apresenta deformações.', NULL),
	(4, 'Superfície sem riscos ou imperfeições', 'Verificar se a superfície não apresenta riscos ou imperfeições relevantes.', NULL),
	(5, 'Ausência de rebarbas', 'Verificar se a peça não apresenta rebarbas resultantes do processo de injeção.', NULL),
	(6, 'Cor uniforme', 'Verificar se a cor da peça é uniforme e corresponde à especificação.', 'Cor definida na especificação'),
	(7, 'Injeção completa', 'Verificar se a peça apresenta enchimento completo, sem falhas de injeção.', NULL),
	(8, 'Peso dentro dos valores definidos', 'Verificar se o peso da peça respeita os limites definidos.', 'Conforme ficha técnica'),
	(9, 'Ausência de bolhas ou porosidade', 'Verificar se a peça não apresenta bolhas ou porosidade visível.', NULL),
	(10, 'Ausência de marcas de queimadura', 'Verificar se a peça não apresenta marcas de queimadura.', NULL),
	(11, 'Encaixes e furos conforme especificação', 'Verificar se os encaixes e furos respeitam as dimensões e posições especificadas.', 'Conforme desenho técnico');

-- A despejar estrutura para tabela SGQNC.Defeito
CREATE TABLE IF NOT EXISTS `Defeito` (
  `idDefeito` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` text NOT NULL,
  `gravidade` enum('Baixa','Media','Alta','Critica') NOT NULL,
  `idInspecao` int(11) NOT NULL,
  `idNaoConformidade` int(11) DEFAULT NULL,
  PRIMARY KEY (`idDefeito`),
  KEY `fk_defeito_inspecao` (`idInspecao`),
  KEY `fk_defeito_naoconformidade` (`idNaoConformidade`),
  CONSTRAINT `fk_defeito_inspecao` FOREIGN KEY (`idInspecao`) REFERENCES `Inspecao` (`idInspecao`) ON UPDATE CASCADE,
  CONSTRAINT `fk_defeito_naoconformidade` FOREIGN KEY (`idNaoConformidade`) REFERENCES `NaoConformidade` (`idNaoConformidade`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.Defeito: ~20 rows (aproximadamente)
INSERT INTO `Defeito` (`idDefeito`, `descricao`, `gravidade`, `idInspecao`, `idNaoConformidade`) VALUES
	(1, 'Comprimento ligeiramente acima da tolerância.', 'Media', 3, 1),
	(2, 'Risco superficial na face exterior.', 'Baixa', 7, 2),
	(3, 'Falha de enchimento junto à extremidade.', 'Alta', 11, 3),
	(4, 'Rebarba na linha de junta do molde.', 'Media', 11, 4),
	(5, 'Peso abaixo do valor mínimo.', 'Media', 12, 5),
	(6, 'Deformação na lateral da peça.', 'Alta', 13, 6),
	(7, 'Pequenas bolhas na superfície.', 'Media', 15, 7),
	(8, 'Diferença de tonalidade entre peças.', 'Baixa', 15, 8),
	(9, 'Fissura junto ao encaixe.', 'Critica', 16, 9),
	(10, 'Marca de queimadura.', 'Media', 17, 10),
	(11, 'Furo desalinhado.', 'Alta', 18, 11),
	(12, 'Imperfeições na superfície exterior.', 'Baixa', 19, 12),
	(13, 'Folga excessiva no encaixe.', 'Media', 20, 13),
	(14, 'Comprimento acima da tolerância.', 'Media', 3, 14),
	(15, 'Rebarbas em duas zonas da junta.', 'Baixa', 4, 15),
	(16, 'Deformação após arrefecimento.', 'Alta', 5, 16),
	(17, 'Porosidade na zona central.', 'Media', 6, 17),
	(18, 'Cor irregular numa das faces.', 'Baixa', 8, 18),
	(19, 'Fissura detetada na inspeção final.', 'Critica', 9, 19),
	(20, 'Enchimento incompleto numa extremidade.', 'Alta', 10, 20);

-- A despejar estrutura para tabela SGQNC.Inspecao
CREATE TABLE IF NOT EXISTS `Inspecao` (
  `idInspecao` int(11) NOT NULL AUTO_INCREMENT,
  `data` date NOT NULL,
  `descricao` text NOT NULL,
  `resultado` enum('Aprovada','AprovadaComReservas','Reprovada') NOT NULL,
  `idResponsavel` int(11) NOT NULL,
  `idArtigo` int(11) NOT NULL,
  PRIMARY KEY (`idInspecao`),
  KEY `fk_inspecao_responsavel` (`idResponsavel`),
  KEY `fk_inspecao_artigo` (`idArtigo`),
  CONSTRAINT `fk_inspecao_artigo` FOREIGN KEY (`idArtigo`) REFERENCES `Artigo` (`idArtigo`) ON UPDATE CASCADE,
  CONSTRAINT `fk_inspecao_responsavel` FOREIGN KEY (`idResponsavel`) REFERENCES `Responsavel` (`idResponsavel`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.Inspecao: ~21 rows (aproximadamente)
INSERT INTO `Inspecao` (`idInspecao`, `data`, `descricao`, `resultado`, `idResponsavel`, `idArtigo`) VALUES
	(1, '2026-11-02', 'Inspeção visual e dimensional do lote recebido.', 'Aprovada', 1, 1),
	(2, '2026-11-03', 'Verificação de acabamento superficial.', 'AprovadaComReservas', 2, 2),
	(3, '2026-11-04', 'Controlo dimensional de peças produzidas.', 'Reprovada', 3, 3),
	(4, '2026-11-05', 'Inspeção visual após produção.', 'Aprovada', 1, 4),
	(5, '2026-11-06', 'Verificação de encaixes e furos.', 'AprovadaComReservas', 2, 5),
	(6, '2026-11-07', 'Controlo de peso e dimensões.', 'Aprovada', 3, 6),
	(7, '2026-11-08', 'Inspeção de superfície e cor.', 'Reprovada', 1, 7),
	(8, '2026-11-09', 'Verificação de falhas de injeção.', 'Aprovada', 2, 8),
	(9, '2026-11-10', 'Inspeção visual de componentes.', 'AprovadaComReservas', 3, 9),
	(10, '2026-11-11', 'Controlo geral de qualidade.', 'Aprovada', 1, 10),
	(11, '2026-11-12', 'Inspeção de acabamento e rebarbas.', 'Reprovada', 2, 11),
	(12, '2026-11-13', 'Verificação dimensional por amostragem.', 'Aprovada', 3, 12),
	(13, '2026-11-14', 'Inspeção de integridade da peça.', 'AprovadaComReservas', 1, 13),
	(14, '2026-11-15', 'Controlo de peso e aspeto visual.', 'Aprovada', 2, 14),
	(15, '2026-11-16', 'Verificação de marcas superficiais.', 'Reprovada', 3, 15),
	(16, '2026-11-17', 'Inspeção de componentes de ligação.', 'Aprovada', 1, 16),
	(17, '2026-11-18', 'Controlo de encaixes.', 'AprovadaComReservas', 2, 17),
	(18, '2026-11-19', 'Inspeção visual e dimensional.', 'Aprovada', 3, 18),
	(19, '2026-11-20', 'Verificação de uniformidade da cor.', 'Reprovada', 1, 19),
	(20, '2026-11-21', 'Inspeção final do lote.', 'Aprovada', 2, 20),
	(22, '2026-12-12', 'Inspeção de teste para validar Stored Procedure.', 'Aprovada', 1, 1);

-- A despejar estrutura para tabela SGQNC.InspecaoCriterio
CREATE TABLE IF NOT EXISTS `InspecaoCriterio` (
  `idInspecao` int(11) NOT NULL,
  `idCriterio` int(11) NOT NULL,
  `resultado` enum('Conforme','NaoConforme') NOT NULL,
  PRIMARY KEY (`idInspecao`,`idCriterio`),
  KEY `fk_inspecaocriterio_criterio` (`idCriterio`),
  CONSTRAINT `fk_inspecaocriterio_criterio` FOREIGN KEY (`idCriterio`) REFERENCES `CriterioQualidade` (`idCriterio`) ON UPDATE CASCADE,
  CONSTRAINT `fk_inspecaocriterio_inspecao` FOREIGN KEY (`idInspecao`) REFERENCES `Inspecao` (`idInspecao`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.InspecaoCriterio: ~48 rows (aproximadamente)
INSERT INTO `InspecaoCriterio` (`idInspecao`, `idCriterio`, `resultado`) VALUES
	(1, 1, 'Conforme'),
	(1, 2, 'Conforme'),
	(1, 3, 'Conforme'),
	(1, 4, 'Conforme'),
	(2, 4, 'NaoConforme'),
	(2, 5, 'Conforme'),
	(2, 6, 'Conforme'),
	(3, 1, 'NaoConforme'),
	(3, 8, 'Conforme'),
	(3, 11, 'Conforme'),
	(4, 2, 'Conforme'),
	(4, 3, 'Conforme'),
	(4, 5, 'Conforme'),
	(5, 1, 'Conforme'),
	(5, 11, 'NaoConforme'),
	(6, 1, 'Conforme'),
	(6, 8, 'Conforme'),
	(6, 9, 'Conforme'),
	(7, 4, 'NaoConforme'),
	(7, 6, 'Conforme'),
	(8, 2, 'Conforme'),
	(8, 7, 'Conforme'),
	(9, 3, 'Conforme'),
	(9, 9, 'Conforme'),
	(9, 10, 'Conforme'),
	(10, 1, 'Conforme'),
	(10, 5, 'Conforme'),
	(10, 8, 'Conforme'),
	(11, 5, 'NaoConforme'),
	(11, 7, 'NaoConforme'),
	(12, 1, 'Conforme'),
	(12, 8, 'Conforme'),
	(13, 2, 'Conforme'),
	(13, 3, 'NaoConforme'),
	(14, 6, 'Conforme'),
	(14, 8, 'Conforme'),
	(15, 4, 'Conforme'),
	(15, 6, 'NaoConforme'),
	(16, 2, 'Conforme'),
	(16, 11, 'Conforme'),
	(17, 1, 'Conforme'),
	(17, 11, 'NaoConforme'),
	(18, 3, 'Conforme'),
	(18, 4, 'Conforme'),
	(19, 6, 'NaoConforme'),
	(19, 10, 'Conforme'),
	(20, 2, 'Conforme'),
	(20, 7, 'Conforme');

-- A despejar estrutura para tabela SGQNC.NaoConformidade
CREATE TABLE IF NOT EXISTS `NaoConformidade` (
  `idNaoConformidade` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` text NOT NULL,
  `dataAbertura` date NOT NULL,
  `estado` enum('Aberta','EmAnalise','Fechada') NOT NULL DEFAULT 'Aberta',
  `idResponsavel` int(11) NOT NULL,
  PRIMARY KEY (`idNaoConformidade`),
  KEY `fk_naoconformidade_responsavel` (`idResponsavel`),
  CONSTRAINT `fk_naoconformidade_responsavel` FOREIGN KEY (`idResponsavel`) REFERENCES `Responsavel` (`idResponsavel`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.NaoConformidade: ~20 rows (aproximadamente)
INSERT INTO `NaoConformidade` (`idNaoConformidade`, `descricao`, `dataAbertura`, `estado`, `idResponsavel`) VALUES
	(1, 'Dimensão fora de tolerância definida.', '2026-11-04', 'EmAnalise', 3),
	(2, 'Riscos visíveis na superfície de várias peças.', '2026-11-08', 'EmAnalise', 1),
	(3, 'Falha de enchimento numa zona da peça.', '2026-11-11', 'Fechada', 2),
	(4, 'Rebarbas na linha de junta do molde.', '2026-11-12', 'EmAnalise', 2),
	(5, 'Peso inferior ao limite estabelecido.', '2026-11-13', 'Aberta', 3),
	(6, 'Deformação detetada após arrefecimento.', '2026-11-14', 'EmAnalise', 1),
	(7, 'Presença de bolhas no interior da peça.', '2026-11-15', 'Aberta', 3),
	(8, 'Cor não uniforme entre peças do mesmo lote.', '2026-11-16', 'Fechada', 1),
	(9, 'Fissura junto ao ponto de encaixe.', '2026-11-17', 'EmAnalise', 2),
	(10, 'Marcas de queimadura.', '2026-11-18', 'Aberta', 1),
	(11, 'Furo fora da posição especificada.', '2026-11-19', 'EmAnalise', 2),
	(12, 'Superfície com imperfeições acentuadas.', '2026-11-20', 'Aberta', 3),
	(13, 'Encaixe com folga superior à permitida.', '2026-11-21', 'Fechada', 2),
	(14, 'Dimensão de comprimento acima do limite.', '2026-11-22', 'Aberta', 1),
	(15, 'Rebarbas detetadas em zonas de junta da peça.', '2026-11-23', 'EmAnalise', 3),
	(16, 'Peça com deformação na zona lateral.', '2026-11-24', 'Aberta', 2),
	(17, 'Porosidade visível na superfície.', '2026-11-25', 'EmAnalise', 1),
	(18, 'Variação de cor relativamente à amostra.', '2026-11-26', 'Fechada', 3),
	(19, 'Fissura identificada durante a inspeção final.', '2026-11-27', 'Aberta', 2),
	(20, 'Falha de enchimento numa extremidade.', '2026-11-28', 'EmAnalise', 1);

-- A despejar estrutura para tabela SGQNC.Responsavel
CREATE TABLE IF NOT EXISTS `Responsavel` (
  `idResponsavel` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `passwordHash` varchar(255) NOT NULL,
  PRIMARY KEY (`idResponsavel`),
  UNIQUE KEY `uq_responsavel_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A despejar dados para tabela SGQNC.Responsavel: ~3 rows (aproximadamente)
INSERT INTO `Responsavel` (`idResponsavel`, `nome`, `email`, `passwordHash`) VALUES
	(1, 'João Costa', 'joao.costa@sgqnc.pt', '9e915079317c8cbea3c6e98005a9c59a1150eb9a513c465f4c6e99d79ef702de'),
	(2, 'Maria Santos', 'maria.santos@sgqnc.pt', 'bddcc55a6e7860f4048b3d7cdbe5c6374b8dffa8f73636aed3ebb7552312b762'),
	(3, 'Pedro Costa', 'pedro.costa@sgqnc.pt', '893efd12f4090eb08549dc1e5513302dea90723350b2b354c27146721f2325f5');

-- A despejar estrutura para procedimento SGQNC.sp_AtribuirResponsavelAcao
DELIMITER //
CREATE PROCEDURE `sp_AtribuirResponsavelAcao`(
    IN p_idAcao INT,
    IN p_idResponsavel INT
)
BEGIN
    UPDATE AcaoCorretiva
    SET idResponsavel = p_idResponsavel
    WHERE idAcao = p_idAcao;
END//
DELIMITER ;

-- A despejar estrutura para procedimento SGQNC.sp_AtualizarEstadoNC
DELIMITER //
CREATE PROCEDURE `sp_AtualizarEstadoNC`(
    IN p_idNaoConformidade INT,
    IN p_novoEstado VARCHAR(30)
)
BEGIN
    UPDATE NaoConformidade
    SET estado = p_novoEstado
    WHERE idNaoConformidade = p_idNaoConformidade;
END//
DELIMITER ;

-- A despejar estrutura para procedimento SGQNC.sp_RegistarInspecao
DELIMITER //
CREATE PROCEDURE `sp_RegistarInspecao`(
    IN p_data DATE,
    IN p_descricao TEXT,
    IN p_resultado VARCHAR(30),
    IN p_idResponsavel INT,
    IN p_idArtigo INT
)
BEGIN
    INSERT INTO Inspecao (
        data,
        descricao,
        resultado,
        idResponsavel,
        idArtigo
    )
    VALUES (
        p_data,
        p_descricao,
        p_resultado,
        p_idResponsavel,
        p_idArtigo
    );

    SELECT LAST_INSERT_ID() AS idInspecao;
END//
DELIMITER ;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
