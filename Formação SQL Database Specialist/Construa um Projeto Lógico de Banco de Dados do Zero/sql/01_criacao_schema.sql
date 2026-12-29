-- MySQL 8.0.16 ou superior. Execute uma única vez, com parada ao primeiro erro.
CREATE DATABASE oficina_mecanica CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs;
USE oficina_mecanica;
SET NAMES utf8mb4;

-- Um solicitante
CREATE TABLE cliente (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    PRIMARY KEY (id_cliente),
    CONSTRAINT ck_cliente_nome CHECK (CHAR_LENGTH(TRIM(nome)) > 0)
) ENGINE=InnoDB;

-- Um veículo
CREATE TABLE veiculo (
    id_veiculo INT NOT NULL AUTO_INCREMENT,
    placa VARCHAR(7) NOT NULL,
    modelo VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_veiculo),
    CONSTRAINT uq_veiculo_placa UNIQUE (placa),
    CONSTRAINT ck_veiculo_modelo CHECK (CHAR_LENGTH(TRIM(modelo)) > 0),
    CONSTRAINT ck_veiculo_placa CHECK (CHAR_LENGTH(placa) = 7 AND REGEXP_LIKE(placa, '^[A-Z]{3}[0-9][A-Z0-9][0-9]{2}$', 'c'))
) ENGINE=InnoDB;

-- Um profissional
CREATE TABLE mecanico (
    id_mecanico INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    endereco VARCHAR(180) NOT NULL,
    especialidade VARCHAR(60) NOT NULL,
    PRIMARY KEY (id_mecanico),
    CONSTRAINT ck_mecanico_nome CHECK (CHAR_LENGTH(TRIM(nome)) > 0),
    CONSTRAINT ck_mecanico_endereco CHECK (CHAR_LENGTH(TRIM(endereco)) > 0),
    CONSTRAINT ck_mecanico_especialidade CHECK (CHAR_LENGTH(TRIM(especialidade)) > 0)
) ENGINE=InnoDB;

-- Uma equipe
CREATE TABLE equipe (
    id_equipe INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    PRIMARY KEY (id_equipe),
    CONSTRAINT uq_equipe_nome UNIQUE (nome),
    CONSTRAINT ck_equipe_nome CHECK (CHAR_LENGTH(TRIM(nome)) > 0)
) ENGINE=InnoDB;

-- Uma participação atual de um profissional em uma equipe
CREATE TABLE equipe_mecanico (
    id_equipe INT NOT NULL,
    id_mecanico INT NOT NULL,
    PRIMARY KEY (id_equipe, id_mecanico),
    CONSTRAINT fk_equipe_mecanico_equipe FOREIGN KEY (id_equipe)
        REFERENCES equipe (id_equipe) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_equipe_mecanico_mecanico FOREIGN KEY (id_mecanico)
        REFERENCES mecanico (id_mecanico) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Uma tarifa de trabalho compartilhável
CREATE TABLE referencia_mao_obra (
    id_referencia INT NOT NULL AUTO_INCREMENT,
    valor DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_referencia),
    CONSTRAINT ck_referencia_mao_obra_valor CHECK (valor >= 0)
) ENGINE=InnoDB;

-- Uma atividade do catálogo
CREATE TABLE servico (
    id_servico INT NOT NULL AUTO_INCREMENT,
    descricao VARCHAR(120) NOT NULL,
    tipo VARCHAR(10) NOT NULL,
    id_referencia INT NOT NULL,
    PRIMARY KEY (id_servico),
    CONSTRAINT fk_servico_referencia_mao_obra FOREIGN KEY (id_referencia)
        REFERENCES referencia_mao_obra (id_referencia) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_servico_descricao CHECK (CHAR_LENGTH(TRIM(descricao)) > 0),
    CONSTRAINT ck_servico_tipo CHECK (tipo IN ('CONSERTO','REVISAO'))
) ENGINE=InnoDB;

-- Um componente do catálogo
CREATE TABLE peca (
    id_peca INT NOT NULL AUTO_INCREMENT,
    descricao VARCHAR(120) NOT NULL,
    unidade VARCHAR(3) NOT NULL,
    preco DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (id_peca),
    CONSTRAINT ck_peca_descricao CHECK (CHAR_LENGTH(TRIM(descricao)) > 0),
    CONSTRAINT ck_peca_unidade CHECK (unidade IN ('UN','KIT','L')),
    CONSTRAINT ck_peca_preco CHECK (preco >= 0)
) ENGINE=InnoDB;

-- Uma visita de um veículo com solicitante e equipe determinados
CREATE TABLE ordem_servico (
    numero_os INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_veiculo INT NOT NULL,
    id_equipe INT NOT NULL,
    emitida_em DATETIME NOT NULL,
    conclusao_prevista DATETIME NOT NULL,
    entrega_prevista DATETIME NOT NULL,
    situacao VARCHAR(24) NOT NULL DEFAULT 'EM_AVALIACAO',
    decisao VARCHAR(10) NULL,
    decidido_em DATETIME NULL,
    iniciado_em DATETIME NULL,
    concluido_em DATETIME NULL,
    entregue_em DATETIME NULL,
    PRIMARY KEY (numero_os),
    INDEX ix_ordem_servico_id_veiculo_emitida_em (id_veiculo, emitida_em),
    INDEX ix_ordem_servico_situacao_concluido_em (situacao, concluido_em),
    CONSTRAINT fk_ordem_servico_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_ordem_servico_veiculo FOREIGN KEY (id_veiculo)
        REFERENCES veiculo (id_veiculo) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_ordem_servico_equipe FOREIGN KEY (id_equipe)
        REFERENCES equipe (id_equipe) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_ordem_servico_prazos CHECK (emitida_em <= conclusao_prevista AND conclusao_prevista <= entrega_prevista),
    CONSTRAINT ck_ordem_servico_situacao CHECK (situacao IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO','AUTORIZADA','EM_EXECUCAO','CONCLUIDA','ENTREGUE','CANCELADA')),
    CONSTRAINT ck_ordem_servico_decisao CHECK ((decisao IS NULL AND decidido_em IS NULL)
        OR (decisao IS NOT NULL AND decisao IN ('AUTORIZADA','RECUSADA')
            AND decidido_em IS NOT NULL AND decidido_em >= emitida_em)),
    CONSTRAINT ck_ordem_servico_resposta CHECK ((situacao IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO') AND decisao IS NULL)
        OR (situacao IN ('AUTORIZADA','EM_EXECUCAO','CONCLUIDA','ENTREGUE')
            AND decisao IS NOT NULL AND decisao = 'AUTORIZADA')
        OR situacao = 'CANCELADA'),
    CONSTRAINT ck_ordem_servico_inicio CHECK ((situacao IN ('EM_EXECUCAO','CONCLUIDA','ENTREGUE')
            AND iniciado_em IS NOT NULL AND iniciado_em > decidido_em)
        OR (situacao NOT IN ('EM_EXECUCAO','CONCLUIDA','ENTREGUE') AND iniciado_em IS NULL)),
    CONSTRAINT ck_ordem_servico_conclusao CHECK ((situacao IN ('CONCLUIDA','ENTREGUE') AND concluido_em IS NOT NULL AND concluido_em >= iniciado_em)
        OR (situacao NOT IN ('CONCLUIDA','ENTREGUE') AND concluido_em IS NULL)),
    CONSTRAINT ck_ordem_servico_entrega CHECK ((situacao = 'ENTREGUE' AND entregue_em IS NOT NULL AND entregue_em >= concluido_em)
        OR (situacao <> 'ENTREGUE' AND entregue_em IS NULL))
) ENGINE=InnoDB;

-- Um par os e atividade
CREATE TABLE item_servico (
    numero_os INT NOT NULL,
    id_servico INT NOT NULL,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (numero_os, id_servico),
    CONSTRAINT fk_item_servico_ordem_servico FOREIGN KEY (numero_os)
        REFERENCES ordem_servico (numero_os) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_item_servico_servico FOREIGN KEY (id_servico)
        REFERENCES servico (id_servico) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_item_servico_quantidade CHECK (quantidade > 0),
    CONSTRAINT ck_item_servico_valor CHECK (valor_unitario >= 0)
) ENGINE=InnoDB;

-- Um par os e componente
CREATE TABLE item_peca (
    numero_os INT NOT NULL,
    id_peca INT NOT NULL,
    quantidade DECIMAL(10,3) NOT NULL,
    valor_unitario DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (numero_os, id_peca),
    CONSTRAINT fk_item_peca_ordem_servico FOREIGN KEY (numero_os)
        REFERENCES ordem_servico (numero_os) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_item_peca_peca FOREIGN KEY (id_peca)
        REFERENCES peca (id_peca) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_item_peca_quantidade CHECK (quantidade > 0),
    CONSTRAINT ck_item_peca_valor CHECK (valor_unitario >= 0)
) ENGINE=InnoDB;

-- O ciclo compara estados consecutivos, o que CHECK não consegue fazer.
DELIMITER $$
CREATE TRIGGER os_abertura BEFORE INSERT ON ordem_servico
FOR EACH ROW
BEGIN
    IF NEW.situacao <> 'EM_AVALIACAO' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_ESTADO_INICIAL';
    END IF;
    IF EXISTS (SELECT 1 FROM equipe WHERE id_equipe = NEW.id_equipe)
       AND NOT EXISTS (SELECT 1 FROM equipe_mecanico WHERE id_equipe = NEW.id_equipe) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'EQUIPE_SEM_MEMBRO';
    END IF;
END$$

CREATE TRIGGER os_fluxo BEFORE UPDATE ON ordem_servico
FOR EACH ROW
BEGIN
    IF NEW.numero_os <> OLD.numero_os OR NEW.id_cliente <> OLD.id_cliente
       OR NEW.id_veiculo <> OLD.id_veiculo OR NEW.id_equipe <> OLD.id_equipe
       OR NEW.emitida_em <> OLD.emitida_em OR NEW.conclusao_prevista <> OLD.conclusao_prevista
       OR NEW.entrega_prevista <> OLD.entrega_prevista THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_IDENTIDADE_FIXA';
    END IF;
    IF (OLD.decisao IS NOT NULL AND (NOT (NEW.decisao <=> OLD.decisao)
        OR NOT (NEW.decidido_em <=> OLD.decidido_em)))
       OR (OLD.iniciado_em IS NOT NULL AND NOT (NEW.iniciado_em <=> OLD.iniciado_em))
       OR (OLD.concluido_em IS NOT NULL AND NOT (NEW.concluido_em <=> OLD.concluido_em))
       OR (OLD.entregue_em IS NOT NULL AND NOT (NEW.entregue_em <=> OLD.entregue_em)) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_HISTORICO_FIXO';
    END IF;
    IF NOT (
        (OLD.situacao = 'EM_AVALIACAO' AND NEW.situacao IN ('AGUARDANDO_AUTORIZACAO','CANCELADA'))
        OR (OLD.situacao = 'AGUARDANDO_AUTORIZACAO' AND NEW.situacao IN ('AUTORIZADA','CANCELADA'))
        OR (OLD.situacao = 'AUTORIZADA' AND NEW.situacao IN ('EM_EXECUCAO','CANCELADA'))
        OR (OLD.situacao = 'EM_EXECUCAO' AND NEW.situacao = 'CONCLUIDA')
        OR (OLD.situacao = 'CONCLUIDA' AND NEW.situacao = 'ENTREGUE')
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_TRANSICAO_INVALIDA';
    END IF;
    IF NEW.situacao = 'CANCELADA' AND OLD.decisao IS NULL AND NEW.decisao IS NOT NULL
       AND (OLD.situacao <> 'AGUARDANDO_AUTORIZACAO' OR NEW.decisao <> 'RECUSADA') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_RESPOSTA_INVALIDA';
    END IF;
    IF OLD.situacao = 'EM_AVALIACAO' AND NOT EXISTS (
        SELECT 1 FROM item_servico WHERE numero_os = OLD.numero_os FOR SHARE
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_SEM_SERVICO';
    END IF;
END$$

-- Identidade declarada pelo chamador. A aplicação autentica o solicitante.
CREATE PROCEDURE registrar_decisao(
    IN p_os INT, IN p_cliente INT, IN p_resposta VARCHAR(20), IN p_instante DATETIME
)
BEGIN
    IF p_resposta IS NULL OR p_resposta NOT IN ('AUTORIZADA','RECUSADA') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'RESPOSTA_INVALIDA';
    END IF;
    UPDATE ordem_servico
    SET decisao = p_resposta, decidido_em = p_instante,
        situacao = IF(p_resposta = 'AUTORIZADA','AUTORIZADA','CANCELADA')
    WHERE numero_os = p_os AND id_cliente = p_cliente AND situacao = 'AGUARDANDO_AUTORIZACAO';
    IF ROW_COUNT() <> 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'SOLICITANTE_OU_ETAPA_INVALIDA';
    END IF;
END$$

-- Um preço deve coincidir com a referência no momento da inclusão.
CREATE TRIGGER validar_servico BEFORE INSERT ON item_servico
FOR EACH ROW
BEGIN
    DECLARE etapa VARCHAR(24);
    DECLARE tarifa DECIMAL(12,2);
    SELECT situacao INTO etapa FROM ordem_servico WHERE numero_os = NEW.numero_os FOR UPDATE;
    IF etapa <> 'EM_AVALIACAO' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORCAMENTO_FECHADO';
    END IF;
    SELECT r.valor INTO tarifa FROM servico AS s
    JOIN referencia_mao_obra AS r ON r.id_referencia = s.id_referencia
    WHERE s.id_servico = NEW.id_servico FOR SHARE;
    IF NEW.valor_unitario >= 0 AND NEW.valor_unitario <> tarifa THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'TARIFA_DIVERGENTE';
    END IF;
END$$

CREATE TRIGGER validar_peca BEFORE INSERT ON item_peca
FOR EACH ROW
BEGIN
    DECLARE etapa VARCHAR(24);
    DECLARE atual DECIMAL(12,2);
    DECLARE medida VARCHAR(3);
    SELECT situacao INTO etapa FROM ordem_servico WHERE numero_os = NEW.numero_os FOR UPDATE;
    IF etapa <> 'EM_AVALIACAO' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORCAMENTO_FECHADO';
    END IF;
    SELECT preco, unidade INTO atual, medida FROM peca WHERE id_peca = NEW.id_peca FOR SHARE;
    IF NEW.valor_unitario >= 0 AND NEW.valor_unitario <> atual THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PRECO_DIVERGENTE';
    END IF;
    IF medida <> 'L' AND NEW.quantidade <> FLOOR(NEW.quantidade) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'UNIDADE_INDIVISIVEL';
    END IF;
END$$

-- Fechar um orçamento e editar os itens disputam o bloqueio da mesma OS.
CREATE TRIGGER alterar_item_servico BEFORE UPDATE ON item_servico
FOR EACH ROW
BEGIN
    DECLARE etapa VARCHAR(24);
    SELECT situacao INTO etapa FROM ordem_servico WHERE numero_os = OLD.numero_os FOR UPDATE;
    IF etapa <> 'EM_AVALIACAO' OR NEW.numero_os <> OLD.numero_os
       OR NEW.id_servico <> OLD.id_servico OR NEW.valor_unitario <> OLD.valor_unitario THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ITEM_PROTEGIDO';
    END IF;
END$$

CREATE TRIGGER proteger_item_servico BEFORE DELETE ON item_servico
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ITEM_PROTEGIDO'$$

CREATE TRIGGER alterar_item_peca BEFORE UPDATE ON item_peca
FOR EACH ROW
BEGIN
    DECLARE etapa VARCHAR(24);
    SELECT situacao INTO etapa FROM ordem_servico WHERE numero_os = OLD.numero_os FOR UPDATE;
    IF etapa <> 'EM_AVALIACAO' OR NEW.numero_os <> OLD.numero_os
       OR NEW.id_peca <> OLD.id_peca OR NEW.valor_unitario <> OLD.valor_unitario THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ITEM_PROTEGIDO';
    END IF;
    IF NEW.quantidade <> FLOOR(NEW.quantidade)
       AND (SELECT unidade FROM peca WHERE id_peca = OLD.id_peca) <> 'L' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'UNIDADE_INDIVISIVEL';
    END IF;
END$$

CREATE TRIGGER proteger_item_peca BEFORE DELETE ON item_peca
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ITEM_PROTEGIDO'$$

CREATE TRIGGER os_proteger BEFORE DELETE ON ordem_servico
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OS_PROTEGIDA'$$

CREATE TRIGGER peca_unidade BEFORE UPDATE ON peca
FOR EACH ROW
BEGIN
    IF NEW.unidade <> OLD.unidade THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'UNIDADE_FIXA';
    END IF;
END$$

-- Esta rotina é dona da transação. Não chamar dentro de outra transação.
CREATE PROCEDURE abrir_os(
    IN p_cliente INT, IN p_veiculo INT, IN p_equipe INT, IN p_emissao DATETIME,
    IN p_prazo DATETIME, IN p_devolucao DATETIME, IN p_servico INT, IN p_qtd INT,
    OUT p_numero INT
)
BEGIN
    DECLARE preco_atual DECIMAL(12,2);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    SELECT r.valor INTO preco_atual
    FROM servico AS s JOIN referencia_mao_obra AS r ON r.id_referencia = s.id_referencia
    WHERE s.id_servico = p_servico FOR SHARE;
    IF preco_atual IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'SERVICO_NAO_CADASTRADO';
    END IF;
    INSERT INTO ordem_servico
        (id_cliente, id_veiculo, id_equipe, emitida_em, conclusao_prevista, entrega_prevista)
    VALUES (p_cliente, p_veiculo, p_equipe, p_emissao, p_prazo, p_devolucao);
    SET p_numero = LAST_INSERT_ID();
    INSERT INTO item_servico VALUES (p_numero, p_servico, p_qtd, preco_atual);
    COMMIT;
END$$
DELIMITER ;

-- Cada lado produz no máximo uma linha por OS antes dos JOINs.
CREATE VIEW vw_valores_os AS
SELECT o.numero_os, COALESCE(s.valor, 0.00) AS valor_servicos,
       COALESCE(p.valor, 0.00) AS valor_pecas,
       COALESCE(s.valor, 0.00) + COALESCE(p.valor, 0.00) AS valor_total
FROM ordem_servico AS o
LEFT JOIN (
    SELECT numero_os, SUM(ROUND(quantidade * valor_unitario, 2)) AS valor
    FROM item_servico GROUP BY numero_os
) AS s ON s.numero_os = o.numero_os
LEFT JOIN (
    SELECT numero_os, SUM(ROUND(quantidade * valor_unitario, 2)) AS valor
    FROM item_peca GROUP BY numero_os
) AS p ON p.numero_os = o.numero_os;
