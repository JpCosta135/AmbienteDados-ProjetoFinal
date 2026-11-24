SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `sistema_laboratorio` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `sistema_laboratorio`;

-- =====================================================
-- 1. CRIAÇÃO DAS TABELAS (SEM FOREIGN KEYS)
-- =====================================================

CREATE TABLE IF NOT EXISTS `paciente` (
  `cpf` VARCHAR(20) NOT NULL,
  `nome` VARCHAR(45) NOT NULL,
  `data_nascimento` DATE NOT NULL,
  PRIMARY KEY (`cpf`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `convenio` (
  `id_convenio` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `limite_mensal` DECIMAL(10,2) NOT NULL,
  `regra_coparticipacao` VARCHAR(100) NOT NULL,
  `tabela_preco` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_convenio`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `especialidade` (
  `id_especialidade` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_especialidade`),
  UNIQUE INDEX `uq_especialidade_nome` (`nome` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `medico` (
  `crm` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `telefone` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`crm`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `biomedico` (
  `id_biomedico` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_biomedico`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `responsavel_tecnico` (
  `id_responsavel_tecnico` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `cargo` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_responsavel_tecnico`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `fornecedor` (
  `cnpj` VARCHAR(20) NOT NULL,
  `nome` VARCHAR(45) NOT NULL,
  `telefone` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`cnpj`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `reagente` (
  `id_reagente` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `quantidade` INT NOT NULL,
  `validade` DATE NOT NULL,
  PRIMARY KEY (`id_reagente`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `tipo_exame` (
  `id_tipo_exame` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `preparo_padrao` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_tipo_exame`),
  UNIQUE INDEX `uq_tipo_exame_nome` (`nome` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `laudo` (
  `id_laudo` INT NOT NULL AUTO_INCREMENT,
  `prazo` DATE NOT NULL,
  `resultado` VARCHAR(255) NULL,
  PRIMARY KEY (`id_laudo`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `coleta` (
  `id_coleta` INT NOT NULL AUTO_INCREMENT,
  `descricao` VARCHAR(45) NOT NULL,
  `entrega` DATETIME NOT NULL,
  `anexo` VARCHAR(255) NULL,
  `id_biomedico` INT NOT NULL,
  PRIMARY KEY (`id_coleta`),
  INDEX `idx_coleta_biomedico` (`id_biomedico` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `exame` (
  `id_exame` INT NOT NULL AUTO_INCREMENT,
  `id_laudo` INT NOT NULL,
  `id_reagente` INT NOT NULL,
  `id_tipo_exame` INT NOT NULL,
  `id_responsavel_tecnico` INT NOT NULL,
  `preco` DECIMAL(10,2) NOT NULL,
  `prazo` DATETIME NOT NULL,
  `preparo` VARCHAR(45) NOT NULL,
  `equipamento` VARCHAR(45) NOT NULL,
  `documento_anexado` VARCHAR(255) NULL,
  `data_exame` DATE NOT NULL,
  PRIMARY KEY (`id_exame`),
  INDEX `idx_exame_laudo` (`id_laudo` ASC),
  INDEX `idx_exame_reagente` (`id_reagente` ASC),
  INDEX `idx_exame_tipo_exame` (`id_tipo_exame` ASC),
  INDEX `idx_exame_responsavel_tecnico` (`id_responsavel_tecnico` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `solicitacao_exame` (
  `id_solicitacao_exame` INT NOT NULL AUTO_INCREMENT,
  `crm` INT NOT NULL,
  `cpf_paciente` VARCHAR(20) NOT NULL,
  `id_convenio` INT NULL,
  `descricao` VARCHAR(45) NOT NULL,
  `data_exame` DATE NOT NULL,
  PRIMARY KEY (`id_solicitacao_exame`),
  INDEX `idx_solicitacao_exame_medico` (`crm` ASC),
  INDEX `idx_solicitacao_exame_paciente` (`cpf_paciente` ASC),
  INDEX `idx_solicitacao_exame_convenio` (`id_convenio` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `paciente_convenio` (
  `cpf_paciente` VARCHAR(20) NOT NULL,
  `id_convenio` INT NOT NULL,
  PRIMARY KEY (`cpf_paciente`, `id_convenio`),
  INDEX `idx_paciente_convenio_convenio` (`id_convenio` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `medico_especialidade` (
  `crm` INT NOT NULL,
  `id_especialidade` INT NOT NULL,
  PRIMARY KEY (`crm`, `id_especialidade`),
  INDEX `idx_medico_especialidade_especialidade` (`id_especialidade` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `biomedico_especialidade` (
  `id_biomedico` INT NOT NULL,
  `id_especialidade` INT NOT NULL,
  PRIMARY KEY (`id_biomedico`, `id_especialidade`),
  INDEX `idx_biomedico_especialidade_especialidade` (`id_especialidade` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `coleta_exame` (
  `id_coleta` INT NOT NULL,
  `id_exame` INT NOT NULL,
  PRIMARY KEY (`id_coleta`, `id_exame`),
  INDEX `idx_coleta_exame_exame` (`id_exame` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `solicitacao_exame_item` (
  `id_solicitacao_exame` INT NOT NULL,
  `id_exame` INT NOT NULL,
  PRIMARY KEY (`id_solicitacao_exame`, `id_exame`),
  INDEX `idx_solicitacao_exame_item_exame` (`id_exame` ASC)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `fornecedor_reagente` (
  `cnpj` VARCHAR(20) NOT NULL,
  `id_reagente` INT NOT NULL,
  PRIMARY KEY (`cnpj`, `id_reagente`),
  INDEX `idx_fornecedor_reagente_reagente` (`id_reagente` ASC)
) ENGINE = InnoDB;

-- =====================================================
-- 2. CRIAÇÃO DAS FOREIGN KEYS
-- =====================================================

ALTER TABLE `coleta`
  ADD CONSTRAINT `fk_coleta_biomedico`
    FOREIGN KEY (`id_biomedico`) REFERENCES `biomedico` (`id_biomedico`)
    ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `exame`
  ADD CONSTRAINT `fk_exame_laudo`
    FOREIGN KEY (`id_laudo`) REFERENCES `laudo` (`id_laudo`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_exame_reagente`
    FOREIGN KEY (`id_reagente`) REFERENCES `reagente` (`id_reagente`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_exame_tipo_exame`
    FOREIGN KEY (`id_tipo_exame`) REFERENCES `tipo_exame` (`id_tipo_exame`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_exame_responsavel_tecnico`
    FOREIGN KEY (`id_responsavel_tecnico`) REFERENCES `responsavel_tecnico` (`id_responsavel_tecnico`)
    ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `solicitacao_exame`
  ADD CONSTRAINT `fk_solicitacao_exame_medico`
    FOREIGN KEY (`crm`) REFERENCES `medico` (`crm`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_solicitacao_exame_paciente`
    FOREIGN KEY (`cpf_paciente`) REFERENCES `paciente` (`cpf`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_solicitacao_exame_convenio`
    FOREIGN KEY (`id_convenio`) REFERENCES `convenio` (`id_convenio`)
    ON DELETE NO ACTION ON UPDATE NO ACTION;

ALTER TABLE `paciente_convenio`
  ADD CONSTRAINT `fk_paciente_convenio_paciente`
    FOREIGN KEY (`cpf_paciente`) REFERENCES `paciente` (`cpf`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_paciente_convenio_convenio`
    FOREIGN KEY (`id_convenio`) REFERENCES `convenio` (`id_convenio`)
    ON DELETE CASCADE ON UPDATE NO ACTION;

ALTER TABLE `medico_especialidade`
  ADD CONSTRAINT `fk_medico_especialidade_medico`
    FOREIGN KEY (`crm`) REFERENCES `medico` (`crm`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_medico_especialidade_especialidade`
    FOREIGN KEY (`id_especialidade`) REFERENCES `especialidade` (`id_especialidade`)
    ON DELETE CASCADE ON UPDATE NO ACTION;

ALTER TABLE `biomedico_especialidade`
  ADD CONSTRAINT `fk_biomedico_especialidade_biomedico`
    FOREIGN KEY (`id_biomedico`) REFERENCES `biomedico` (`id_biomedico`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_biomedico_especialidade_especialidade`
    FOREIGN KEY (`id_especialidade`) REFERENCES `especialidade` (`id_especialidade`)
    ON DELETE CASCADE ON UPDATE NO ACTION;

ALTER TABLE `coleta_exame`
  ADD CONSTRAINT `fk_coleta_exame_coleta`
    FOREIGN KEY (`id_coleta`) REFERENCES `coleta` (`id_coleta`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_coleta_exame_exame`
    FOREIGN KEY (`id_exame`) REFERENCES `exame` (`id_exame`)
    ON DELETE CASCADE ON UPDATE NO ACTION;

ALTER TABLE `solicitacao_exame_item`
  ADD CONSTRAINT `fk_solicitacao_exame_item_solicitacao`
    FOREIGN KEY (`id_solicitacao_exame`) REFERENCES `solicitacao_exame` (`id_solicitacao_exame`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_solicitacao_exame_item_exame`
    FOREIGN KEY (`id_exame`) REFERENCES `exame` (`id_exame`)
    ON DELETE CASCADE ON UPDATE NO ACTION;

ALTER TABLE `fornecedor_reagente`
  ADD CONSTRAINT `fk_fornecedor_reagente_fornecedor`
    FOREIGN KEY (`cnpj`) REFERENCES `fornecedor` (`cnpj`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_fornecedor_reagente_reagente`
    FOREIGN KEY (`id_reagente`) REFERENCES `reagente` (`id_reagente`)
    ON DELETE CASCADE ON UPDATE NO ACTION;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;