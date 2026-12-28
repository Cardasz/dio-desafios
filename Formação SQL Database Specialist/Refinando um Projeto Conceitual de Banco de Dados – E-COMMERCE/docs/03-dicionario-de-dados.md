# Dicionário e modelo lógico

Cada seção descreve uma tabela. PK e UQ agrupadas usam todas as colunas indicadas em conjunto. Cada FK aponta à PK homônima do pai, com atualização e exclusão restritas. A obrigatoriedade condicional está nas [regras](02-regras-de-negocio.md). Os tipos são sugestões. O Mermaid usa nomes de tipos sem precisão e reserva UK para unicidade individual.

## cliente

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_cliente | Conta | bigint | Sim | PK  | Positivo e estável | RN001 |
| endereco | Destino cadastral atual | varchar(240) | Sim | — | Texto simples não vazio | RN010 |

## pessoa_fisica

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_cliente | Conta PF | bigint | Sim | PK FK → cliente | Positivo e estável | RN001 |
| cpf | Documento individual | char(11) | Sim | UQ  | CPF canônico validado | RN001 |
| nome | Nome civil | varchar(240) | Sim | — | Texto simples não vazio | RN001 |

## pessoa_juridica

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_cliente | Conta PJ | bigint | Sim | PK FK → cliente | Positivo e estável | RN001 |
| cnpj | Documento empresarial | char(14) | Sim | UQ  | CNPJ canônico validado | RN001 |
| razao_social | Nome empresarial | varchar(240) | Sim | — | Texto simples não vazio | RN001 |

## forma_pagamento

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_forma_pagamento | Instrumento cadastrado | bigint | Sim | PK  | Positivo e estável | RN002 |
| id_cliente | Titular | bigint | Sim | FK → cliente | Positivo e estável | RN002 |
| modalidade | Meio escolhido | varchar(12) | Sim | — | CARTAO, PIX, BOLETO | RN002 |
| token_cartao | Referência opaca do intermediador | varchar(200) | Cond. | — | Token opaco, somente cartão | RN013 |
| validade | Último mês de uso | char(7) | Cond. | — | AAAA-MM válido, somente cartão | RN013 |
| ativa | Indicador de uso permitido | boolean | Sim | — | Verdadeiro ou falso | RN002 |

## pedido

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_pedido | Número da compra | bigint | Sim | PK  | Positivo e estável | RN005 |
| id_cliente | Comprador | bigint | Sim | FK → cliente | Positivo e estável | RN005 |
| comprado_em | Instante da contratação | timestamp | Sim | — | Instante UTC | RN005 |
| descricao | Resumo comercial controlado | varchar(240) | Não | — | Texto simples não vazio | RN005 |
| status_pedido | Etapa comercial | varchar(16) | Sim | — | ABERTO, CONFIRMADO, CONCLUIDO, CANCELADO | RN005 |
| endereco_entrega | Destino contratado | varchar(240) | Sim | — | Texto simples não vazio | RN010 |
| frete | Frete total contratado | decimal(14,2) | Sim | — | BRL ≥ 0 | RN010 |
| prazo_devolucao_dias | Janela contratada para devolução | smallint | Sim | — | Dias corridos ≥ 0 | RN011 |

## entrega

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_entrega | Identificador da remessa | bigint | Sim | PK  | Positivo e estável | RN004 |
| id_pedido | Compra expedida | bigint | Sim | FK → pedido | Positivo e estável | RN004 |
| codigo_rastreio | Código público emitido pela plataforma | varchar(80) | Sim | UQ  | Código não vazio, sem espaços | RN004 |
| status_entrega | Etapa logística | varchar(16) | Sim | — | PREPARANDO, ENVIADA, ENTREGUE, CANCELADA | RN004 |
| transportadora | Operador externo se houver | varchar(240) | Não | — | Texto simples não vazio | RN004 |
| enviado_em | Despacho físico | timestamp | Cond. | — | Instante UTC | RN015 |
| previsao_em | Previsão de chegada | timestamp | Sim | — | Instante UTC | RN015 |
| entregue_em | Recebimento confirmado | timestamp | Cond. | — | Instante UTC | RN015 |

## pagamento

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_pagamento | Parcela alocada a uma forma | bigint | Sim | PK  | Positivo e estável | RN014 |
| id_pedido | Compra a liquidar | bigint | Sim | FK → pedido | Positivo e estável | RN014 |
| id_forma_pagamento | Instrumento selecionado | bigint | Sim | FK → forma_pagamento | Positivo e estável | RN014 |
| valor | Montante atribuído | decimal(14,2) | Sim | — | BRL > 0 | RN014 |
| status_pagamento | Situação da parcela | varchar(20) | Sim | — | PENDENTE, PAGO, PARCIAL_ESTORNADO, ESTORNADO, CANCELADO | RN014 |

## transacao

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| referencia | Identificador único do evento no provedor | varchar(80) | Sim | PK  | Código não vazio, sem espaços | RN014 |
| id_pagamento | Alocação afetada | bigint | Sim | FK → pagamento | Positivo e estável | RN014 |
| operacao | Tipo de movimento | varchar(12) | Sim | — | CAPTURA, ESTORNO | RN014 |
| resultado | Resposta final do provedor | varchar(12) | Sim | — | APROVADA, RECUSADA | RN014 |
| valor | Valor solicitado | decimal(14,2) | Sim | — | BRL > 0 | RN014 |
| ocorrido_em | Instante do evento | timestamp | Sim | — | Instante UTC | RN014 |

## vendedor

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_vendedor | Parceiro comercial | bigint | Sim | PK  | Positivo e estável | RN009 |
| razao_social | Nome empresarial do parceiro | varchar(240) | Sim | — | Texto simples não vazio | RN009 |
| localidade | Sede comercial | varchar(240) | Sim | — | Texto simples não vazio | RN009 |

## produto

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_produto | Identidade estável do produto | bigint | Sim | PK  | Positivo e estável | RN006 |
| sku | Código interno de catálogo | varchar(80) | Sim | UQ  | Código não vazio, sem espaços | RN006 |
| categoria | Classificação comercial | varchar(240) | Sim | — | Texto simples não vazio | RN006 |
| descricao | Especificação atual | varchar(240) | Sim | — | Texto simples não vazio | RN006 |
| preco_referencia | Valor indicativo de catálogo | decimal(14,2) | Sim | — | BRL ≥ 0 | RN006 |

## oferta

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_oferta | Identificador da condição comercial | bigint | Sim | PK  | Positivo e estável | RN009 |
| id_vendedor | Parceiro anunciante | bigint | Sim | UQ par FK → vendedor | Positivo e estável | RN009 |
| id_produto | Produto anunciado | bigint | Sim | UQ par FK → produto | Positivo e estável | RN009 |
| preco_atual | Preço unitário vigente | decimal(14,2) | Sim | — | BRL ≥ 0 | RN009 |
| quantidade_disponivel | Cota comercial restante | int | Sim | — | Inteiro ≥ 0 | RN016 |
| ativa | Anúncio habilitado | boolean | Sim | — | Verdadeiro ou falso | RN009 |

## item_pedido

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_pedido | Compra proprietária | bigint | Sim | PK FK → pedido | Positivo e estável | RN006 |
| sequencia | Posição local no pedido | int | Sim | PK  | Inteiro positivo | RN006 |
| id_oferta | Origem do produto e do vendedor | bigint | Sim | FK → oferta | Positivo e estável | RN006 |
| quantidade | Unidades adquiridas | int | Sim | — | Inteiro positivo | RN006 |
| preco_unitario | Valor unitário contratado | decimal(14,2) | Sim | — | BRL ≥ 0 | RN012 |
| descricao_compra | Identificação descritiva na compra | varchar(240) | Sim | — | Texto simples não vazio | RN012 |

## estoque

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_estoque | Unidade de armazenagem | bigint | Sim | PK  | Positivo e estável | RN007 |
| localidade | Local físico | varchar(240) | Sim | — | Texto simples não vazio | RN007 |

## saldo

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_estoque | Unidade detentora | bigint | Sim | PK FK → estoque | Positivo e estável | RN007 |
| id_produto | Produto armazenado | bigint | Sim | PK FK → produto | Positivo e estável | RN007 |
| quantidade | Unidades livres para venda | int | Sim | — | Inteiro ≥ 0 | RN007 |

## fornecedor

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_fornecedor | Organização fornecedora | bigint | Sim | PK  | Positivo e estável | RN008 |
| cnpj | Documento do fornecedor | char(14) | Sim | UQ  | CNPJ canônico validado | RN008 |
| razao_social | Nome empresarial do fornecedor | varchar(240) | Sim | — | Texto simples não vazio | RN008 |

## fornecimento

| Coluna | Significado | Tipo | Obrigatória | Chave | Domínio | Regra |
|---|---|---|---|---|---|---|
| id_produto | Produto disponibilizado | bigint | Sim | PK FK → produto | Positivo e estável | RN008 |
| id_fornecedor | Organização de origem | bigint | Sim | PK FK → fornecedor | Positivo e estável | RN008 |
| inicio | Início da relação vigente | date | Sim | — | Data civil válida | RN008 |
