# Dashboard de Relatórios Dinâmicos — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Data Visualization](https://img.shields.io/badge/Data_Visualization-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![Business Intelligence](https://img.shields.io/badge/Business_Intelligence-217346?style=for-the-badge&logo=powerbi&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é construir um relatório interativo, dinâmico e multipáginas no **Power BI Desktop** para análise gerencial de **Vendas**, **Lucro**, **Custos (COGS)**, **Descontos** e **Unidades Vendidas**, explorando recursos avançados de navegação, *bookmarks* (indicadores), *Play Axis*, agrupamentos, clusterização, detecção de *outliers* e visuais analíticos avançados.

---

## Estrutura do Repositório

Para manter o projeto organizado e de fácil navegação, o repositório segue a estrutura abaixo:

```text
📦 dio-dashboard-relatorios-dinamicos
 ┣ 📂 imagens
 ┃ ┣ 🖼️ 01.png                             # Captura: Análise de Lucro Detalhada
 ┃ ┣ 🖼️ 02.png                             # Captura: Análise de Vendas e Gross Sales
 ┃ ┣ 🖼️ 03.png                             # Captura: Análise Trimestral e Dinâmica por País
 ┃ ┣ 🖼️ 04.png                             # Captura: Análise Top N, Buckets e Produtos
 ┃ ┣ 🖼️ 05.png                             # Captura: Metas por País e Comparativo EUA x Total
 ┃ ┣ 🖼️ 06.png                             # Captura: Outliers e Top 3 Produtos
 ┃ ┣ 🖼️ 07.png                             # Captura: Clusterização, Agrupamentos e Sazonalidade
 ┃ ┣ 🖼️ 08.png                             # Captura: Diagrama de Sankey e Correlação
 ┃ ┗ 🖼️ Home.png                           # Captura: Página Inicial (Sales Report)
 ┣ 📊 dashboard-relatorios-dinamicos.pbix  # Arquivo do projeto no Power BI Desktop
 ┗ 📜 README.md                            # Documentação do projeto
```

---

## Páginas e Funcionalidades do Relatório

O dashboard foi estruturado em **9 páginas integradas**, contando com navegação fluida, botão de retorno (*Home Page*), controles de reprodução temporal (*Play Axis*) e filtros interativos:

### 1. Sales Report (`Home.png` — Página Inicial)
Visão executiva consolidada com os principais indicadores de desempenho (KPIs) e segmentações:
- **Controles e Filtros:** Eixo de reprodução (*Play Axis*) por **Trimestre**, filtro por intervalo de datas (`01/09/2013` a `01/12/2014`) e botão para limpeza rápida de filtros.
- **Cartões de KPI:** Total de Vendas (`118,73 Mi`), Unidades Vendidas (`1,13 Mi`), Soma de Discounts (`9,21 Mi`) e Soma de COGS (`101,83 Mi`).
- **Vendas por Período:** Gráfico de área demonstrando a evolução mensal das vendas.
- **Vendas por Segmento:** Gráfico de rosca com botões dinâmicos (*bookmarks*) para alternar entre **Bar Chart** e **Pie Chart** (destaque para *Government* com `44,22%` e *Small Business* com `35,74%`).
- **Sales x Produto:** Gráfico de barras horizontais ranqueando o faturamento por produto (*Paseo, VTT, Velo, Amarilla, Montana e Carretera*).
- **Sales x Country:** Treemap com botões dinâmicos para alternar entre **Treemap** e **Map Chart**.

### 2. Análise de Lucro Detalhada (`01.png`)
Análise aprofundada da rentabilidade por período, país e segmento:
- **Filtro de Ano:** Segmentação em botões para alternar rapidamente entre `2013` e `2014`.
- **Árvore de Decomposição (Decomposition Tree):** Detalhamento hierárquico da *Soma de Profit* (`16.893.702,26`) por **Ano** (`2013`: `3,88 Mi` | `2014`: `13,02 Mi`) e **País** (*Canada, France, Germany, Mexico e United States of America*).
- **Soma de Profit por Segment:** Treemap evidenciando a representatividade de cada segmento.
- **Soma de Profit por Trimestre:** Gráfico de cascata (*Waterfall*) demonstrando a contribuição trimestral (*Trim 1* a *Trim 4*) para o lucro total.

### 3. Análise de Vendas e Gross Sales (`02.png`)
Comparativo temporal entre vendas líquidas, vendas brutas e lucro:
- **Vendas por Período:** Gráfico de área comparando a evolução mensal de *Soma de Sales* e *Soma de Profit*.
- **Matriz Trimestral:** Tabela consolidada comparando os resultados por trimestre entre `2013` e `2014`, com totalizadores dinâmicos (`16.893.702,26`).
- **Vendas e Gross x Período:** Gráfico combinado (colunas e linha) relacionando *Soma de Sales* e *Soma de Gross Sales* por mês, ordenado por volume de faturamento (pico de `22 Mi` em outubro).

### 4. Análise Trimestral e Dinâmica por País (`03.png`)
Visão evolutiva de segmentos e comportamento multidimensional por país:
- **Soma de Profit e Soma de Sales por Trimestre:** Gráfico de área comparando o crescimento conjunto de vendas e lucro do *Trim 1* ao *Trim 4*.
- **Soma de Sales por Trimestre e Segment:** Gráfico de faixa de opções (*Ribbon Chart*) exibindo a mudança de posição e volume dos segmentos ao longo dos trimestres (com *Government* atingindo `25 Mi` e *Small Business* `16 Mi` no *Trim 4*).
- **Dispersão Animada por País e Mês:** Gráfico de dispersão (*Scatter Plot*) com *Play Axis* mensal relacionando *Soma de Sales*, *Soma de Profit* e *Soma de Units Sold* (tamanho da bolha) por país.

### 5. Análise Top N, Buckets e Produtos (`04.png`)
Foco nos melhores desempenhos e distribuição de volumes:
- **Top 5 Meses (Temporal e Empilhado):** Gráficos de área e barras horizontais destacando os 5 meses de maior faturamento (*junho, setembro, outubro, novembro e dezembro*).
- **Top N Máx Sold e TOP 3 - Country:** Cartão de destaque (`4 Mil` / máximo de `4.492,50` no segmento *Government*) acompanhado pelo ranking dos 3 principais países (*United States of America, Canada e France*).
- **Soma de Units Sold por Buckets:** Histograma distribuindo o volume de unidades vendidas em faixas (*bins/buckets*).
- **Units Sold por Produto:** Gráfico de barras horizontais com formatação condicional destacando a liderança do produto *Paseo*.

### 6. Metas por País e Comparativo EUA x Total (`05.png`)
Acompanhamento de metas comerciais e participação de mercado:
- **Soma de Sales e Meta por Country:** Gráfico de marcador (*Bullet Chart*) comparando o faturamento realizado com a **Meta** e faixas de desempenho (*Band 1, Band 2 e Band 3*) para cada país.
- **EUA x Total de Vendas por Mês:** Gráfico combinado contrastando o volume mensal de vendas dos *United States of America* frente ao faturamento total consolidado.

### 7. Outliers e Top 3 Produtos (`06.png`)
Identificação de anomalias e concentração de vendas no portfólio:
- **Play Axis Mensal:** Controle global no cabeçalho para animar os visuais da página mês a mês.
- **Análise de Outliers por Produto:** Gráfico de dispersão evidenciando o produto *Paseo* como um *outlier* positivo destacado em vendas.
- **Dispersão Dinâmica de Produtos:** Relacionamento mensal entre *Soma de Sales*, *Soma de Units Sold* e *Soma de Profit* por produto.
- **Soma de Sales e TOP3 PRODUCT por Country:** Colunas empilhadas comparando o faturamento total com a fatia gerada pelos 3 produtos líderes em cada país.
- **TOP3 PRODUCT:** Ranking horizontal dos 3 produtos de maior desempenho (*Paseo, VTT e Velo*) com escala de cores por contagem de registros.

### 8. Clusterização, Agrupamentos e Sazonalidade (`07.png`)
Segmentação analítica avançada e recortes temporais/geográficos:
- **Clusterização de Lucro:** Gráfico de dispersão aplicando agrupamento automático (*Cluster1, Cluster2 e Cluster3*) sobre *Soma de Units Sold* e *Soma de Sales* por *Profit*.
- **Vendas por País e Continentes:** Colunas agrupadas categorizando os países em *América do Norte*, *Europa* e *Outro*.
- **Sazonalidade (Mês e Semestres):** Gráficos de colunas evidenciando a distribuição mensal e a forte concentração de vendas no *Segundo Semestre*.
- **Segmentos Agrupados:** Classificação comparando os segmentos de *Destaque* (*Government* e *Small Business*) frente aos demais (*Outro*).

### 9. Análise de Fluxo e Correlação (`08.png`)
Relacionamento entre dimensões e análise estatística:
- **Diagrama de Sankey (Country x Segment):** Visualização do fluxo de *Soma de Sales* conectando os **Países** aos respectivos **Segmentos**.
- **Correlação Units Sold x Sales:** Gráfico de dispersão mensal com **linha de tendência** (*Trend Line*), confirmando a forte correlação linear positiva entre unidades vendidas e receita.

---

## Capturas de Tela

### 1. Sales Report (Home Page)
![Sales Report](./imagens/Home.png)

### 2. Análise de Lucro Detalhada
![Análise de Lucro Detalhada](./imagens/01.png)

### 3. Análise de Vendas e Gross Sales
![Análise de Vendas e Gross Sales](./imagens/02.png)

### 4. Análise Trimestral e Dinâmica por País
![Análise Trimestral e Dinâmica por País](./imagens/03.png)

### 5. Análise Top N, Buckets e Produtos
![Análise Top N, Buckets e Produtos](./imagens/04.png)

### 6. Metas por País e Comparativo EUA x Total
![Metas por País e Comparativo EUA x Total](./imagens/05.png)

### 7. Outliers e Top 3 Produtos
![Outliers e Top 3 Produtos](./imagens/06.png)

### 8. Clusterização, Agrupamentos e Sazonalidade
![Clusterização, Agrupamentos e Sazonalidade](./imagens/07.png)

### 9. Diagrama de Sankey e Correlação
![Diagrama de Sankey e Correlação](./imagens/08.png)

---

## Ferramentas e Conceitos Aplicados

- **Microsoft Power BI Desktop:** Construção de relatórios multipáginas, design de layout padronizado e formatação condicional.
- **UX/UI e Navegação:** Botões de navegação (*Home Page*), *bookmarks* (indicadores) para alternância de visuais, botão de limpeza de filtros e *Play Axis* para animações temporais.
- **Analytics e Estatística no Power BI:** Clusterização automática (*Clusters*), detecção de *Outliers*, criação de *Buckets* (histogramas), agrupamentos customizados (continentes, semestres e segmentos), filtros *Top N* e linhas de tendência (*Trend Lines*).
- **Visualização de Dados Avançada:** Árvore de Decomposição, Gráfico de Cascata (*Waterfall*), Gráfico de Faixa de Opções (*Ribbon Chart*), Gráfico de Marcador (*Bullet Chart*), Gráfico de Dispersão Animado, Treemap e Diagrama de **Sankey**.
- **Análise Financeira e Comercial:** Acompanhamento de métricas de *Sales*, *Gross Sales*, *Profit*, *COGS*, *Discounts*, *Units Sold* e *Metas*.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**  
[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
