# Dashboard de Vendas e Lucro — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Data Visualization](https://img.shields.io/badge/Data_Visualization-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Business Intelligence](https://img.shields.io/badge/Business_Intelligence-217346?style=for-the-badge&logo=powerbi&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é construir um relatório interativo e multipáginas no **Power BI Desktop** para análise gerencial de **Vendas**, **Lucro**, **Custos (COGS)** e **Descontos**, explorando recursos avançados de navegação, *bookmarks* (indicadores), botões dinâmicos e visuais analíticos (Árvore de Decomposição, Gráfico de Cascata e Diagrama de Sankey).

---

## Índice

1. [Páginas e funcionalidades do relatório](#páginas-e-funcionalidades-do-relatório)
2. [Capturas de tela](#capturas-de-tela)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Estrutura do repositório](#estrutura-do-repositório)
5. [Como visualizar](#como-visualizar)
6. [Autor](#autor)

---

## Páginas e funcionalidades do relatório

O dashboard foi estruturado em **4 páginas integradas**, contando com menu de navegação superior, botão de retorno (*Home Page* / Voltar) e filtros interativos:

### 1. Sales Report (Página Inicial)
Visão executiva consolidada com os principais indicadores de desempenho (KPIs) e segmentações:
- **Cartões de KPI:** Total de Vendas (`118,73 Mi`), Unidades Vendidas (`1,13 Mi`), Soma de Discounts (`9,21 Mi`) e Soma de COGS (`101,83 Mi`).
- **Filtros e interatividade:** segmentação por intervalo de datas (`01/09/2013` a `01/12/2014`) e botão para limpeza rápida de filtros.
- **Vendas por Período:** gráfico de área demonstrando a evolução mensal das vendas.
- **Vendas por Segmento:** gráfico de rosca com botões dinâmicos (*bookmarks*) para alternar entre **Bar Chart** e **Pie Chart**.
- **Sales x Produto:** gráfico de barras horizontais ranqueando o faturamento por produto (*Paseo, VTT, Velo, Amarilla, Montana e Carretera*).
- **Sales x Country:** treemap com botões dinâmicos para alternar entre **Treemap** e **Map Chart**.

### 2. Report de Lucro Detalhado
Análise aprofundada da rentabilidade por período, país e segmento:
- **Filtro de Ano:** segmentação em botões para alternar rapidamente entre `2013` e `2014`.
- **Árvore de Decomposição (Decomposition Tree):** detalhamento hierárquico da *Soma de Profit* (`16,89 Mi`) por **Ano** e **País** (*Canada, France, Germany, Mexico e United States of America*).
- **Soma de Profit por Segment:** treemap evidenciando a representatividade de cada segmento (*Government, Small Business, Channel Partners e Midmarket*).
- **Soma de Profit por Trimestre:** gráfico de cascata (*Waterfall*) demonstrando a contribuição trimestral (*Trim 1* a *Trim 4*) para o lucro total.

### 3. Report de Vendas Detalhado
Comparativo temporal entre vendas líquidas, vendas brutas e lucro:
- **Vendas por Período:** gráfico de área comparando a evolução mensal de *Soma de Sales* e *Soma de Profit*.
- **Matriz Trimestral:** tabela consolidada comparando resultados por trimestre entre `2013` e `2014`, com totalizadores dinâmicos.
- **Vendas e Gross x Período:** gráfico combinado (colunas e linha) relacionando *Soma de Sales* e *Soma de Gross Sales* por mês, ordenado por volume de faturamento.

### 4. Análise de Fluxo (Sankey)
Visualização avançada de relacionamento entre dimensões:
- **Diagrama de Sankey:** exibe o fluxo de *Soma de Sales* e *Contagem de Ano* conectando os **Países** (*Mexico, Germany, France, Canada e United States of America*) aos respectivos **Segmentos** (*Channel Partners, Midmarket, Enterprise, Small Business e Government*).

---

## Capturas de tela

### Sales Report (Home Page)
![Sales Report](./imagens/01.png)

### Report de Lucro Detalhado
![Report de Lucro Detalhado](./imagens/02.png)

### Report de Vendas Detalhado
![Report de Vendas Detalhado](./imagens/03.png)

### Diagrama de Sankey (Country x Segment)
![Diagrama de Sankey](./imagens/04.png)

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Microsoft Power BI Desktop** | Construção de relatórios multipáginas e padronização visual |
| **UX/UI e Navegação** | Botões de navegação entre páginas, *bookmarks* e limpeza rápida de filtros |
| **Visualização de Dados Avançada** | Árvore de Decomposição, *Waterfall*, gráfico combinado, Treemap e Diagrama de Sankey |
| **Análise Financeira e Comercial** | Acompanhamento de *Sales*, *Gross Sales*, *Profit*, *COGS*, *Discounts* e *Units Sold* |

---

## Estrutura do repositório

```text
dio-dashboard-vendas-lucro/
├── imagens/
│   ├── 01.png                     # Página Inicial (Sales Report)
│   ├── 02.png                     # Report de Lucro Detalhado
│   ├── 03.png                     # Report de Vendas Detalhado
│   └── 04.png                     # Análise de Fluxo (Diagrama de Sankey)
├── dashboard-vendas-lucro.pbix    # Arquivo do projeto no Power BI Desktop
└── README.md                      # Documentação do projeto
```

---

## Como visualizar

1. Abra `dashboard-vendas-lucro.pbix` no **Microsoft Power BI Desktop**.
2. Utilize o menu superior e os botões de *bookmarks* (`Ctrl + Clique`) para explorar as quatro páginas e alternar os visuais.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
