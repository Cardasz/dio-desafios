# Formação Power BI Analyst — Desafios de Projeto (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![UX Design](https://img.shields.io/badge/UX_Design-7B2CBF?style=for-the-badge&logo=figma&logoColor=white)
![dbdiagram.io](https://img.shields.io/badge/dbdiagram.io-DBML-2C3E50?style=for-the-badge&logo=diagramsdotnet&logoColor=white)

Repositório central dedicado aos **Desafios de Projeto** desenvolvidos durante a **Formação Power BI Analyst da DIO (Digital Innovation One)**. Reúne soluções práticas de **Business Intelligence (BI)**, abrangendo ingestão, limpeza e transformação de dados (ETL), modelagem dimensional (*Star Schema*), cálculos analíticos em DAX, design de **UI/UX** e criação de dashboards dinâmicos com recursos avançados de *Analytics* e *Data Storytelling*.

> [Voltar ao repositório principal](../README.md)

---

## Índice

1. [Estrutura geral do repositório](#estrutura-geral-do-repositório)
2. [Índice de desafios concluídos](#índice-de-desafios-concluídos)
3. [Detalhamento dos projetos](#detalhamento-dos-projetos)
4. [Competências e ferramentas consolidadas](#competências-e-ferramentas-consolidadas)
5. [Autor](#autor)

---

## Estrutura geral do repositório

```text
Formação Power BI Analyst/
├── dio-corporativo-integracao-mysql-azure/   # ETL corporativo, modelagem relacional e integração MySQL/Azure
├── dio-dashboard-gerencial/                  # Relatório financeiro com foco em UI/UX, contraste e navegabilidade
├── dio-dashboard-relatorios-dinamicos/       # Dashboard dinâmico (9 páginas) com Play Axis, Clusters, Outliers e Metas
├── dio-dashboard-vendas-lucro/               # Dashboard multipáginas de Vendas, Lucro, Cascata e Diagrama de Sankey
├── dio-ecommerce-dax/                        # Transformação em Star Schema via Power Query e tabela calendário DAX
├── dio-powerbi-sales-report/                 # Dashboard interativo de Vendas, Lucros e Storytelling com Dados
├── dio-star-schema/                          # Modelagem Dimensional (Star Schema / DBML) de contexto universitário
└── README.md                                 # Documentação centralizada dos desafios
```

---

## Índice de desafios concluídos

| # | Desafio de Projeto | Principais Tecnologias e Conceitos | Pasta |
| :-: | :--- | :--- | :--- |
| **01** | **Análise de Vendas e Lucro (Sales Report)** | Power BI, Storytelling, Bookmarks, Árvore de Decomposição, Mapas | [`/dio-powerbi-sales-report`](./dio-powerbi-sales-report/README.md) |
| **02** | **Integração e Transformação Corporativa (MySQL e Azure)** | Power Query (ETL), MySQL, Azure, *Self-Merge*, Agrupamentos, Cardinalidade `1:*` | [`/dio-corporativo-integracao-mysql-azure`](./dio-corporativo-integracao-mysql-azure/README.md) |
| **03** | **Modelagem Star Schema e Análise de Vendas com DAX** | Power Query (M), DAX (`CALENDAR`, `ADDCOLUMNS`), Camadas ETL, Star Schema | [`/dio-ecommerce-dax`](./dio-ecommerce-dax/README.md) |
| **04** | **Modelagem Dimensional Universitária (Star Schema)** | Modelagem Kimball, DBML (`dbdiagram.io`), Desnormalização, Fato e Dimensões | [`/dio-star-schema`](./dio-star-schema/README.md) |
| **05** | **Relatório Financeiro com Foco em UX (Dashboard Gerencial)** | UI/UX para BI, Proporção Áurea, Contraste, Menu Lateral, Estados de Botões | [`/dio-dashboard-gerencial`](./dio-dashboard-gerencial/README.md) |
| **06** | **Dashboard de Vendas e Lucro (Multipáginas e Sankey)** | Bookmarks, Árvore de Decomposição, Cascata (*Waterfall*), Diagrama de Sankey | [`/dio-dashboard-vendas-lucro`](./dio-dashboard-vendas-lucro/README.md) |
| **07** | **Dashboard de Relatórios Dinâmicos (Analytics Avançado)** | *Play Axis*, *Clusters*, *Outliers*, *Buckets*, *Bullet Chart*, *Ribbon*, *Trend Line* | [`/dio-dashboard-relatorios-dinamicos`](./dio-dashboard-relatorios-dinamicos/README.md) |

---

## Detalhamento dos projetos

### Análise de Vendas e Lucro (`dio-powerbi-sales-report`)

Dashboard analítico desenvolvido a partir da base `Financial_Sample.xlsx` para monitorar vendas (`118,73 Mi`), lucros (`16,89 Mi`), descontos e custos (COGS) ao longo do tempo, segmentados por produtos, países e mercados.

- **Destaques:**
  - Estruturação em **3 páginas interativas** (*Sales Report*, *Report de Lucro Detalhado* e *Distribuição Geográfica*).
  - Uso de **Indicadores (Bookmarks)** e botões dinâmicos para alternância de visuais (*Bar/Pie Chart* e *Treemap/Map*) e limpeza rápida de filtros.
  - Análise hierárquica de lucratividade com **Árvore de Decomposição** e evolução trimestral em **Gráfico de Cascata (*Waterfall*)**.
- [Acessar documentação completa](./dio-powerbi-sales-report/README.md)

### Integração e Transformação de Dados Corporativos (`dio-corporativo-integracao-mysql-azure`)

Pipeline completo de ingestão, limpeza e modelagem relacional da base corporativa `azure_company`, preparando as tabelas para futuras análises em Modelo Estrela.

- **Destaques:**
  - Organização das consultas no Power Query em camadas (`01_Staging`, `02_Dimensoes` e `03_Fatos_e_Agregacoes`).
  - Tratamento de nulos hierárquicos, divisão complexa de endereços preservando nomes compostos e operações de **Mescla (*Left Outer* e *Self-Merge*)** entre colaboradores, gerentes e departamentos.
  - Criação da dimensão única de localização (`Store`) e definição de relacionamentos `1:*` de direção única.
- [Acessar documentação completa](./dio-corporativo-integracao-mysql-azure/README.md)

### Modelagem Star Schema e Análise de Vendas com DAX (`dio-ecommerce-dax`)

Conversão de uma base tabular única (`Financial Sample.xlsx`) em um **Esquema em Estrela** otimizado utilizando referências no Power Query e expressões DAX.

- **Destaques:**
  - Estruturação em camadas (`01 - Origem`, `02 - Dimensões`, `03 - Fato`) com criação de *Surrogate Keys* (`SK_ID`), colunas condicionais e agrupamentos estatísticos avançados (`D_Produtos`).
  - Criação dinâmica da tabela `D_Calendário` em **DAX** (`CALENDAR`, `ADDCOLUMNS`, `MIN`, `MAX`, `FORMAT`) baseada no intervalo da tabela fato `F_Vendas`.
  - Template `.pbit` disponível no diretório para reprodução do modelo.
- [Acessar documentação completa](./dio-ecommerce-dax/README.md)

### Modelagem Dimensional Universitária — Star Schema (`dio-star-schema`)

Transformação de um banco de dados relacional operacional (OLTP) de uma universidade em um diagrama dimensional analítico (OLAP), tendo o **Professor** como objeto central de estudo.

- **Destaques:**
  - Desenho da arquitetura em **DBML** no `dbdiagram.io` seguindo a metodologia **Kimball**.
  - Estrutura composta por **1 Tabela Fato** (`Fato_Atividade_Docente`) e **5 Tabelas Dimensão** (`Dim_Professor`, `Dim_Departamento`, `Dim_Curso`, `Dim_Disciplina` e `Dim_Data`).
  - Desnormalização de pré-requisitos na dimensão de disciplinas para evitar estrutura *Snowflake* e criação de granularidade temporal completa.
- [Acessar documentação completa](./dio-star-schema/README.md)

### Relatório Financeiro com Foco em UX (`dio-dashboard-gerencial`)

Reformulação de um relatório financeiro aplicando fundamentos de **UI/UX Design** para elevar a legibilidade, a hierarquia visual e a experiência de navegação gerencial.

- **Destaques:**
  - Aplicação dos 4 pilares de UX para BI: **Posicionamento**, **Contraste**, **Proporção Áurea** e **Segmentação dos Dados**.
  - Menu lateral fixo de navegabilidade com estilização personalizada para estados de interação (*Padrão*, *Hover* e *Selecionado*).
  - Alternância dinâmica de gráficos no mesmo espaço visual via **Bookmarks** e sincronização de filtros entre páginas.
- [Acessar documentação completa](./dio-dashboard-gerencial/README.md)

### Dashboard de Vendas e Lucro (`dio-dashboard-vendas-lucro`)

Relatório gerencial multipáginas focado na análise detalhada de vendas, vendas brutas (*Gross Sales*), lucro, custos (COGS) e descontos, com navegação integrada.

- **Destaques:**
  - Estruturação em **4 páginas integradas**: *Sales Report*, *Report de Lucro Detalhado*, *Report de Vendas Detalhado* e *Análise de Fluxo*.
  - Comparativo temporal entre vendas líquidas e brutas com matriz trimestral dinâmica (`2013` x `2014`) e gráfico combinado.
  - Visualização avançada de relacionamento entre **Países** e **Segmentos** utilizando o **Diagrama de Sankey**.
- [Acessar documentação completa](./dio-dashboard-vendas-lucro/README.md)

### Dashboard de Relatórios Dinâmicos (`dio-dashboard-relatorios-dinamicos`)

Solução analítica completa em **9 páginas integradas**, combinando interatividade temporal, acompanhamento de metas e recursos estatísticos avançados do Power BI.

- **Destaques:**
  - Controles de reprodução temporal (**Play Axis**) por trimestre e mês para animar visuais e gráficos de dispersão.
  - Recursos de *Analytics* e estatística: **Clusterização automática**, detecção de **Outliers**, criação de **Buckets** (histogramas), filtros **Top N**, agrupamentos customizados e **Linha de Tendência** (*Trend Line*).
  - Visuais avançados incluindo **Bullet Chart** (Metas por País), **Ribbon Chart**, **Árvore de Decomposição**, **Waterfall** e **Diagrama de Sankey**.
- [Acessar documentação completa](./dio-dashboard-relatorios-dinamicos/README.md)

---

## Competências e ferramentas consolidadas

- **Business Intelligence e Visualização:** Microsoft Power BI Desktop, *Data Storytelling*, KPIs, *Bookmarks*, *Play Axis*, Árvore de Decomposição, *Waterfall*, *Ribbon Chart*, *Bullet Chart* e Diagrama de Sankey.
- **Analytics e Estatística no Power BI:** Clusterização (*Clusters*), detecção de *Outliers*, histogramas (*Buckets*), agrupamentos customizados, filtros *Top N* e linhas de tendência (*Trend Lines*).
- **UI/UX para Dashboards:** Hierarquia visual, contraste, proporção áurea, menus de navegação, microinterações em botões e limpeza rápida de filtros.
- **Engenharia de Dados e ETL:** Power Query (Linguagem M), organização em *Staging*/Dimensões/Fatos, *Merge* (*Left Outer* / *Self-Merge*), *Group By*, tratamento de tipos e higienização de dados.
- **Modelagem e Linguagens:** Modelagem Dimensional (*Star Schema* / Kimball), DAX (*Data Analysis Expressions*), SQL (MySQL) e DBML (`dbdiagram.io`).

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
