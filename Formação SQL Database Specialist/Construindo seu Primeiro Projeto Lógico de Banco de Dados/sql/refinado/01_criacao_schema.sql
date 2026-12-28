-- Executar em sessão nova, com interrupção no primeiro erro.
-- A criação falha se o nome já estiver em uso. Não há limpeza de bancos.
CREATE DATABASE ecommerce_refinado CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs;
USE ecommerce_refinado;
SET NAMES utf8mb4;

-- Uma conta
CREATE TABLE cliente (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    tipo VARCHAR(2) NOT NULL,
    cpf VARCHAR(11) NULL,
    cnpj VARCHAR(14) NULL,
    endereco VARCHAR(200) NOT NULL,
    PRIMARY KEY (id_cliente),
    CONSTRAINT uq_cliente_cpf UNIQUE (cpf),
    CONSTRAINT uq_cliente_cnpj UNIQUE (cnpj),
    CONSTRAINT ck_cliente_nome CHECK (CHAR_LENGTH(TRIM(nome)) > 0),
    CONSTRAINT ck_cliente_cpf CHECK (CHAR_LENGTH(cpf) = 11 AND REGEXP_LIKE(cpf, '^[0-9]{11}$', 'c')),
    CONSTRAINT ck_cliente_cnpj CHECK (CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c')),
    CONSTRAINT ck_cliente_exclusao CHECK ((tipo = 'PF' AND cpf IS NOT NULL AND cnpj IS NULL) OR (tipo = 'PJ' AND cpf IS NULL AND cnpj IS NOT NULL))
) ENGINE=InnoDB;

-- Um sku
CREATE TABLE produto (
    id_produto INT NOT NULL AUTO_INCREMENT,
    sku VARCHAR(30) NOT NULL,
    descricao VARCHAR(120) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    preco DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (id_produto),
    CONSTRAINT uq_produto_sku UNIQUE (sku),
    CONSTRAINT ck_produto_preco CHECK (preco >= 0),
    CONSTRAINT ck_produto_sku CHECK (CHAR_LENGTH(TRIM(sku)) > 0)
) ENGINE=InnoDB;

-- Uma empresa no papel de vendedor
CREATE TABLE vendedor (
    id_vendedor INT NOT NULL AUTO_INCREMENT,
    cnpj VARCHAR(14) NOT NULL,
    razao_social VARCHAR(120) NOT NULL,
    localidade VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_vendedor),
    CONSTRAINT uq_vendedor_cnpj UNIQUE (cnpj),
    CONSTRAINT ck_vendedor_cnpj CHECK (CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c'))
) ENGINE=InnoDB;

-- Uma empresa no papel de fornecedor
CREATE TABLE fornecedor (
    id_fornecedor INT NOT NULL AUTO_INCREMENT,
    cnpj VARCHAR(14) NOT NULL,
    razao_social VARCHAR(120) NOT NULL,
    localidade VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_fornecedor),
    CONSTRAINT uq_fornecedor_cnpj UNIQUE (cnpj),
    CONSTRAINT ck_fornecedor_cnpj CHECK (CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c'))
) ENGINE=InnoDB;

-- Um local físico
CREATE TABLE estoque (
    id_estoque INT NOT NULL AUTO_INCREMENT,
    localidade VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_estoque),
    CONSTRAINT uq_estoque_localidade UNIQUE (localidade)
) ENGINE=InnoDB;

-- Um vínculo de fornecimento
CREATE TABLE produto_fornecedor (
    id_produto INT NOT NULL,
    id_fornecedor INT NOT NULL,
    PRIMARY KEY (id_produto, id_fornecedor),
    CONSTRAINT fk_produto_fornecedor_produto FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_produto_fornecedor_fornecedor FOREIGN KEY (id_fornecedor)
        REFERENCES fornecedor (id_fornecedor) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

-- Um produto por unidade
CREATE TABLE produto_estoque (
    id_produto INT NOT NULL,
    id_estoque INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_produto, id_estoque),
    CONSTRAINT fk_produto_estoque_produto FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_produto_estoque_estoque FOREIGN KEY (id_estoque)
        REFERENCES estoque (id_estoque) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_produto_estoque_qtd CHECK (quantidade >= 0)
) ENGINE=InnoDB;

-- Um anúncio por produto e vendedor
CREATE TABLE oferta (
    id_produto INT NOT NULL,
    id_vendedor INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    preco_atual DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (id_produto, id_vendedor),
    CONSTRAINT fk_oferta_produto FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_oferta_vendedor FOREIGN KEY (id_vendedor)
        REFERENCES vendedor (id_vendedor) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_oferta_qtd CHECK (quantidade >= 0),
    CONSTRAINT ck_oferta_preco CHECK (preco_atual >= 0)
) ENGINE=InnoDB;

-- Uma compra de um cliente
CREATE TABLE pedido (
    id_pedido INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    data_pedido DATETIME NOT NULL,
    status_pedido VARCHAR(16) NOT NULL DEFAULT 'ABERTO',
    frete DECIMAL(14,2) NOT NULL DEFAULT 0,
    destino VARCHAR(200) NOT NULL,
    prazo_devolucao INT NOT NULL DEFAULT 7,
    PRIMARY KEY (id_pedido),
    CONSTRAINT uq_pedido_id_cliente_id_pedido UNIQUE (id_cliente, id_pedido),
    INDEX ix_pedido_data_pedido (data_pedido),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_pedido_frete CHECK (frete >= 0),
    CONSTRAINT ck_pedido_estado CHECK (status_pedido IN ('ABERTO','CONFIRMADO','CONCLUIDO','CANCELADO')),
    CONSTRAINT ck_pedido_prazo CHECK (prazo_devolucao >= 0)
) ENGINE=InnoDB;

-- Um produto por pedido e vendedor
CREATE TABLE item_pedido (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    id_vendedor INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (id_pedido, id_produto, id_vendedor),
    CONSTRAINT fk_item_pedido_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_item_pedido_oferta FOREIGN KEY (id_produto, id_vendedor)
        REFERENCES oferta (id_produto, id_vendedor) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_item_pedido_qtd CHECK (quantidade > 0),
    CONSTRAINT ck_item_pedido_preco CHECK (preco_unitario >= 0)
) ENGINE=InnoDB;

-- Uma opção local da carteira do titular
CREATE TABLE forma_pagamento (
    id_cliente INT NOT NULL,
    numero_forma INT NOT NULL,
    metodo VARCHAR(10) NOT NULL,
    token_cartao VARCHAR(90) NULL,
    PRIMARY KEY (id_cliente, numero_forma),
    CONSTRAINT fk_forma_pagamento_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_forma_pagamento_numero CHECK (numero_forma > 0),
    CONSTRAINT ck_forma_pagamento_metodo CHECK ((metodo IN ('CREDITO','DEBITO') AND token_cartao IS NOT NULL AND CHAR_LENGTH(TRIM(token_cartao)) > 0) OR (metodo IN ('PIX','BOLETO') AND token_cartao IS NULL))
) ENGINE=InnoDB;

-- Uma liquidação prevista por pedido
CREATE TABLE pagamento (
    id_pedido INT NOT NULL,
    id_cliente INT NOT NULL,
    numero_forma INT NOT NULL,
    valor DECIMAL(14,2) NOT NULL,
    status_pagamento VARCHAR(12) NOT NULL DEFAULT 'PENDENTE',
    PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pagamento_pedido FOREIGN KEY (id_cliente, id_pedido)
        REFERENCES pedido (id_cliente, id_pedido) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_pagamento_forma_pagamento FOREIGN KEY (id_cliente, numero_forma)
        REFERENCES forma_pagamento (id_cliente, numero_forma) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_pagamento_valor CHECK (valor > 0),
    CONSTRAINT ck_pagamento_estado CHECK (status_pagamento IN ('PENDENTE','PAGO','CANCELADO','ESTORNADO'))
) ENGINE=InnoDB;

-- Uma resposta do intermediador
CREATE TABLE transacao (
    referencia VARCHAR(40) NOT NULL,
    id_pedido INT NOT NULL,
    operacao VARCHAR(10) NOT NULL,
    resultado VARCHAR(10) NOT NULL,
    ocorrido_em DATETIME NOT NULL,
    valor DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (referencia),
    CONSTRAINT fk_transacao_pagamento FOREIGN KEY (id_pedido)
        REFERENCES pagamento (id_pedido) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_transacao_valor CHECK (valor > 0),
    CONSTRAINT ck_transacao_operacao CHECK (operacao IN ('CAPTURA','ESTORNO')),
    CONSTRAINT ck_transacao_resultado CHECK (resultado IN ('APROVADA','RECUSADA'))
) ENGINE=InnoDB;

-- Uma remessa do pedido
CREATE TABLE entrega (
    id_entrega INT NOT NULL AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    rastreio VARCHAR(45) NULL,
    status_entrega VARCHAR(16) NOT NULL DEFAULT 'AGUARDANDO_ENVIO',
    enviado_em DATETIME NULL,
    previsao DATETIME NOT NULL,
    entregue_em DATETIME NULL,
    PRIMARY KEY (id_entrega),
    CONSTRAINT uq_entrega_rastreio UNIQUE (rastreio),
    INDEX ix_entrega_status_entrega_previsao (status_entrega, previsao),
    CONSTRAINT fk_entrega_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_entrega_codigo CHECK (rastreio IS NULL OR CHAR_LENGTH(TRIM(rastreio)) > 0),
    CONSTRAINT ck_entrega_estado CHECK ((status_entrega IN ('AGUARDANDO_ENVIO','CANCELADO') AND enviado_em IS NULL AND entregue_em IS NULL)
        OR (status_entrega IN ('ENVIADO','EM_TRANSITO') AND enviado_em IS NOT NULL AND rastreio IS NOT NULL AND entregue_em IS NULL)
        OR (status_entrega = 'ENTREGUE' AND enviado_em IS NOT NULL AND rastreio IS NOT NULL AND entregue_em IS NOT NULL AND entregue_em >= enviado_em))
) ENGINE=InnoDB;

-- Proteção adicional das linhas históricas, inclusive quando não há filhos.
CREATE TRIGGER proteger_pedido BEFORE DELETE ON pedido
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: pedido';

CREATE TRIGGER proteger_item_pedido BEFORE DELETE ON item_pedido
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: item_pedido';

CREATE TRIGGER proteger_pagamento BEFORE DELETE ON pagamento
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: pagamento';

CREATE TRIGGER proteger_transacao BEFORE DELETE ON transacao
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: transacao';

CREATE TRIGGER proteger_entrega BEFORE DELETE ON entrega
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: entrega';

CREATE TRIGGER fixar_item_pedido BEFORE UPDATE ON item_pedido
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registro imutavel: item_pedido';

CREATE TRIGGER fixar_transacao BEFORE UPDATE ON transacao
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registro imutavel: transacao';
