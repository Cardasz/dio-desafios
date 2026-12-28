-- Executar em sessão nova, com interrupção no primeiro erro.
-- A criação falha se o nome já estiver em uso. Não há limpeza de bancos.
CREATE DATABASE ecommerce_original CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs;
USE ecommerce_original;
SET NAMES utf8mb4;

-- Uma conta
CREATE TABLE cliente (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(11) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    PRIMARY KEY (id_cliente),
    CONSTRAINT uq_cliente_cpf UNIQUE (cpf),
    CONSTRAINT ck_cliente_nome CHECK (CHAR_LENGTH(TRIM(nome)) > 0),
    CONSTRAINT ck_cliente_cpf CHECK (CHAR_LENGTH(cpf) = 11 AND REGEXP_LIKE(cpf, '^[0-9]{11}$', 'c'))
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
CREATE TABLE produto_vendedor (
    id_produto INT NOT NULL,
    id_vendedor INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    PRIMARY KEY (id_produto, id_vendedor),
    CONSTRAINT fk_produto_vendedor_produto FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_produto_vendedor_vendedor FOREIGN KEY (id_vendedor)
        REFERENCES vendedor (id_vendedor) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_produto_vendedor_qtd CHECK (quantidade >= 0)
) ENGINE=InnoDB;

-- Uma compra de um cliente
CREATE TABLE pedido (
    id_pedido INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    data_pedido DATETIME NOT NULL,
    status_pedido VARCHAR(16) NOT NULL DEFAULT 'ABERTO',
    frete DECIMAL(14,2) NOT NULL DEFAULT 0,
    destino VARCHAR(200) NOT NULL,
    PRIMARY KEY (id_pedido),
    INDEX ix_pedido_data_pedido (data_pedido),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente)
        REFERENCES cliente (id_cliente) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_pedido_frete CHECK (frete >= 0),
    CONSTRAINT ck_pedido_estado CHECK (status_pedido IN ('ABERTO','CONFIRMADO','CONCLUIDO','CANCELADO'))
) ENGINE=InnoDB;

-- Um produto por pedido
CREATE TABLE produto_pedido (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(14,2) NOT NULL,
    PRIMARY KEY (id_pedido, id_produto),
    CONSTRAINT fk_produto_pedido_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_produto_pedido_produto FOREIGN KEY (id_produto)
        REFERENCES produto (id_produto) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_produto_pedido_qtd CHECK (quantidade > 0),
    CONSTRAINT ck_produto_pedido_preco CHECK (preco_unitario >= 0)
) ENGINE=InnoDB;

-- Proteção adicional das linhas históricas, inclusive quando não há filhos.
CREATE TRIGGER proteger_pedido BEFORE DELETE ON pedido
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: pedido';

CREATE TRIGGER proteger_produto_pedido BEFORE DELETE ON produto_pedido
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Historico protegido: produto_pedido';

CREATE TRIGGER fixar_produto_pedido BEFORE UPDATE ON produto_pedido
FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Registro imutavel: produto_pedido';
