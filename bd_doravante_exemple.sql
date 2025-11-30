-- --------------------------------------------------------
-- Servidor:                     192.168.218.86
-- Versão do servidor:           8.0.44 - MySQL Community Server - GPL
-- OS do Servidor:               Linux
-- HeidiSQL Versão:              12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Copiando estrutura do banco de dados para doravante_db
CREATE DATABASE IF NOT EXISTS `doravante_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `doravante_db`;

-- Copiando estrutura para tabela doravante_db.cidadaos
CREATE TABLE IF NOT EXISTS `cidadaos` (
  `id_cidadao` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `saldo_criptivant` decimal(15,2) NOT NULL DEFAULT '0.00',
  `distrito_atuacao` int DEFAULT NULL,
  `data_criacao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_cidadao`),
  KEY `idx_saldo_cidadao` (`saldo_criptivant`),
  KEY `fk_cidadao_distrito` (`distrito_atuacao`),
  CONSTRAINT `fk_cidadao_distrito` FOREIGN KEY (`distrito_atuacao`) REFERENCES `distritos` (`id_distrito`),
  CONSTRAINT `cidadaos_chk_1` CHECK ((`saldo_criptivant` >= 0.00))
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela doravante_db.cidadaos: ~8 rows (aproximadamente)
INSERT INTO `cidadaos` (`id_cidadao`, `nome`, `saldo_criptivant`, `distrito_atuacao`, `data_criacao`) VALUES
	(101, 'Webert Mendes (Líder E&S)', 50667.00, 1, '2025-11-25 22:11:44'),
	(102, 'Ana Luiza (Líder Finanças)', 44332.00, 2, '2025-11-25 22:11:44'),
	(103, 'Gabriel Silva (Líder Gov.)', 55001.00, 3, '2025-11-25 22:11:44'),
	(104, 'Hiago Luiz (Líder Infra)', 42000.00, 4, '2025-11-25 22:11:44'),
	(105, 'Lídia Celeste (Líder Social)', 48000.00, 5, '2025-11-25 22:11:44'),
	(106, 'Cidadão Comum A', 15000.00, 1, '2025-11-25 22:11:44'),
	(107, 'Cidadão Comum B', 20000.00, 3, '2025-11-25 22:11:44'),
	(108, 'Novo Cidadão Teste', 5000.00, 2, '2025-11-25 22:11:44');

-- Copiando estrutura para tabela doravante_db.dados_energeticos
CREATE TABLE IF NOT EXISTS `dados_energeticos` (
  `id_leitura` int NOT NULL AUTO_INCREMENT,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `kwh_gerados_total` decimal(10,4) NOT NULL,
  `kwh_consumidos_total` decimal(10,4) NOT NULL,
  `reserva_bateria_atual` decimal(10,4) NOT NULL,
  `taxa_eficiencia_atual` decimal(5,4) GENERATED ALWAYS AS ((`kwh_gerados_total` / `kwh_consumidos_total`)) STORED,
  PRIMARY KEY (`id_leitura`),
  KEY `idx_dados_energeticos_data_hora` (`data_hora`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela doravante_db.dados_energeticos: ~3 rows (aproximadamente)
INSERT INTO `dados_energeticos` (`id_leitura`, `data_hora`, `kwh_gerados_total`, `kwh_consumidos_total`, `reserva_bateria_atual`) VALUES
	(1, '2025-11-25 20:11:44', 1500.0000, 1200.0000, 850.0000),
	(2, '2025-11-25 21:11:44', 1000.0000, 1100.0000, 800.0000),
	(3, '2025-11-25 22:11:44', 2500.0000, 2000.0000, 950.0000);

-- Copiando estrutura para tabela doravante_db.distritos
CREATE TABLE IF NOT EXISTS `distritos` (
  `id_distrito` int NOT NULL AUTO_INCREMENT,
  `nome_distrito` varchar(50) NOT NULL,
  `id_lider_atual` int DEFAULT NULL,
  `nivel_evolucao` smallint NOT NULL DEFAULT '1',
  `taxa_imposto_atual` decimal(4,2) NOT NULL DEFAULT '10.00',
  `fundo_inicial` decimal(15,2) NOT NULL DEFAULT '1000000.00',
  PRIMARY KEY (`id_distrito`),
  UNIQUE KEY `nome_distrito` (`nome_distrito`),
  KEY `idx_lider_atual` (`id_lider_atual`),
  CONSTRAINT `fk_distrito_lider_atual` FOREIGN KEY (`id_lider_atual`) REFERENCES `cidadaos` (`id_cidadao`),
  CONSTRAINT `distritos_chk_1` CHECK ((`nivel_evolucao` between 1 and 5)),
  CONSTRAINT `distritos_chk_2` CHECK ((`taxa_imposto_atual` >= 0.00))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela doravante_db.distritos: ~5 rows (aproximadamente)
INSERT INTO `distritos` (`id_distrito`, `nome_distrito`, `id_lider_atual`, `nivel_evolucao`, `taxa_imposto_atual`, `fundo_inicial`) VALUES
	(1, 'Distrito de Energia e Sustentabilidade', 101, 2, 8.50, 1000000.00),
	(2, 'Distrito de Finanças e CRIPTIVANT', 102, 1, 10.00, 1000000.00),
	(3, 'Distrito de Governança e Justiça', 103, 3, 5.00, 1000000.00),
	(4, 'Distrito de Infraestrutura Inteligente', 104, 1, 20.00, 1000000.00),
	(5, 'Distrito Social e Bem-Estar', 105, 2, 9.50, 1000000.00);

-- Copiando estrutura para tabela doravante_db.historico_lideranca
CREATE TABLE IF NOT EXISTS `historico_lideranca` (
  `id_registro` int NOT NULL AUTO_INCREMENT,
  `id_distrito` int NOT NULL,
  `id_lider` int NOT NULL,
  `data_inicio` datetime NOT NULL,
  `data_fim` datetime DEFAULT NULL,
  `motivo_saida` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_registro`),
  KEY `id_lider` (`id_lider`),
  KEY `idx_hist_lideranca_distrito_data` (`id_distrito`,`data_inicio`),
  CONSTRAINT `historico_lideranca_ibfk_1` FOREIGN KEY (`id_distrito`) REFERENCES `distritos` (`id_distrito`),
  CONSTRAINT `historico_lideranca_ibfk_2` FOREIGN KEY (`id_lider`) REFERENCES `cidadaos` (`id_cidadao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela doravante_db.historico_lideranca: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela doravante_db.kpis_metricas
CREATE TABLE IF NOT EXISTS `kpis_metricas` (
  `id_kpi_registro` int NOT NULL AUTO_INCREMENT,
  `id_distrito` int NOT NULL,
  `nome_kpi` varchar(100) NOT NULL,
  `data_ciclo` date NOT NULL,
  `valor_atual` decimal(10,4) NOT NULL,
  `meta_ciclo` decimal(10,4) NOT NULL,
  `status_batalha` enum('VERDE','VERMELHO') NOT NULL,
  PRIMARY KEY (`id_kpi_registro`),
  UNIQUE KEY `uk_kpi_distrito_data` (`id_distrito`,`nome_kpi`,`data_ciclo`),
  CONSTRAINT `kpis_metricas_ibfk_1` FOREIGN KEY (`id_distrito`) REFERENCES `distritos` (`id_distrito`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela doravante_db.kpis_metricas: ~10 rows (aproximadamente)
INSERT INTO `kpis_metricas` (`id_kpi_registro`, `id_distrito`, `nome_kpi`, `data_ciclo`, `valor_atual`, `meta_ciclo`, `status_batalha`) VALUES
	(1, 1, 'Índice de Excelência Distrital', '2025-11-25', 0.9500, 1.0000, 'VERMELHO'),
	(2, 2, 'Índice de Excelência Distrital', '2025-11-25', 1.0500, 1.0000, 'VERDE'),
	(3, 3, 'Índice de Excelência Distrital', '2025-11-25', 0.7000, 1.0000, 'VERMELHO'),
	(4, 4, 'Índice de Excelência Distrital', '2025-11-25', 1.1000, 1.0000, 'VERDE'),
	(5, 5, 'Índice de Excelência Distrital', '2025-11-25', 0.8500, 1.0000, 'VERMELHO'),
	(6, 1, 'Índice de Satisfação Social', '2025-11-25', 8.5000, 8.0000, 'VERDE'),
	(7, 2, 'Índice de Satisfação Social', '2025-11-25', 7.2000, 8.0000, 'VERMELHO'),
	(8, 3, 'Índice de Satisfação Social', '2025-11-25', 9.1000, 8.0000, 'VERDE'),
	(9, 4, 'Índice de Satisfação Social', '2025-11-25', 7.9000, 8.0000, 'VERMELHO'),
	(10, 5, 'Índice de Satisfação Social', '2025-11-25', 8.8000, 8.0000, 'VERDE');

-- Copiando estrutura para tabela doravante_db.transacoes_criptivant
CREATE TABLE IF NOT EXISTS `transacoes_criptivant` (
  `id_transacao` char(36) NOT NULL,
  `id_cidadao_origem` int DEFAULT NULL,
  `id_cidadao_destino` int NOT NULL,
  `valor` decimal(15,2) NOT NULL,
  `data_hora` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tipo_transacao` enum('SALARIO','INVESTIMENTO','TRANSFERENCIA','IMPOSTO') NOT NULL,
  PRIMARY KEY (`id_transacao`),
  KEY `id_cidadao_origem` (`id_cidadao_origem`),
  KEY `idx_transacao_destino` (`id_cidadao_destino`),
  KEY `idx_transacao_tipo_data` (`tipo_transacao`,`data_hora`),
  CONSTRAINT `transacoes_criptivant_ibfk_1` FOREIGN KEY (`id_cidadao_origem`) REFERENCES `cidadaos` (`id_cidadao`),
  CONSTRAINT `transacoes_criptivant_ibfk_2` FOREIGN KEY (`id_cidadao_destino`) REFERENCES `cidadaos` (`id_cidadao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela doravante_db.transacoes_criptivant: ~7 rows (aproximadamente)
INSERT INTO `transacoes_criptivant` (`id_transacao`, `id_cidadao_origem`, `id_cidadao_destino`, `valor`, `data_hora`, `tipo_transacao`) VALUES
	('2c648fc7-ca51-11f0-846e-8e8b093fbca0', 102, 101, 666.00, '2025-11-25 22:21:35', 'TRANSFERENCIA'),
	('2c649302-ca51-11f0-846e-8e8b093fbca0', 103, 107, 1.00, '2025-11-25 22:31:25', 'TRANSFERENCIA'),
	('2c6493af-ca51-11f0-846e-8e8b093fbca0', NULL, 101, 10000.00, '2025-11-25 22:11:44', 'SALARIO'),
	('2c649417-ca51-11f0-846e-8e8b093fbca0', 104, 105, 5000.00, '2025-11-25 22:11:44', 'INVESTIMENTO'),
	('2c649474-ca51-11f0-846e-8e8b093fbca0', 102, 106, 1.00, '2025-11-25 22:19:30', 'TRANSFERENCIA'),
	('2c6494c6-ca51-11f0-846e-8e8b093fbca0', NULL, 108, 5000.00, '2025-11-25 22:35:00', 'SALARIO'),
	('2c64951b-ca51-11f0-846e-8e8b093fbca0', 107, 101, 500.00, '2025-11-25 22:40:00', 'TRANSFERENCIA');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
