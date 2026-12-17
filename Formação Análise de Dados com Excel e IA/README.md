# Formação Análise de Dados com Excel e IA — Desafios de Projeto (DIO)

![Microsoft Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-323330?style=for-the-badge&logo=javascript&logoColor=F7DF1E)
![Prompt Engineering](https://img.shields.io/badge/IA_e_Prompts-000000?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Análise_de_Dados-6E5494?style=for-the-badge)

Diretório central dos projetos desenvolvidos na **Formação Análise de Dados com Excel e IA** da **DIO (Digital Innovation One)**. Reúne planilhas analíticas, simuladores financeiros e um painel web interativo desenvolvido com suporte de agentes de IA.

> [Voltar ao repositório principal](../README.md)

---

## Índice

1. [Sobre a trilha](#sobre-a-trilha)
2. [Estrutura do diretório](#estrutura-do-diretório)
3. [Projetos concluídos](#projetos-concluídos)
4. [Detalhamento dos projetos](#detalhamento-dos-projetos)
5. [Competências e ferramentas consolidadas](#competências-e-ferramentas-consolidadas)
6. [Autor](#autor)

---

## Sobre a trilha

Esta formação aborda a transformação de dados brutos em ferramentas práticas de organização e apoio à decisão, combinando modelagem tabular, tabelas dinâmicas, fórmulas financeiras, validação de entradas, design de interface em planilhas e prototipação assistida por Inteligência Artificial.

---

## Estrutura do diretório

```text
Formação Análise de Dados com Excel e IA/
├── Dashboard da Porsche com Agentes de IA/
│   ├── images/
│   ├── base_dados_porsche.xlsx
│   ├── Dashboard_Porsche_IA.html
│   └── README.md
├── Dashboard de Vendas do Xbox com Excel/
│   ├── images/
│   ├── Dashboard de Vendas do Xbox com Excel.xlsx
│   └── README.md
├── Organizador de Declaração de Imposto de Renda/
│   ├── images/
│   ├── Organizador de Declaração de Imposto de Renda.xlsx
│   └── README.md
├── Simulador Investimentos FII/
│   ├── images/
│   ├── Project_DIO_Invest.xlsx
│   └── README.md
└── README.md
```

---

## Projetos concluídos

| # | Projeto | Principais Tecnologias e Conceitos | Documentação | Arquivo / Demo |
| :-: | :--- | :--- | :---: | :---: |
| **01** | **Dashboard da Porsche com Agentes de IA** | HTML5, CSS3 Dark Mode, Vanilla JS, SVG nativo, Engenharia de Prompts | [Ver README](<./Dashboard da Porsche com Agentes de IA/README.md>) | [Abrir Demo](https://Cardasz.github.io/dio-desafios/Formação%20Análise%20de%20Dados%20com%20Excel%20e%20IA/Dashboard%20da%20Porsche%20com%20Agentes%20de%20IA/Dashboard_Porsche_IA.html) |
| **02** | **Dashboard de Vendas do Xbox com Excel** | Excel, Tabelas Dinâmicas, Gráficos Dinâmicos, *Slicers*, UI | [Ver README](<./Dashboard de Vendas do Xbox com Excel/README.md>) | [Planilha](<./Dashboard de Vendas do Xbox com Excel/Dashboard de Vendas do Xbox com Excel.xlsx>) |
| **03** | **Organizador de Declaração de Imposto de Renda** | Excel, Validação de Dados, Fórmulas Lógicas e de Busca | [Ver README](<./Organizador de Declaração de Imposto de Renda/README.md>) | [Planilha](<./Organizador de Declaração de Imposto de Renda/Organizador de Declaração de Imposto de Renda.xlsx>) |
| **04** | **Simulador Investimentos FII** | Excel, Valor Futuro (FV), *Dividend Yield*, Alocação por Perfil de Risco | [Ver README](<./Simulador Investimentos FII/README.md>) | [Planilha](<./Simulador Investimentos FII/Project_DIO_Invest.xlsx>) |

---

## Detalhamento dos projetos

### Dashboard da Porsche com Agentes de IA

Aplicação web autocontida em arquivo único (`Dashboard_Porsche_IA.html`) criada via *pair programming* com agente de IA, respondendo a perguntas de receita por modelo, evolução anual e distribuição por método de pagamento.

- **Destaques:** cross-filtering em 5 dimensões, gráficos 100% em SVG nativo sem bibliotecas externas, tratamento de datas inválidas e *data masking* de informações sensíveis.
- [Acessar documentação completa](<./Dashboard da Porsche com Agentes de IA/README.md>)

### Dashboard de Vendas do Xbox com Excel

Painel comercial estruturado em quatro abas (*Dashboard*, *Cálculos*, *Bases* e *Assets*) para monitoramento de assinaturas do ecossistema Xbox.

- **Destaques:** segmentação por periodicidade (*Annual*, *Monthly*, *Quarterly*), KPIs de *EA Play* e *Minecraft Season Pass* e comparativo de adesão ao *Xbox Game Pass*.
- [Acessar documentação completa](<./Dashboard de Vendas do Xbox com Excel/README.md>)

### Organizador de Declaração de Imposto de Renda

Ferramenta de organização fiscal construída no Microsoft Excel para centralizar dados do titular, informes de rendimentos e comprovantes dedutíveis.

- **Destaques:** navegação estruturada entre abas, listas suspensas alimentadas por tabela auxiliar de bancos e padronização de lançamentos.
- [Acessar documentação completa](<./Organizador de Declaração de Imposto de Renda/README.md>)

### Simulador Investimentos FII

Simulador financeiro que adapta a alocação entre seis classes de Fundos Imobiliários conforme o perfil de risco do investidor (Conservador, Moderado ou Agressivo).

- **Destaques:** projeções de juros compostos (Valor Futuro) para horizontes de 2, 5, 10, 20 e 30 anos e cálculo de renda passiva mensal via *Dividend Yield*.
- [Acessar documentação completa](<./Simulador Investimentos FII/README.md>)

---

## Competências e ferramentas consolidadas

- **Microsoft Excel:** tabelas dinâmicas, gráficos dinâmicos, *slicers*, validação de dados, chaves compostas, fórmulas financeiras (FV), lógicas e de busca.
- **Visualização e Interface (UI/UX):** organização modular em abas, navegação limpa, modo escuro e gráficos interativos em SVG nativo.
- **Inteligência Artificial Aplicada:** engenharia de prompts iterativa para geração de lógica front-end, sanitização de dados e refatoração visual.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
