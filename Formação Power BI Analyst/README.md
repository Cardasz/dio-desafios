# 📊 Formação Power BI Analyst — Desafios de Projeto (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge&logo=microsoft&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![dbdiagram.io](https://img.shields.io/badge/dbdiagram.io-DBML-2C3E50?style=for-the-badge&logo=diagramsdotnet&logoColor=white)

Repositório central dedicado aos **Desafios de Projeto** desenvolvidos durante a **Formação Power BI Analyst da DIO (Digital Innovation One)**. Aqui estão reunidas soluções práticas de **Business Intelligence (BI)**, abrangendo desde a ingestão, limpeza e transformação de dados (ETL) até a modelagem dimensional (*Star Schema*), cálculos analíticos em DAX e criação de dashboards interativos com foco em *Data Storytelling*.

> 💡 **Repositório em constante evolução:** Este portfólio está estruturado de forma modular e será atualizado continuamente conforme novos desafios da formação forem concluídos.

---

## 🗂️ Estrutura Geral do Repositório

```text
📦 Formação Power BI Analyst
 ┣ 📂 dio-corporativo-integracao-mysql-azure   # ETL corporativo, modelagem relacional e integração MySQL/Azure
 ┣ 📂 dio-ecommerce-dax                        # Transformação em Star Schema via Power Query e tabela calendário DAX
 ┣ 📂 dio-powerbi-sales-report                 # Dashboard interativo de Vendas, Lucros e Storytelling com Dados
 ┣ 📂 dio-star-schema                          # Modelagem Dimensional (Star Schema / DBML) de contexto universitário
 ┗ 📜 README.md                                # Documentação centralizada dos desafios
```

---

## 📋 Índice de Desafios Concluídos

| # | Desafio de Projeto | Principais Tecnologias & Conceitos | Pasta |
| :-: | :--- | :--- | :--- |
| **01** | **Análise de Vendas e Lucro (Sales Report)** | Power BI, Storytelling, Bookmarks, Árvore de Decomposição, Mapas | [`/dio-powerbi-sales-report`](./dio-powerbi-sales-report) |
| **02** | **Integração e Transformação Corporativa (MySQL & Azure)** | Power Query (ETL), MySQL, Azure, *Self-Merge*, Agrupamentos, Cardinalidade `1:*` | [`/dio-corporativo-integracao-mysql-azure`](./dio-corporativo-integracao-mysql-azure) |
| **03** | **Modelagem Star Schema e Análise de Vendas com DAX** | Power Query (M), DAX (`CALENDAR`, `ADDCOLUMNS`), Camadas ETL, Star Schema | [`/dio-ecommerce-dax`](./dio-ecommerce-dax) |
| **04** | **Modelagem Dimensional Universitária (Star Schema)** | Modelagem Kimball, DBML (`dbdiagram.io`), Desnormalização, Fato e Dimensões | [`/dio-star-schema`](./dio-star-schema) |
| **05** | *Em breve — Próximo desafio da formação* | *A definir* | — |

---

## 🚀 Detalhamento dos Projetos

### 1. 📊 Análise de Vendas e Lucro (`dio-powerbi-sales-report`)

Dashboard analítico desenvolvido a partir da base `Financial_Sample.xlsx` para monitorar vendas (`118,73 Mi`), lucros (`16,89 Mi`), descontos e custos (COGS) ao longo do tempo, segmentados por produtos, países e mercados.

- **Destaques:**
  - Estruturação em **3 páginas interativas** (*Sales Report*, *Report de Lucro Detalhado* e *Distribuição Geográfica*).
  - Uso de **Indicadores (Bookmarks)** e botões dinâmicos para alternância de visuais (*Bar/Pie Chart* e *Treemap/Map*) e limpeza rápida de filtros.
  - Análise hierárquica de lucratividade com **Árvore de Decomposição** e evolução trimestral em **Gráfico de Cascata (*Waterfall*)**.
- 📁 **[Acessar pasta e documentação completa](./dio-powerbi-sales-report)**

---

### 2. 🏢 Integração e Transformação de Dados Corporativos (`dio-corporativo-integracao-mysql-azure`)

Pipeline completo de ingestão, limpeza e modelagem relacional da base corporativa `azure_company`, preparando as tabelas para futuras análises em Modelo Estrela.

- **Destaques:**
  - Organização das consultas no Power Query em camadas (`01_Staging`, `02_Dimensoes` e `03_Fatos_e_Agregacoes`).
  - Tratamento de nulos hierárquicos, divisão complexa de endereços preservando nomes compostos e operações de **Mescla (*Left Outer* e *Self-Merge*)** entre colaboradores, gerentes e departamentos.
  - Criação da dimensão única de localização (`Store`) e definição de relacionamentos `1:*` de direção única.
- 📁 **[Acessar pasta e documentação completa](./dio-corporativo-integracao-mysql-azure)**

---

### 3. ⭐ Modelagem Star Schema e Análise de Vendas com DAX (`dio-ecommerce-dax`)

Conversão de uma base tabular única (`Financial Sample.xlsx`) em um **Esquema em Estrela** otimizado utilizando referências no Power Query e expressões DAX.

- **Destaques:**
  - Estruturação em camadas (`01 - Origem`, `02 - Dimensões`, `03 - Fato`) com criação de *Surrogate Keys* (`SK_ID`), colunas condicionais e agrupamentos estatísticos avançados (`D_Produtos`).
  - Criação dinâmica da tabela `D_Calendário` em **DAX** (`CALENDAR`, `ADDCOLUMNS`, `MIN`, `MAX`, `FORMAT`) baseada no intervalo da tabela fato `F_Vendas`.
  - Template `.pbit` disponível no diretório para reprodução do modelo.
- 📁 **[Acessar pasta e documentação completa](./dio-ecommerce-dax)**

---

### 4. 🎓 Modelagem Dimensional Universitária — Star Schema (`dio-star-schema`)

Transformação de um banco de dados relacional operacional (OLTP) de uma universidade em um diagrama dimensional analítico (OLAP), tendo o **Professor** como objeto central de estudo.

- **Destaques:**
  - Desenho da arquitetura em **DBML** no `dbdiagram.io` seguindo a metodologia **Kimball**.
  - Estrutura composta por **1 Tabela Fato** (`Fato_Atividade_Docente`) e **5 Tabelas Dimensão** (`Dim_Professor`, `Dim_Departamento`, `Dim_Curso`, `Dim_Disciplina` e `Dim_Data`).
  - Desnormalização de pré-requisitos na dimensão de disciplinas para evitar estrutura *Snowflake* e criação de granularidade temporal completa.
- 📁 **[Acessar pasta e documentação completa](./dio-star-schema)**

---

## 🛠️ Competências e Ferramentas Consolidadas

- **Business Intelligence & Visualização:** Microsoft Power BI Desktop, *Data Storytelling*, KPIs, *Bookmarks*, *Drill-down* e Árvore de Decomposição.
- **Engenharia de Dados & ETL:** Power Query (Linguagem M), organização em *Staging*/Dimensões/Fatos, *Merge*, *Group By*, tratamento de tipos e higienização de dados.
- **Modelagem & Linguagens:** Modelagem Dimensional (*Star Schema* / Kimball), DAX (*Data Analysis Expressions*), SQL (MySQL) e DBML (`dbdiagram.io`).

---

## 👨‍💻 Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
