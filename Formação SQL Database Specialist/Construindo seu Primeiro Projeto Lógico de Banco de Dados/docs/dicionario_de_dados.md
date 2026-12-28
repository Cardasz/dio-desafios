# Dicionário de dados

Os CHECKs usam o prefixo ck seguido de tabela e sufixo da regra. Todas as FKs usam RESTRICT nas duas ações. Os grupos de chaves após cada tabela definem sua composição. Os calendários usam hora local de São Paulo.

## Modelo original

### cliente

Grão de uma conta.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_cliente | INT | Não | PK | — | AUTO_INCREMENT | Identidade da conta |
| nome | VARCHAR(120) | Não | — | nome | — | Nome ou razão social do titular |
| cpf | VARCHAR(11) | Não | UQ | cpf | — | Documento da pessoa física |
| endereco | VARCHAR(200) | Não | — | — | — | Endereço postal atual |

- PK em `id_cliente`
- UNIQUE em `cpf`
- **nome** — `CHAR_LENGTH(TRIM(nome)) > 0`
- **cpf** — `CHAR_LENGTH(cpf) = 11 AND REGEXP_LIKE(cpf, '^[0-9]{11}$', 'c')`

### produto

Grão de um SKU.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK | — | AUTO_INCREMENT | Código interno do produto |
| sku | VARCHAR(30) | Não | UQ | sku | — | Código comercial único |
| descricao | VARCHAR(120) | Não | — | — | — | Descrição de catálogo |
| categoria | VARCHAR(50) | Não | — | — | — | Grupo comercial |
| preco | DECIMAL(14,2) | Não | — | preco | — | Preço de referência atual |

- PK em `id_produto`
- UNIQUE em `sku`
- **preco** — `preco >= 0`
- **sku** — `CHAR_LENGTH(TRIM(sku)) > 0`

### vendedor

Grão de uma empresa no papel de vendedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_vendedor | INT | Não | PK | — | AUTO_INCREMENT | Código da empresa neste papel |
| cnpj | VARCHAR(14) | Não | UQ | cnpj | — | Documento empresarial comparável entre papéis |
| razao_social | VARCHAR(120) | Não | — | — | — | Nome empresarial |
| localidade | VARCHAR(80) | Não | — | — | — | Município de operação |

- PK em `id_vendedor`
- UNIQUE em `cnpj`
- **cnpj** — `CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c')`

### fornecedor

Grão de uma empresa no papel de fornecedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_fornecedor | INT | Não | PK | — | AUTO_INCREMENT | Código da empresa neste papel |
| cnpj | VARCHAR(14) | Não | UQ | cnpj | — | Documento empresarial comparável entre papéis |
| razao_social | VARCHAR(120) | Não | — | — | — | Nome empresarial |
| localidade | VARCHAR(80) | Não | — | — | — | Município de operação |

- PK em `id_fornecedor`
- UNIQUE em `cnpj`
- **cnpj** — `CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c')`

### estoque

Grão de um local físico.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_estoque | INT | Não | PK | — | AUTO_INCREMENT | Código da unidade |
| localidade | VARCHAR(80) | Não | UQ | — | — | Nome único do local de armazenagem |

- PK em `id_estoque`
- UNIQUE em `localidade`

### produto_fornecedor

Grão de um vínculo de fornecimento.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto disponibilizado |
| id_fornecedor | INT | Não | PK, FK → fornecedor | — | — | Empresa fornecedora |

- PK em `id_produto, id_fornecedor`
- FK em `id_produto` para `produto` nas mesmas colunas
- FK em `id_fornecedor` para `fornecedor` nas mesmas colunas

### produto_estoque

Grão de um produto por unidade.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto armazenado |
| id_estoque | INT | Não | PK, FK → estoque | — | — | Unidade detentora |
| quantidade | INT | Não | — | qtd | 0 | Saldo físico em unidades |

- PK em `id_produto, id_estoque`
- FK em `id_produto` para `produto` nas mesmas colunas
- FK em `id_estoque` para `estoque` nas mesmas colunas
- **qtd** — `quantidade >= 0`

### produto_vendedor

Grão de um anúncio por produto e vendedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto anunciado |
| id_vendedor | INT | Não | PK, FK → vendedor | — | — | Parceiro comercial |
| quantidade | INT | Não | — | qtd | 0 | Cota comercial disponível |

- PK em `id_produto, id_vendedor`
- FK em `id_produto` para `produto` nas mesmas colunas
- FK em `id_vendedor` para `vendedor` nas mesmas colunas
- **qtd** — `quantidade >= 0`

### pedido

Grão de uma compra de um cliente.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_pedido | INT | Não | PK | — | AUTO_INCREMENT | Número da compra |
| id_cliente | INT | Não | FK → cliente | — | — | Comprador |
| data_pedido | DATETIME | Não | — | — | — | Instante da compra |
| status_pedido | VARCHAR(16) | Não | — | estado | 'ABERTO' | Etapa comercial |
| frete | DECIMAL(14,2) | Não | — | frete | 0 | Frete histórico da compra |
| destino | VARCHAR(200) | Não | — | — | — | Endereço contratado |

- PK em `id_pedido`
- FK em `id_cliente` para `cliente` nas mesmas colunas
- **frete** — `frete >= 0`
- **estado** — `status_pedido IN ('ABERTO','CONFIRMADO','CONCLUIDO','CANCELADO')`

### produto_pedido

Grão de um produto por pedido.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_pedido | INT | Não | PK, FK → pedido | — | — | Pedido de origem |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto adquirido |
| quantidade | INT | Não | — | qtd | — | Unidades compradas |
| preco_unitario | DECIMAL(14,2) | Não | — | preco | — | Preço contratado por unidade |

- PK em `id_pedido, id_produto`
- FK em `id_pedido` para `pedido` nas mesmas colunas
- FK em `id_produto` para `produto` nas mesmas colunas
- **qtd** — `quantidade > 0`
- **preco** — `preco_unitario >= 0`

## Modelo refinado

### cliente

Grão de uma conta.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_cliente | INT | Não | PK | — | AUTO_INCREMENT | Identidade da conta |
| nome | VARCHAR(120) | Não | — | nome | — | Nome ou razão social do titular |
| tipo | VARCHAR(2) | Não | — | exclusao | — | Discriminador PF ou PJ |
| cpf | VARCHAR(11) | Sim | UQ | cpf, exclusao | NULL | Documento individual canônico |
| cnpj | VARCHAR(14) | Sim | UQ | cnpj, exclusao | NULL | Documento empresarial canônico |
| endereco | VARCHAR(200) | Não | — | — | — | Endereço postal atual |

- PK em `id_cliente`
- UNIQUE em `cpf`
- UNIQUE em `cnpj`
- **nome** — `CHAR_LENGTH(TRIM(nome)) > 0`
- **cpf** — `CHAR_LENGTH(cpf) = 11 AND REGEXP_LIKE(cpf, '^[0-9]{11}$', 'c')`
- **cnpj** — `CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c')`
- **exclusao** — `(tipo = 'PF' AND cpf IS NOT NULL AND cnpj IS NULL) OR (tipo = 'PJ' AND cpf IS NULL AND cnpj IS NOT NULL)`

### produto

Grão de um SKU.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK | — | AUTO_INCREMENT | Código interno do produto |
| sku | VARCHAR(30) | Não | UQ | sku | — | Código comercial único |
| descricao | VARCHAR(120) | Não | — | — | — | Descrição de catálogo |
| categoria | VARCHAR(50) | Não | — | — | — | Grupo comercial |
| preco | DECIMAL(14,2) | Não | — | preco | — | Preço de referência atual |

- PK em `id_produto`
- UNIQUE em `sku`
- **preco** — `preco >= 0`
- **sku** — `CHAR_LENGTH(TRIM(sku)) > 0`

### vendedor

Grão de uma empresa no papel de vendedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_vendedor | INT | Não | PK | — | AUTO_INCREMENT | Código da empresa neste papel |
| cnpj | VARCHAR(14) | Não | UQ | cnpj | — | Documento empresarial comparável entre papéis |
| razao_social | VARCHAR(120) | Não | — | — | — | Nome empresarial |
| localidade | VARCHAR(80) | Não | — | — | — | Município de operação |

- PK em `id_vendedor`
- UNIQUE em `cnpj`
- **cnpj** — `CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c')`

### fornecedor

Grão de uma empresa no papel de fornecedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_fornecedor | INT | Não | PK | — | AUTO_INCREMENT | Código da empresa neste papel |
| cnpj | VARCHAR(14) | Não | UQ | cnpj | — | Documento empresarial comparável entre papéis |
| razao_social | VARCHAR(120) | Não | — | — | — | Nome empresarial |
| localidade | VARCHAR(80) | Não | — | — | — | Município de operação |

- PK em `id_fornecedor`
- UNIQUE em `cnpj`
- **cnpj** — `CHAR_LENGTH(cnpj) = 14 AND REGEXP_LIKE(cnpj, '^[A-Z0-9]{12}[0-9]{2}$', 'c')`

### estoque

Grão de um local físico.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_estoque | INT | Não | PK | — | AUTO_INCREMENT | Código da unidade |
| localidade | VARCHAR(80) | Não | UQ | — | — | Nome único do local de armazenagem |

- PK em `id_estoque`
- UNIQUE em `localidade`

### produto_fornecedor

Grão de um vínculo de fornecimento.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto disponibilizado |
| id_fornecedor | INT | Não | PK, FK → fornecedor | — | — | Empresa fornecedora |

- PK em `id_produto, id_fornecedor`
- FK em `id_produto` para `produto` nas mesmas colunas
- FK em `id_fornecedor` para `fornecedor` nas mesmas colunas

### produto_estoque

Grão de um produto por unidade.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto armazenado |
| id_estoque | INT | Não | PK, FK → estoque | — | — | Unidade detentora |
| quantidade | INT | Não | — | qtd | 0 | Saldo físico em unidades |

- PK em `id_produto, id_estoque`
- FK em `id_produto` para `produto` nas mesmas colunas
- FK em `id_estoque` para `estoque` nas mesmas colunas
- **qtd** — `quantidade >= 0`

### oferta

Grão de um anúncio por produto e vendedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_produto | INT | Não | PK, FK → produto | — | — | Produto anunciado |
| id_vendedor | INT | Não | PK, FK → vendedor | — | — | Parceiro comercial |
| quantidade | INT | Não | — | qtd | 0 | Cota comercial disponível |
| preco_atual | DECIMAL(14,2) | Não | — | preco | — | Preço vigente do parceiro |

- PK em `id_produto, id_vendedor`
- FK em `id_produto` para `produto` nas mesmas colunas
- FK em `id_vendedor` para `vendedor` nas mesmas colunas
- **qtd** — `quantidade >= 0`
- **preco** — `preco_atual >= 0`

### pedido

Grão de uma compra de um cliente.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_pedido | INT | Não | PK, UQ | — | AUTO_INCREMENT | Número da compra |
| id_cliente | INT | Não | FK → cliente, UQ | — | — | Comprador |
| data_pedido | DATETIME | Não | — | — | — | Instante da compra |
| status_pedido | VARCHAR(16) | Não | — | estado | 'ABERTO' | Etapa comercial |
| frete | DECIMAL(14,2) | Não | — | frete | 0 | Frete histórico da compra |
| destino | VARCHAR(200) | Não | — | — | — | Endereço contratado |
| prazo_devolucao | INT | Não | — | prazo | 7 | Dias corridos acordados |

- PK em `id_pedido`
- UNIQUE em `id_cliente, id_pedido`
- FK em `id_cliente` para `cliente` nas mesmas colunas
- **frete** — `frete >= 0`
- **estado** — `status_pedido IN ('ABERTO','CONFIRMADO','CONCLUIDO','CANCELADO')`
- **prazo** — `prazo_devolucao >= 0`

### item_pedido

Grão de um produto por pedido e vendedor.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_pedido | INT | Não | PK, FK → pedido | — | — | Pedido de origem |
| id_produto | INT | Não | PK, FK → oferta | — | — | Produto adquirido |
| id_vendedor | INT | Não | PK, FK → oferta | — | — | Parceiro escolhido |
| quantidade | INT | Não | — | qtd | — | Unidades compradas |
| preco_unitario | DECIMAL(14,2) | Não | — | preco | — | Preço contratado por unidade |

- PK em `id_pedido, id_produto, id_vendedor`
- FK em `id_pedido` para `pedido` nas mesmas colunas
- FK em `id_produto, id_vendedor` para `oferta` nas mesmas colunas
- **qtd** — `quantidade > 0`
- **preco** — `preco_unitario >= 0`

### forma_pagamento

Grão de uma opção local da carteira do titular.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_cliente | INT | Não | PK, FK → cliente | — | — | Titular da carteira |
| numero_forma | INT | Não | PK | numero | — | Número local da opção |
| metodo | VARCHAR(10) | Não | — | metodo | — | Meio de pagamento |
| token_cartao | VARCHAR(90) | Sim | — | metodo | NULL | Referência opaca do intermediador para cartão |

- PK em `id_cliente, numero_forma`
- FK em `id_cliente` para `cliente` nas mesmas colunas
- **numero** — `numero_forma > 0`
- **metodo** — `(metodo IN ('CREDITO','DEBITO') AND token_cartao IS NOT NULL AND CHAR_LENGTH(TRIM(token_cartao)) > 0) OR (metodo IN ('PIX','BOLETO') AND token_cartao IS NULL)`

### pagamento

Grão de uma liquidação prevista por pedido.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_pedido | INT | Não | PK, FK → pedido | — | — | Compra a liquidar |
| id_cliente | INT | Não | FK → pedido, FK → forma_pagamento | — | — | Titular comum às duas referências |
| numero_forma | INT | Não | FK → forma_pagamento | — | — | Opção da carteira selecionada |
| valor | DECIMAL(14,2) | Não | — | valor | — | Valor integral devido |
| status_pagamento | VARCHAR(12) | Não | — | estado | 'PENDENTE' | Estado da liquidação |

- PK em `id_pedido`
- FK em `id_cliente, id_pedido` para `pedido` nas mesmas colunas
- FK em `id_cliente, numero_forma` para `forma_pagamento` nas mesmas colunas
- **valor** — `valor > 0`
- **estado** — `status_pagamento IN ('PENDENTE','PAGO','CANCELADO','ESTORNADO')`

### transacao

Grão de uma resposta do intermediador.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| referencia | VARCHAR(40) | Não | PK | — | — | Identificador externo único |
| id_pedido | INT | Não | FK → pagamento | — | — | Pagamento correspondente |
| operacao | VARCHAR(10) | Não | — | operacao | — | Tipo do evento financeiro |
| resultado | VARCHAR(10) | Não | — | resultado | — | Resultado retornado |
| ocorrido_em | DATETIME | Não | — | — | — | Instante da resposta |
| valor | DECIMAL(14,2) | Não | — | valor | — | Montante do evento |

- PK em `referencia`
- FK em `id_pedido` para `pagamento` nas mesmas colunas
- **valor** — `valor > 0`
- **operacao** — `operacao IN ('CAPTURA','ESTORNO')`
- **resultado** — `resultado IN ('APROVADA','RECUSADA')`

### entrega

Grão de uma remessa do pedido.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_entrega | INT | Não | PK | — | AUTO_INCREMENT | Identificador da remessa |
| id_pedido | INT | Não | FK → pedido | — | — | Compra associada |
| rastreio | VARCHAR(45) | Sim | UQ | codigo, estado | NULL | Referência logística única após emissão |
| status_entrega | VARCHAR(16) | Não | — | estado | 'AGUARDANDO_ENVIO' | Etapa da remessa |
| enviado_em | DATETIME | Sim | — | estado | NULL | Despacho |
| previsao | DATETIME | Não | — | — | — | Prazo prometido |
| entregue_em | DATETIME | Sim | — | estado | NULL | Recebimento efetivo |

- PK em `id_entrega`
- UNIQUE em `rastreio`
- FK em `id_pedido` para `pedido` nas mesmas colunas
- **codigo** — `rastreio IS NULL OR CHAR_LENGTH(TRIM(rastreio)) > 0`
- **estado** — `(status_entrega IN ('AGUARDANDO_ENVIO','CANCELADO') AND enviado_em IS NULL AND entregue_em IS NULL) OR (status_entrega IN ('ENVIADO','EM_TRANSITO') AND enviado_em IS NOT NULL AND rastreio IS NOT NULL AND entregue_em IS NULL) OR (status_entrega = 'ENTREGUE' AND enviado_em IS NOT NULL AND rastreio IS NOT NULL AND entregue_em IS NOT NULL AND entregue_em >= enviado_em)`
