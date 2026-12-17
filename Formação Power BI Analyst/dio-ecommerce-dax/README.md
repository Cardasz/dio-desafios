# Modelagem Star Schema e Análise de Vendas — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é transformar uma base tabular única (`Financial Sample.xlsx`) em um modelo dimensional otimizado baseado em **Star Schema (Esquema em Estrela)**, aplicando técnicas de ETL no **Power Query (Linguagem M)**, organização em camadas e criação dinâmica de tabela calendário via **DAX**.

---

## Índice

1. [Organização das consultas no Power Query](#organização-das-consultas-no-power-query)
2. [Etapas de construção e transformação (ETL)](#etapas-de-construção-e-transformação-etl)
3. [Funções DAX utilizadas](#funções-dax-utilizadas)
4. [Modelagem Star Schema e evidências](#modelagem-star-schema-e-evidências)
5. [Tecnologias utilizadas](#tecnologias-utilizadas)
6. [Estrutura do repositório](#estrutura-do-repositório)
7. [Como visualizar](#como-visualizar)
8. [Autor](#autor)

---

## Organização das consultas no Power Query

As consultas foram estruturadas por **referência** a partir da base original e organizadas em **grupos (pastas)** seguindo boas práticas de Engenharia de BI:

- **`01 - Origem` (carga desabilitada):** `financials_origem` — consulta matriz mantida como camada de *staging*/backup para derivar todas as tabelas sem duplicar conexões com a fonte.
- **`02 - Dimensões`:** `D_Produtos`, `D_Produtos_Detalhes`, `D_Descontos` e `D_Detalhes`.
- **`03 - Fato`:** `F_Vendas`.

---

## Etapas de construção e transformação (ETL)

Todo o processo de preparação e normalização foi executado no **Editor do Power Query** e enriquecido com **DAX**:

1. **Geração de chaves na base matriz (`financials_origem`):**
   - **Chave Surrogate (`SK_ID`):** coluna de índice iniciando em `0` para identificar univocamente cada transação.
   - **Chave de Produto (`ID_Produto`):** coluna condicional mapeando os produtos para identificadores numéricos únicos (`Carretera` = `0`, `Montana` = `1`, `Paseo` = `2`, `Velo` = `3`, `VTT` = `4`, `Amarilla` = `5`).
2. **Criação da Dimensão de Produtos (`D_Produtos`):**
   - Uso de **Agrupar Por (Avançado)** sobre `ID_Produto` e `Product` para consolidar *Média de Unidades Vendidas*, *Média do Valor de Vendas*, *Mediana do Valor de Vendas*, *Valor Máximo de Venda* e *Valor Mínimo de Venda*.
3. **Derivação das dimensões complementares:**
   - **`D_Produtos_Detalhes`:** seleção dos atributos de precificação e volume por produto (`ID_Produto`, `Discount Band`, `Sale Price`, `Units Sold`, `Manufacturing Price`).
   - **`D_Descontos`:** mapeamento das faixas de desconto (`Discount Band`) e valores aplicados (`Discount`) por produto (`ID_Produto`).
   - **`D_Detalhes`:** extração dos atributos adicionais da venda (`SK_ID`, `Segment`, `Country`, `Gross Sales`, `COGS`, `Month Number`, `Month Name` e `Year`).
4. **Estruturação da Tabela Fato (`F_Vendas`):**
   - Seleção, renomeação e ordenação das métricas quantitativas e chaves estrangeiras (`SK_ID`, `ID_Produto`, `Produto`, `Units Sold`, `Sale Price`, `Discount Band`, `Segment`, `Country`, `Sales`, `Profit` e `Date`), com tipagem adequada dos campos.
5. **Criação da Dimensão Temporal (`D_Calendário` via DAX):**
   - Construção dinâmica do intervalo de datas com base na tabela fato utilizando `CALENDAR()`, `MIN()` e `MAX()`, enriquecida com colunas analíticas via `ADDCOLUMNS()`.

---

## Funções DAX utilizadas

Expressão DAX utilizada na geração da tabela `D_Calendário`:

```dax
D_Calendário = 
VAR DataMin = MIN(F_Vendas[Date])
VAR DataMax = MAX(F_Vendas[Date])
RETURN
ADDCOLUMNS(
    CALENDAR(DataMin, DataMax),
    "Ano", YEAR([Date]),
    "Mês Número", MONTH([Date]),
    "Mês Nome", FORMAT([Date], "mmmm", "pt-BR"),
    "Mês Abrev", FORMAT([Date], "mmm", "pt-BR"),
    "Trimestre", "T" & QUARTER([Date]),
    "Ano-Mês", FORMAT([Date], "YYYY-MM")
)
```

---

## Modelagem Star Schema e evidências

Na **Exibição de Modelo**, a tabela fato `F_Vendas` foi posicionada ao centro recebendo os filtros das dimensões por meio de relacionamentos de direção única:

- `D_Produtos[ID_Produto]` (`1`) → `F_Vendas[ID_Produto]` (`*`)
- `D_Calendário[Date]` (`1`) → `F_Vendas[Date]` (`*`)
- `D_Detalhes[SK_ID]` (`1`) → `F_Vendas[SK_ID]` (`1`)

### Organização no Power Query
![Power Query](./imagens/power-query.png)

### Diagrama Star Schema
![Star Schema](./imagens/star-schema.png)

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Microsoft Power BI Desktop e Power Query (M)** | Ingestão, colunas condicionais e de índice, agrupamento avançado, referências e grupos |
| **DAX (Data Analysis Expressions)** | Criação dinâmica de tabela calendário (`CALENDAR`, `ADDCOLUMNS`, `MIN`, `MAX`, `YEAR`, `MONTH`, `QUARTER`, `FORMAT`) |
| **Modelagem Dimensional (Star Schema)** | Separação entre tabela fato e dimensões e definição de chaves primárias/estrangeiras |

---

## Estrutura do repositório

```text
dio-ecommerce-dax/
├── dados/
│   └── Financial Sample.xlsx   # Base de dados tabular original utilizada no projeto
├── imagens/
│   ├── power-query.png         # Organização das consultas em grupos no Power Query
│   └── star-schema.png         # Diagrama final do modelo Star Schema no Power BI
├── E-commerce.pbit             # Template do projeto no Power BI Desktop
└── README.md                   # Documentação do projeto
```

---

## Como visualizar

1. Abra o template `E-commerce.pbit` no **Microsoft Power BI Desktop**.
2. Caso solicitado, aponte a fonte de dados para `./dados/Financial Sample.xlsx` para carregar as consultas e inspecionar o modelo dimensional.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
