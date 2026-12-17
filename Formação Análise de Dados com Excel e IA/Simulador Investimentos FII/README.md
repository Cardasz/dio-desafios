# Simulador de Investimentos e Alocação em FIIs

![Microsoft Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Modelagem Financeira](https://img.shields.io/badge/Modelagem-FIIs_e_Juros_Compostos-0078D4?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Análise_de_Dados-6E5494?style=for-the-badge)

Simulador financeiro desenvolvido no Microsoft Excel como parte da **Formação Análise de Dados com Excel e IA** da **DIO (Digital Innovation One)**. A ferramenta projeta o crescimento patrimonial e a geração de renda passiva (dividendos) a partir de investimentos em Fundos de Investimento Imobiliário (FIIs), adaptando a alocação conforme o perfil de risco do investidor.

---

## Índice

1. [Objetivo](#objetivo)
2. [Estrutura e funcionalidades](#estrutura-e-funcionalidades)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Estrutura do repositório](#estrutura-do-repositório)
5. [Como utilizar](#como-utilizar)
6. [Demonstração visual](#demonstração-visual)
7. [Autor](#autor)

---

## Objetivo

Permitir a simulação comparativa de estratégias de alocação em Fundos Imobiliários em múltiplos horizontes temporais, oferecendo visão clara tanto do patrimônio acumulado quanto da renda passiva mensal projetada.

---

## Estrutura e funcionalidades

- **Definição de perfil de investidor:** seleção via Validação de Dados em lista suspensa (*Conservador*, *Moderado* ou *Agressivo*) que direciona automaticamente os percentuais da carteira.
- **Alocação dinâmica:** distribuição automática de aportes entre seis classes de FIIs (*Papel*, *Tijolo*, *Híbridos*, *FOFs*, *Desenvolvimento* e *Hotelarias*) usando tabela auxiliar e funções de busca.
- **Projeção de juros compostos:** cálculo automatizado de Valor Futuro (FV) para horizontes de **2, 5, 10, 20 e 30 anos**.
- **Estimativa de dividendos:** separação entre rentabilidade total e *Dividend Yield* mensal esperado para estimar o fluxo de renda passiva futura.

---

## Tecnologias utilizadas

| Ferramenta / Recurso | Aplicação no projeto |
| :--- | :--- |
| **Microsoft Excel** | Construção do simulador e do painel de cenários |
| **Fórmulas financeiras (FV)** | Cálculo de juros compostos em múltiplos horizontes |
| **Validação de Dados** | Menus suspensos para seleção de perfil de risco |
| **Modelagem de dados** | Chaves compostas, funções de busca e tabelas auxiliares |

---

## Estrutura do repositório

```text
Simulador Investimentos FII/
├── images/
│   ├── Validacao_Perfil.png   # Captura da seleção de perfil de investidor
│   └── Dashboard.png          # Captura do painel de cenários e projeções
├── Project_DIO_Invest.xlsx    # Planilha do simulador financeiro
└── README.md                  # Documentação do projeto
```

---

## Como utilizar

1. Abra `Project_DIO_Invest.xlsx` no Microsoft Excel.
2. Selecione o perfil de investidor desejado no menu suspenso e informe os parâmetros de aporte para visualizar a alocação automática e as projeções de longo prazo.

---

## Demonstração visual

### Seleção de perfil de investidor
![Perfil de Investidor](images/Validacao_Perfil.png)

### Dashboard de cenários
![Dashboard de Cenários](images/Dashboard.png)

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
