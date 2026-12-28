# Refinando um Projeto Conceitual de Banco de Dados – E-Commerce — Formação SQL Database Specialist (DIO)

![Modelagem de Dados](https://img.shields.io/badge/Modelagem_de_Dados-EER-0078D4?style=for-the-badge)
![DBML](https://img.shields.io/badge/Modelo_Relacional-DBML-2C3E50?style=for-the-badge)
![Mermaid](https://img.shields.io/badge/Mermaid-FF3670?style=for-the-badge&logo=mermaid&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação SQL Database Specialist da DIO (Digital Innovation One)**. O modelo acompanha uma compra online desde o cadastro do cliente até a entrega, preservando as condições da venda mesmo quando o vendedor altera o preço ou o comprador atualiza o endereço.

---

## Índice

1. [Objetivo e escopo da modelagem][sec1]
2. [Requisitos do desafio][sec2]
3. [Arquitetura do modelo de dados][sec3]
4. [Refinamentos complementares][sec4]
5. [Diagramas][sec5]
6. [Tecnologias utilizadas][sec6]
7. [Estrutura do repositório][sec7]
8. [Como visualizar][sec8]
9. [Referenciais teóricos][sec9]
10. [Autor][sec10]

[sec1]: #objetivo-e-escopo-da-modelagem
[sec2]: #requisitos-do-desafio
[sec3]: #arquitetura-do-modelo-de-dados
[sec4]: #refinamentos-complementares
[sec5]: #diagramas
[sec6]: #tecnologias-utilizadas
[sec7]: #estrutura-do-repositório
[sec8]: #como-visualizar
[sec9]: #referenciais-teóricos
[sec10]: #autor

---

## Objetivo e escopo da modelagem

O desafio consiste em refinar o **Modelo Entidade-Relacionamento Estendido (EER)** de um e-commerce. A solução mantém os seis participantes do cenário original — cliente, pedido, produto, fornecedor, estoque e vendedor parceiro — e detalha as relações entre eles em um modelo transacional (OLTP).

A entrega inclui o diagrama conceitual e o modelo lógico relacional. O [escopo do projeto](./docs/01-escopo-e-requisitos.md) distingue as exigências da DIO das decisões de arquitetura e das hipóteses de negócio.

---

## Requisitos do desafio

| Requisito da DIO | Solução adotada |
| :--- | :--- |
| **Conta PF ou PJ** | A especialização de `cliente` é total e disjunta. Cada conta pertence a exatamente um subtipo, `pessoa_fisica` ou `pessoa_juridica`, com CPF ou CNPJ único no respectivo cadastro. |
| **Múltiplas formas de pagamento** | Um cliente pode cadastrar vários cartões, PIX e boleto. Para cartões, o modelo prevê token e validade, sem armazenar o número completo ou o código de segurança. |
| **Status e rastreamento de entregas** | Cada `entrega` pertence a um pedido e possui código de rastreio único, status e previsão. As datas de envio e recebimento registram o avanço da remessa. |

As [regras de negócio](./docs/02-regras-de-negocio.md) descrevem como validar a exclusividade entre PF e PJ na gravação da conta. As chaves estrangeiras, isoladamente, permitiriam uma conta sem subtipo ou com os dois subtipos.

---

## Arquitetura do modelo de dados

O modelo reúne **16 entidades e 16 vínculos**, incluindo os dois ramos da especialização de cliente.

- **Pedidos:** um cliente pode realizar vários pedidos. Cada pedido pertence a um cliente e contém pelo menos um `item_pedido`, identificado pelo pedido e pela sequência da linha.
- **Catálogo e vendedores:** `fornecimento` associa fornecedores a produtos. A `oferta` identifica o vendedor e o produto de cada item comprado.
- **Estoque:** `saldo` registra a quantidade disponível de um produto em cada unidade. A quantidade da oferta representa a cota comercial do vendedor.
- **Pagamentos e logística:** o pedido pode ter vários pagamentos e várias entregas. Cada processo mantém seu próprio status.

Consulte a [matriz de relacionamentos](./docs/04-matriz-de-relacionamentos.md) para conferir as cardinalidades nos dois sentidos.

---

## Refinamentos complementares

- **Histórico da compra:** duas unidades vendidas a R$ 20,00 mantêm o subtotal de R$ 40,00 mesmo após um reajuste para R$ 25,00. O item guarda o preço praticado e a descrição da compra. O pedido preserva o endereço de entrega e o frete em `DECIMAL(14,2)`.
- **Transações financeiras:** `forma_pagamento` representa o instrumento cadastrado, `pagamento` associa um valor do pedido a esse instrumento e `transacao` registra tentativas de captura e estorno, inclusive recusas.
- **Remessas independentes:** um pedido pode gerar entregas com códigos e datas diferentes. A distribuição dos itens entre pacotes fica para uma evolução futura.

As [decisões arquiteturais](./docs/06-decisoes-arquiteturais.md) e a [matriz de rastreabilidade](./docs/07-rastreabilidade.md) documentam as alternativas avaliadas e os cenários associados a cada regra.

---

## Diagramas

### 1. Modelo conceitual refinado

A multiplicidade junto a cada entidade indica quantas ocorrências dela podem se relacionar com uma ocorrência da entidade oposta.

![Modelo conceitual do e-commerce com a especialização de Cliente e os vínculos entre vendas, estoque, pagamentos e entregas](./models/conceptual/ecommerce-conceitual.png)

[Ampliar imagem](./models/conceptual/ecommerce-conceitual.png) · [Abrir PDF](./models/conceptual/ecommerce-conceitual.pdf) · [Arquivo editável do Draw.io](./models/conceptual/ecommerce-conceitual.drawio)

### 2. Modelo lógico relacional

A visão abaixo resume os relacionamentos do [modelo Mermaid](./models/logical/ecommerce-logico.mmd). O [esquema DBML](./models/logical/ecommerce-logico.dbml) e o [dicionário de dados](./docs/03-dicionario-de-dados.md) detalham as 16 tabelas, suas 72 colunas, chaves e restrições.

```mermaid
erDiagram
    cliente ||--o| pessoa_fisica : "especializa"
    cliente ||--o| pessoa_juridica : "especializa"
    cliente ||..o{ forma_pagamento : "cadastra"
    cliente ||..o{ pedido : "realiza"
    pedido ||..o{ entrega : "gera"
    pedido ||..o{ pagamento : "recebe"
    forma_pagamento ||..o{ pagamento : "viabiliza"
    pagamento ||..o{ transacao : "registra"
    pedido ||--|{ item_pedido : "contém"
    oferta ||..o{ item_pedido : "origina"
    vendedor ||..o{ oferta : "publica"
    produto ||..o{ oferta : "compõe"
    estoque ||--o{ saldo : "mantém"
    produto ||--o{ saldo : "possui"
    produto ||--o{ fornecimento : "integra"
    fornecedor ||--o{ fornecimento : "firma"
```

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Modelo EER** | Especialização de cliente, entidades associativas e cardinalidades |
| **Draw.io (XML)** | Formato editável do diagrama conceitual |
| **DBML** | Definição de tabelas, tipos, chaves e referências |
| **Mermaid** | Representação dos relacionamentos em `erDiagram` |
| **Python e PowerShell** | Geração dos artefatos e verificação local dos modelos e das exportações |
| **Markdown** | Documentação das regras, decisões e evidências de validação |

---

## Estrutura do repositório

```text
Refinando um Projeto Conceitual de Banco de Dados – E-COMMERCE/
├── docs/                                   # Regras, dicionário e decisões de modelagem
│   ├── 01-escopo-e-requisitos.md
│   ├── 02-regras-de-negocio.md
│   ├── 03-dicionario-de-dados.md
│   ├── 04-matriz-de-relacionamentos.md
│   ├── 05-normalizacao.md
│   ├── 06-decisoes-arquiteturais.md
│   ├── 07-rastreabilidade.md
│   ├── 08-evolucao-analitica.md
│   └── 09-referencias.md
├── models/
│   ├── conceptual/                         # Diagrama EER e exportações
│   │   ├── ecommerce-conceitual.drawio
│   │   ├── ecommerce-conceitual.pdf
│   │   └── ecommerce-conceitual.png
│   └── logical/                            # Esquema relacional e diagrama Mermaid
│       ├── ecommerce-logico.dbml
│       └── ecommerce-logico.mmd
├── validation/                             # Critérios de aceite e auditoria
│   ├── cenarios-de-teste.md
│   ├── checklist-validacao.md
│   ├── relatorio-final.md
│   └── verificar.py                        # Verificação estática do projeto
├── .gitignore
└── README.md                               # Apresentação do projeto
```

---

## Como visualizar

1. Abra o [diagrama conceitual em PDF](./models/conceptual/ecommerce-conceitual.pdf) para consultar o modelo completo. Para editar, importe o arquivo `.drawio` no diagrams.net.
2. Consulte o diagrama lógico neste README ou abra o arquivo `.mmd` em um visualizador Mermaid para ver também as colunas. Para explorar as restrições, use um editor compatível com DBML.
3. Consulte o [checklist](./validation/checklist-validacao.md), os [26 cenários de aceite](./validation/cenarios-de-teste.md) e o [relatório final](./validation/relatorio-final.md). Os cenários foram revisados conceitualmente, sem execução em banco de dados.

Para repetir a [verificação estática](./validation/verificar.py), execute o comando na raiz do projeto com Python 3.12.

```bash
python -B validation/verificar.py
```

---

## Referenciais teóricos

- **Jeffrey D. Ullman e Jennifer Widom** fundamentam a [análise de normalização](./docs/05-normalizacao.md), incluindo dependências funcionais, chaves candidatas e decomposição sem perda.
- **Bill Inmon** orienta a integração de dados por assunto e a preservação do histórico na [proposta de evolução analítica](./docs/08-evolucao-analitica.md). **Ralph Kimball e Margy Ross** orientam a definição da granularidade dos fatos e das dimensões compartilhadas nessa proposta futura.

As obras e a origem dos requisitos estão nas [referências do projeto](./docs/09-referencias.md).

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
