# Modelagem Star Schema e Análise de Vendas — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é transformar uma base tabular única (`Financial Sample.xlsx`) em um modelo dimensional otimizado baseado em **Star Schema (Esquema em Estrela)**, aplicando técnicas de ETL no **Power Query (Linguagem M)**, organização em camadas e criação dinâmica de tabela calendário via **DAX**.

---

## Estrutura do Repositório

Para manter o projeto organizado e de fácil navegação, o repositório segue a estrutura abaixo:

```text
📦 dio-ecommerce-dax
 ┣ 📂 dados
 ┃ ┗ 📜 Financial Sample.xlsx       # Base de dados tabular original utilizada no projeto
 ┣ 📂 imagens
 ┃ ┣ 🖼️ power-query.png             # Captura: Organização das consultas em grupos no Power Query
 ┃ ┗ 🖼️ star-schema.png             # Captura: Diagrama final do modelo Star Schema no Power BI
 ┣ 📊 E-commerce.pbit               # Template do projeto no Power BI Desktop
 ┗ 📜 README.md                     # Documentação do projeto
```

---

## Organização das Consultas no Power Query

As consultas foram estruturadas por **referência** a partir da base original e organizadas em **grupos (pastas)** seguindo boas práticas de Engenharia de BI:

- **`01 - Origem` (carga desabilitada):** `financials_origem` — consulta matriz mantida como camada de *staging*/backup para derivar todas as tabelas sem duplicar conexões com a fonte.
- **`02 - Dimensões`:** `D_Produtos`, `D_Produtos_Detalhes`, `D_Descontos` e `D_Detalhes`.
- **`03 - Fato`:** `F_Vendas`.

---

## Etapas de Construção e Transformação (ETL)

Todo o processo de preparação e normalização foi executado no **Editor do Power Query** e enriquecido com **DAX**:

1. **Geração de Chaves na Base Matriz (`financials_origem`):**
   - **Chave Surrogate (`SK_ID`):** Criação de coluna de índice iniciando em `0` para identificar univocamente cada transação.
   - **Chave de Produto (`ID_Produto`):** Criação de coluna condicional mapeando os produtos para identificadores numéricos únicos (`Carretera` = `0`, `Montana` = `1`, `Paseo` = `2`, `Velo` = `3`, `VTT` = `4`, `Amarilla` = `5`).
2. **Criação da Dimensão de Produtos (`D_Produtos`):**
   - Utilização do recurso **Agrupar Por (Avançado)** sobre `ID_Produto` e `Product` para consolidar indicadores estatísticos: *Média de Unidades Vendidas*, *Média do Valor de Vendas*, *Mediana do Valor de Vendas*, *Valor Máximo de Venda* e *Valor Mínimo de Venda*.
3. **Derivação das Dimensões Complementares:**
   - **`D_Produtos_Detalhes`:** Seleção dos atributos de precificação e volume por produto (`ID_produtos`, `Discount Band`, `Sale Price`, `Units Sold`, `Manufacturing Price`).
   - **`D_Descontos`:** Mapeamento das faixas de desconto (`Discount Band`) e valores aplicados (`Discount`) por produto (`ID_Produto`).
   - **`D_Detalhes`:** Extração dos atributos adicionais da venda não contemplados nas demais dimensões (`SK_ID`, `Segment`, `Country`, `Gross Sales`, `COGS`, `Month Number`, `Month Name` e `Year`).
4. **Estruturação da Tabela Fato (`F_Vendas`):**
   - Seleção, renomeação e ordenação das métricas quantitativas e chaves estrangeiras (`SK_ID`, `ID_Produto`, `Produto`, `Units Sold`, `Sale Price`, `Discount Band`, `Segment`, `Country`, `Sales`, `Profit` e `Date`), com tipagem adequada dos campos.
5. **Criação da Dimensão Temporal (`D_Calendário` via DAX):**
   - Construção dinâmica do intervalo de datas com base na tabela fato utilizando `CALENDAR()`, `MIN()` e `MAX()`, enriquecida com colunas analíticas de ano, mês e trimestre via `ADDCOLUMNS()`.

---

## Funções DAX Utilizadas

Para a geração da tabela `D_Calendário`, foram utilizadas as seguintes expressões DAX:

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

## Modelagem Star Schema e Evidências

Na **Exibição de Modelo**, a tabela fato `F_Vendas` foi posicionada ao centro recebendo os filtros das dimensões por meio de relacionamentos de direção única:

- `D_Produtos[ID_Produto]` (`1`) $\rightarrow$ `F_Vendas[ID_Produto]` (`*`)
- `D_Calendário[Date]` (`1`) $\rightarrow$ `F_Vendas[Date]` (`*`)
- `D_Detalhes[SK_ID]` (`1`) $\rightarrow$ `F_Vendas[SK_ID]` (`1`)

### Capturas de Tela

#### Organização no Power Query
![Power Query](./imagens/power-query.png)

#### Diagrama Star Schema
![Star Schema](./imagens/star-schema.png)

---

## Ferramentas e Conceitos Aplicados

- **Microsoft Power BI Desktop & Power Query (M):** Ingestão de dados, criação de colunas condicionais e de índice, agrupamento avançado, consultas por referência e organização em grupos.
- **DAX (Data Analysis Expressions):** Criação dinâmica de tabela calendário (`CALENDAR`, `ADDCOLUMNS`, `MIN`, `MAX`, `YEAR`, `MONTH`, `QUARTER`, `FORMAT`).
- **Modelagem Dimensional (Star Schema):** Separação entre tabela fato e dimensões, definição de chaves primárias/estrangeiras e boas práticas de relacionamento.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**  
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
