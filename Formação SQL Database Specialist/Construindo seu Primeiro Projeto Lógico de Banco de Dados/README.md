# Construindo seu Primeiro Projeto Lógico de Banco de Dados — Formação SQL Database Specialist (DIO)

![MySQL](https://img.shields.io/badge/MySQL-8.0.46-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-InnoDB-2C3E50?style=for-the-badge)
![Mermaid](https://img.shields.io/badge/Mermaid-FF3670?style=for-the-badge&logo=mermaid&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação SQL Database Specialist da DIO (Digital Innovation One)**. Dois bancos independentes mostram a evolução de um e-commerce da venda por catálogo ao controle de titularidade, pagamento e entrega.

---

## Índice

1. [Objetivo e escopo][sec1]
2. [Modelos lógicos][sec2]
3. [Refinamentos e regras de negócio][sec3]
4. [Consultas de negócio][sec4]
5. [Tecnologias utilizadas][sec5]
6. [Estrutura do repositório][sec6]
7. [Como executar][sec7]
8. [Testes e resultados][sec8]
9. [Referências][sec9]
10. [Autor][sec10]

[sec1]: #objetivo-e-escopo
[sec2]: #modelos-lógicos
[sec3]: #refinamentos-e-regras-de-negócio
[sec4]: #consultas-de-negócio
[sec5]: #tecnologias-utilizadas
[sec6]: #estrutura-do-repositório
[sec7]: #como-executar
[sec8]: #testes-e-resultados
[sec9]: #referências
[sec10]: #autor

---

## Objetivo e escopo

O desafio transforma um modelo conceitual em tabelas relacionais, persiste dados fictícios e responde perguntas de negócio com SQL. Os dois bancos usam a mesma base de compras para permitir comparar os resultados.

| Indicador | Original | Refinado |
| :--- | ---: | ---: |
| Tabelas | 10 | 14 |
| Registros | 250 | 354 |
| Consultas | 4 | 16 |
| Testes de integridade | 13 | 34 |

A transcrição `Considerações(1).txt` não estava disponível na formação. O modelo original é uma reconstrução do enunciado e das relações documentadas no desafio conceitual anterior. O [comparativo dos modelos](./docs/comparativo_modelos.md) registra as escolhas de implementação.

---

## Modelos lógicos

### 1. Modelo original

O banco `ecommerce_original` representa clientes, pedidos, produtos, vendedores, fornecedores e locais de estoque. Quatro associações resolvem os relacionamentos muitos-para-muitos. A quantidade de uma venda pertence ao item do pedido. O saldo físico pertence ao par produto e local.

![Modelo original com dez tabelas](./assets/diagramas/modelo_original.svg)

[Ampliar diagrama](./assets/diagramas/modelo_original.svg) · [Modelo editável em Mermaid](./modelagem/original/modelo_logico.md) · [Script de criação](./sql/original/01_criacao_schema.sql)

### 2. Modelo refinado

O banco `ecommerce_refinado` identifica o vendedor de cada item pela oferta, diferencia clientes PF e PJ e acompanha as opções da carteira, os pagamentos, as tentativas financeiras e as remessas.

![Modelo refinado com quatorze tabelas](./assets/diagramas/modelo_refinado.svg)

[Ampliar diagrama](./assets/diagramas/modelo_refinado.svg) · [Modelo editável em Mermaid](./modelagem/refinado/modelo_logico.md) · [Script de criação](./sql/refinado/01_criacao_schema.sql)

---

## Refinamentos e regras de negócio

- **Identidade.** Uma conta exige CPF ou CNPJ conforme o tipo. O banco impede a presença dos dois documentos na mesma linha. Os campos são textuais e preservam zeros à esquerda.
- **Carteira.** Um cliente pode registrar PIX, boleto e cartões de crédito ou débito. Cartões usam tokens. Duas FKs compostas verificam se a opção selecionada pertence ao comprador.
- **Pagamento.** Cada pedido admite até um pagamento integral e várias respostas do intermediador. Uma tentativa recusada pode anteceder uma captura aprovada.
- **Entrega.** Uma compra pode gerar várias remessas. O código de rastreio passa a ser obrigatório no despacho. O recebimento não pode anteceder o envio.
- **Histórico.** A compra guarda destino e frete. Cada linha conserva a quantidade e o preço unitário praticado. A apuração soma o frete uma única vez por pedido.

Consulte as [regras de negócio](./docs/regras_de_negocio.md), o [dicionário de dados](./docs/dicionario_de_dados.md) e a [análise de normalização](./docs/normalizacao.md).

---

## Consultas de negócio

Os scripts incluem a pergunta, o objetivo, a técnica e o SQL de cada consulta. As quatro perguntas da DIO aparecem em ambos os bancos.

| Pergunta | Original | Refinado | Resultado da demonstração |
| :--- | :--- | :--- | :--- |
| Quantos pedidos cada cliente realizou? | O01 | R01 | 15 clientes, dois sem pedidos |
| Algum vendedor também é fornecedor? | O02 | R02 | Dois parceiros identificados pelo CNPJ |
| Como produtos, fornecedores e estoques se relacionam? | O03 | R03 | 40 posições por localização ou 20 produtos consolidados |
| Quais fornecedores disponibilizam quais produtos? | O04 | R04 | 27 vínculos distribuídos entre oito fornecedores |

[Consultas do original](./sql/original/03_consultas.sql) · [Consultas do refinado](./sql/refinado/03_consultas.sql)

### Exemplo de frequência de compras

O filtro após a agregação identifica os quatro clientes com mais de dois pedidos, incluindo os cancelados na contagem bruta.

```sql
SELECT c.id_cliente, c.nome, COUNT(*) AS pedidos
FROM cliente AS c
JOIN pedido AS p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(*) > 2
ORDER BY pedidos DESC, c.id_cliente;
```

Para medir vendas, as consultas R06, R08 e R15 consideram somente pedidos confirmados ou concluídos. O valor dessas 24 compras soma **R$ 8.528,00**, incluindo frete. A consulta R13 chega ao mesmo total pelos pagamentos liquidados.

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **MySQL Community Server 8.0.46 e cliente mysql** | Criação, carga, consultas e testes em ambiente isolado |
| **InnoDB e utf8mb4** | Transações, integridade referencial e caracteres Unicode |
| **SQL** | Constraints, gatilhos, procedimentos de teste, CTEs e funções de janela |
| **Mermaid e SVG** | Diagramas editáveis e imagens vetoriais |
| **Python e PowerShell** | Geração dos artefatos e conferência local dos resultados |
| **Markdown** | Documentação e navegação pelo projeto |

---

## Estrutura do repositório

```text
Construindo seu Primeiro Projeto Lógico de Banco de Dados/
├── assets/
│   └── diagramas/
│       ├── modelo_original.svg
│       └── modelo_refinado.svg
├── docs/
│   ├── comparativo_modelos.md
│   ├── dicionario_de_dados.md
│   ├── normalizacao.md
│   ├── referencias.md
│   └── regras_de_negocio.md
├── modelagem/
│   ├── original/
│   │   └── modelo_logico.md       # Mermaid
│   └── refinado/
│       └── modelo_logico.md
├── sql/
│   ├── original/
│   │   ├── 01_criacao_schema.sql
│   │   ├── 02_insercao_dados.sql
│   │   └── 03_consultas.sql
│   └── refinado/
│       ├── 01_criacao_schema.sql
│       ├── 02_insercao_dados.sql
│       └── 03_consultas.sql
├── testes/
│   ├── integridade_original.sql
│   ├── integridade_refinado.sql
│   └── resultados_testes.md
└── README.md
```

---

## Como executar

Use MySQL 8.0.16 ou superior com modo estrito, suporte a CHECK e permissões para criar bancos, tabelas, gatilhos e rotinas no ambiente de testes. A versão validada foi a 8.0.46.

1. Escolha uma instância de desenvolvimento onde os dois nomes de banco estejam livres. Os scripts de criação falham se o banco já existir. Interrompa ao primeiro erro.
2. Na pasta do modelo escolhido, execute `01_criacao_schema.sql` uma única vez e depois `02_insercao_dados.sql` em tabelas vazias. Se a carga falhar, encerre a sessão sem confirmar ou execute `ROLLBACK`.
3. Execute `03_consultas.sql` e o arquivo de integridade correspondente. Use uma sessão sem transação pendente. Os testes criam e removem a própria rotina e revertem os dados de cada caso.
4. Repita a sequência para o segundo banco, se desejar. As consultas e os testes podem ser repetidos sobre a carga original.

Exemplo para o cliente **mysql**, iniciado na raiz do projeto e já conectado à instância de desenvolvimento. Execute uma linha de cada vez, conferindo o resultado antes de avançar. O comando `SOURCE` pertence ao cliente de linha de comando. No Workbench, abra diretamente cada arquivo.

```text
SOURCE sql/original/01_criacao_schema.sql
SOURCE sql/original/02_insercao_dados.sql
SOURCE sql/original/03_consultas.sql
SOURCE testes/integridade_original.sql

SOURCE sql/refinado/01_criacao_schema.sql
SOURCE sql/refinado/02_insercao_dados.sql
SOURCE sql/refinado/03_consultas.sql
SOURCE testes/integridade_refinado.sql
```

---

## Testes e resultados

Os [testes do original](./testes/integridade_original.sql) e os [testes do refinado](./testes/integridade_refinado.sql) verificam inserções válidas e rejeições esperadas. Os **47 casos passaram**. Os quatro diagnósticos de conteúdo retornaram zero desvios.

O [relatório de validação](./testes/resultados_testes.md) reúne os códigos de erro, as contagens das consultas e a leitura de seis planos EXPLAIN. A auditoria foi feita em uma instância temporária. A integração com provedores e a operação concorrente de estoques ficam fora do escopo.

---

## Referências

Ullman, Widom e Codd fundamentam a modelagem relacional. Kimball e Inmon orientam a definição de granularidade e a consistência dos identificadores. As [referências](./docs/referencias.md) distinguem a base metodológica das fontes consultadas.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
