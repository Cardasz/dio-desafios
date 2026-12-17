# Análise de Vendas e Lucro — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Microsoft Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo deste dashboard é apresentar uma análise completa de vendas, lucros, descontos e custos (COGS) ao longo do tempo, segmentados por produtos, países e segmentos de mercado.

> **Nota:** Este repositório contém a documentação, a base de dados pública em Excel e as capturas de tela das páginas do relatório. O arquivo fonte (`.pbix`/`.pbit`) não está incluso.

---

## Índice

1. [Visão geral das páginas do dashboard](#visão-geral-das-páginas-do-dashboard)
2. [Base de dados](#base-de-dados)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Estrutura do repositório](#estrutura-do-repositório)
5. [Autor](#autor)

---

## Visão geral das páginas do dashboard

O relatório foi estruturado em **3 páginas interativas** com navegação lateral, botões de alternância de visuais (*bookmarks*) e filtros dinâmicos:

### 1. Sales Report (Visão Geral de Vendas)

Painel principal focado no acompanhamento dos indicadores macro de vendas entre **01/09/2013 e 01/12/2014**.

- **KPIs principais:** Total de Vendas (`118,73 Mi`), Unidades Vendidas (`1,13 Mi`), Soma de Descontos (`9,21 Mi`) e Soma de COGS (`101,83 Mi`).
- **Recursos interativos:** seletor de período, botão para limpar filtros e alternância dinâmica de gráficos (*Bar Chart / Pie Chart* para Segmento e *Treemap / Map Chart* para País).
- **Análises:** evolução mensal de vendas, participação por segmento, ranking de vendas por produto (*Paseo*, *VTT*, *Velo*, *Amarilla*, *Montana*, *Carretera*) e vendas por país.

![Sales Report](./imagens/01_sales_report.png)

### 2. Report de Lucro Detalhado

Página dedicada à exploração aprofundada da lucratividade total (`16,89 Mi`), permitindo detalhar a origem dos resultados.

- **Árvore de Decomposição:** análise hierárquica do lucro por **Ano** (2013 e 2014) e **País** (*Canada, France, Germany, Mexico, United States of America*).
- **Lucro por Segmento:** visualização em *Treemap* destacando a liderança dos segmentos *Government* e *Small Business*.
- **Evolução Trimestral:** gráfico de cascata (*Waterfall*) demonstrando o crescimento acumulado do lucro ao longo dos 4 trimestres.

![Report de Lucro Detalhado](./imagens/02_lucro_detalhado.png)

### 3. Distribuição de Lucro, Vendas e Unidades Vendidas

Visão geográfica e proporcional combinando mapas e distribuição percentual por segmento.

- **Proporção de Lucro por Segmento:** gráfico de pizza evidenciando a fatia de cada segmento (com *Government* representando `65,04%` e *Small Business* `23,66%`).
- **Mapas Geográficos:** comparativo visual entre a distribuição de *Sales & Units Sold* e a concentração de *Profit* na América do Norte e Europa.

![Distribuição de Lucro, Vendas e Unidades](./imagens/03_distribuicao_geografica.png)

---

## Base de dados

A base utilizada é o conjunto de dados público **Financial Sample** (em formato `.xlsx`), disponibilizado na pasta [`/dados`](./dados). Ela contém registros financeiros fictícios com:

- Segmento e País
- Produto e Faixa de Desconto
- Unidades Vendidas, Preço de Fabricação e Preço de Venda
- Vendas Brutas, Descontos, Vendas Líquidas, COGS e Lucro
- Data (Mês e Ano)

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Microsoft Power BI Desktop** | Modelagem, criação de visuais e design de layout |
| **Storytelling com Dados** | Padronização de cores, hierarquia visual e menu lateral de navegação |
| **Indicadores (*Bookmarks*) e Botões** | Alternância entre tipos de gráficos na mesma área visual e limpeza rápida de filtros |
| **Microsoft Excel** | Fornecimento da base `Financial_Sample.xlsx` |

---

## Estrutura do repositório

```text
dio-powerbi-sales-report/
├── dados/
│   └── Financial_Sample.xlsx            # Base de dados pública utilizada no projeto
├── imagens/
│   ├── 01_sales_report.png              # Tela 1: Visão Geral de Vendas
│   ├── 02_lucro_detalhado.png           # Tela 2: Report de Lucro Detalhado
│   └── 03_distribuicao_geografica.png   # Tela 3: Distribuição por País e Segmento
└── README.md                            # Documentação do projeto
```

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
