# Dashboard de Vendas e Lucro — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Data Visualization](https://img.shields.io/badge/Data_Visualization-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Business Intelligence](https://img.shields.io/badge/Business_Intelligence-217346?style=for-the-badge&logo=powerbi&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é construir um relatório interativo e multipáginas no **Power BI Desktop** para análise gerencial de **Vendas**, **Lucro**, **Custos (COGS)** e **Descontos**, explorando recursos avançados de navegação, *bookmarks* (indicadores), botões dinâmicos e visuais analíticos (como Árvore de Decomposição, Gráfico de Cascata e Diagrama de Sankey).

---

## Estrutura do Repositório

Para manter o projeto organizado e de fácil navegação, o repositório segue a estrutura abaixo:

```text
📦 dio-dashboard-vendas-lucro
 ┣ 📂 imagens
 ┃ ┣ 🖼️ 01.png                     # Captura: Página Inicial (Sales Report)
 ┃ ┣ 🖼️ 02.png                     # Captura: Report de Lucro Detalhado
 ┃ ┣ 🖼️ 03.png                     # Captura: Report de Vendas Detalhado
 ┃ ┗ 🖼️ 04.png                     # Captura: Análise de Fluxo (Diagrama de Sankey)
 ┣ 📊 dashboard-vendas-lucro.pbix  # Arquivo do projeto no Power BI Desktop
 ┗ 📜 README.md                    # Documentação do projeto
```

---

## Páginas e Funcionalidades do Relatório

O dashboard foi estruturado em **4 páginas integradas**, contando com menu de navegação superior, botão de retorno (*Home Page* / Voltar) e filtros interativos:

### 1. Sales Report (Página Inicial)
Visão executiva consolidada com os principais indicadores de desempenho (KPIs) e segmentações:
- **Cartões de KPI:** Total de Vendas (`118,73 Mi`), Unidades Vendidas (`1,13 Mi`), Soma de Discounts (`9,21 Mi`) e Soma de COGS (`101,83 Mi`).
- **Filtros e Interatividade:** Segmentação por intervalo de datas (`01/09/2013` a `01/12/2014`) e botão para limpeza rápida de filtros.
- **Vendas por Período:** Gráfico de área demonstrando a evolução mensal das vendas.
- **Vendas por Segmento:** Gráfico de rosca com botões dinâmicos (*bookmarks*) para alternar entre **Bar Chart** e **Pie Chart**.
- **Sales x Produto:** Gráfico de barras horizontais ranqueando o faturamento por produto (*Paseo, VTT, Velo, Amarilla, Montana e Carretera*).
- **Sales x Country:** Treemap com botões dinâmicos para alternar entre **Treemap** e **Map Chart**.

### 2. Report de Lucro Detalhado
Análise aprofundada da rentabilidade por período, país e segmento:
- **Filtro de Ano:** Segmentação em botões para alternar rapidamente entre `2013` e `2014`.
- **Árvore de Decomposição (Decomposition Tree):** Detalhamento hierárquico da *Soma de Profit* (`16,89 Mi`) por **Ano** e **País** (*Canada, France, Germany, Mexico e United States of America*).
- **Soma de Profit por Segment:** Treemap evidenciando a representatividade de cada segmento (*Government, Small Business, Channel Partners e Midmarket*).
- **Soma de Profit por Trimestre:** Gráfico de cascata (*Waterfall*) demonstrando a contribuição trimestral (*Trim 1* a *Trim 4*) para o lucro total.

### 3. Report de Vendas Detalhado
Comparativo temporal entre vendas líquidas, vendas brutas e lucro:
- **Vendas por Período:** Gráfico de área comparando a evolução mensal de *Soma de Sales* e *Soma de Profit*.
- **Matriz Trimestral:** Tabela consolidada comparando os resultados por trimestre entre `2013` e `2014`, com totalizadores dinâmicos.
- **Vendas e Gross x Período:** Gráfico combinado (colunas e linha) relacionando *Soma de Sales* e *Soma de Gross Sales* por mês, ordenado por volume de faturamento.

### 4. Análise de Fluxo (Sankey)
Visualização avançada de relacionamento entre dimensões:
- **Diagrama de Sankey:** Exibe o fluxo de *Soma de Sales* e *Contagem de Ano* conectando os **Países** (*Mexico, Germany, France, Canada e United States of America*) aos respectivos **Segmentos** (*Channel Partners, Midmarket, Enterprise, Small Business e Government*).

---

## Capturas de Tela

### Sales Report (Home Page)
![Sales Report](./imagens/01.png)

### Report de Lucro Detalhado
![Report de Lucro Detalhado](./imagens/02.png)

### Report de Vendas Detalhado
![Report de Vendas Detalhado](./imagens/03.png)

### Diagrama de Sankey (Country x Segment)
![Diagrama de Sankey](./imagens/04.png)

---

## Ferramentas e Conceitos Aplicados

- **Microsoft Power BI Desktop:** Construção de relatórios multipáginas, design de layout responsivo e padronização visual.
- **UX/UI e Navegação:** Uso de botões de navegação entre páginas, *bookmarks* (indicadores) para alternância de gráficos e botão de limpeza de filtros.
- **Visualização de Dados Avançada:** Aplicação de Árvore de Decomposição, Gráfico de Cascata (*Waterfall*), Gráfico Combinado (Colunas e Linha), Treemap e visual personalizado de **Sankey**.
- **Análise Financeira e Comercial:** Acompanhamento de métricas de *Sales*, *Gross Sales*, *Profit*, *COGS*, *Discounts* e *Units Sold*.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**  
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
