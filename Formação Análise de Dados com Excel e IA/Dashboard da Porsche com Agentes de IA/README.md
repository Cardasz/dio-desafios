# Dashboard de Vendas Porsche Sales Intelligence

![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-323330?style=for-the-badge&logo=javascript&logoColor=F7DF1E)
![Microsoft Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Trilha](https://img.shields.io/badge/DIO-Análise_de_Dados-6E5494?style=for-the-badge)

Dashboard interativo de vendas desenvolvido como desafio da **Formação Análise de Dados com Excel e IA** da **DIO (Digital Innovation One)**. A solução transforma dados brutos em visualizações executivas em uma interface *Dark Mode* inspirada na identidade visual da Porsche, estruturada em um único arquivo HTML sem dependências externas.

> **[Acessar a Dashboard Publicada](https://Cardasz.github.io/dio-desafios/Formação%20Análise%20de%20Dados%20com%20Excel%20e%20IA/Dashboard%20da%20Porsche%20com%20Agentes%20de%20IA/Dashboard_Porsche_IA.html)**

---

## Índice

1. [Objetivo e perguntas de negócio](#objetivo-e-perguntas-de-negócio)
2. [Estrutura e funcionalidades](#estrutura-e-funcionalidades)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Processo de criação e prompts](#processo-de-criação-e-prompts)
5. [Estrutura do repositório](#estrutura-do-repositório)
6. [Como executar](#como-executar)
7. [Demonstração visual](#demonstração-visual)
8. [Autor](#autor)

---

## Objetivo e perguntas de negócio

O painel foi projetado para responder a três perguntas estratégicas de negócio:

1. **Quais modelos geram mais receita?** Identificar o modelo principal em faturamento ajuda a direcionar campanhas de marketing de alto valor.
2. **Como as vendas evoluem ao longo dos anos?** Entender a sazonalidade permite prever faturamento e planejar estoques.
3. **Qual a distribuição das vendas por método de pagamento?** Revela o perfil de liquidez das transações e orienta potenciais parcerias de crédito.

---

## Estrutura e funcionalidades

A aplicação foi concentrada em um único arquivo (`Dashboard_Porsche_IA.html`), sem dependência de servidor ou banco de dados externo, reunindo estrutura semântica, estilização CSS, lógica de agregação em JavaScript e base JSON sanitizada embutida.

- **Filtros interativos:** segmentação cruzada (*cross-filtering*) por Modelo, Cidade, Ano da Venda, Método de Pagamento e Status de Entrega.
- **Indicadores de desempenho (KPIs):** atualização em tempo real de *Total de Vendas*, *Receita Total* e *Ticket Médio*.
- **Gráficos em SVG nativo:** análise temporal e de ranking com tooltips flutuantes de telemetria, sem uso de bibliotecas como Chart.js.
- **Qualidade e privacidade dos dados:** tratamento de datas impossíveis (ex.: `2024-02-30`) sem excluir o valor da receita total, limpeza de valores financeiros e *data masking* para não expor dados sensíveis de clientes no código final.

---

## Tecnologias utilizadas

| Tecnologia / Recurso | Aplicação no projeto |
| :--- | :--- |
| **HTML5 e CSS3** | Layout com Flexbox, Grid, variáveis nativas e tema *Dark Mode* (`#D5001C`) |
| **JavaScript (Vanilla)** | Manipulação do DOM, filtros cruzados e cálculos de agregação |
| **SVG escalonável** | Renderização gráfica 100% nativa com zero dependências externas |
| **Microsoft Excel** | Base de dados de origem (`base_dados_porsche.xlsx`) |
| **IA e Engenharia de Prompts** | Desenvolvimento iterativo de lógica e refatoração de UI/UX com agente de IA |

---

## Processo de criação e prompts

O desenvolvimento ocorreu em duas etapas principais de instrução a um agente de IA:

- **Prompt de estruturação lógica:**
  > "Atue como um Desenvolvedor Front-end e Especialista em Data Visualization. Crie um painel de vendas interativo em um único arquivo Dashboard_Porsche_IA.html usando Vanilla JS, injetando os dados de vendas sanitizados. Inclua 5 dropdowns de filtro e 3 gráficos (barras e série temporal SVG) para responder às perguntas de negócio. Garanta que registros sem data válida continuem no cálculo de receita total."

- **Prompt de evolução visual (UI/UX):**
  > "Atue como um Senior UX/UI Designer. Refatore o arquivo Dashboard_Porsche_IA.html no local. Não construa um novo dashboard do zero. Transforme a interface atual em um dashboard premium em Dark Mode inspirado na identidade da Porsche: fundos grafite profundo, tipografia refinada e vermelho Porsche (#D5001C) como acento contido. Preserve 100% das regras de negócio, dados embutidos, cálculos e tratamento da qualidade de dados originais. Melhore a acessibilidade e crie tooltips flutuantes de alta precisão."

---

## Estrutura do repositório

```text
Dashboard da Porsche com Agentes de IA/
├── images/
│   ├── dashboard-completa.png   # Captura da visão geral do painel
│   └── filtro-aplicado.png      # Captura com filtros interativos aplicados
├── base_dados_porsche.xlsx      # Planilha de dados original
├── Dashboard_Porsche_IA.html    # Aplicação web autocontida do dashboard
└── README.md                    # Documentação do projeto
```

---

## Como executar

1. Acesse diretamente a [versão publicada no GitHub Pages](https://Cardasz.github.io/dio-desafios/Formação%20Análise%20de%20Dados%20com%20Excel%20e%20IA/Dashboard%20da%20Porsche%20com%20Agentes%20de%20IA/Dashboard_Porsche_IA.html).
2. Ou clone o repositório e abra `Dashboard_Porsche_IA.html` diretamente em qualquer navegador moderno, sem necessidade de servidor local.

---

## Demonstração visual

### Visão completa da dashboard
![Visão Completa da Dashboard](images/dashboard-completa.png)

### Visão com filtro aplicado
![Visão com Filtro Aplicado](images/filtro-aplicado.png)

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
