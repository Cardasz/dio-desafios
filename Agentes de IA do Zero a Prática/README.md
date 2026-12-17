# Agentes de IA do Zero a Prática — Desafios de Projeto (DIO)

![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Machine Learning](https://img.shields.io/badge/Machine_Learning-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white)
![Prompt Engineering](https://img.shields.io/badge/Prompt_Engineering-000000?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Agentes_de_IA-6E5494?style=for-the-badge)

Diretório central dos projetos desenvolvidos na trilha **Agentes de IA do Zero a Prática** da **DIO (Digital Innovation One)**. Reúne entregas práticas voltadas ao design de prompts estruturados para agentes de atendimento e à modelagem de detecção de anomalias em transações financeiras com Python.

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

Os desafios desta pasta combinam duas frentes complementares no ecossistema moderno de Inteligência Artificial: a **engenharia de prompts orientada a regras de negócio e segurança** para agentes conversacionais e o **desenvolvimento de pipelines analíticos de detecção de anomalias** com explicabilidade para auditoria de decisões.

---

## Estrutura do diretório

```text
Agentes de IA do Zero a Prática/
├── Detecção de Anomalias em Transações em Python/
│   ├── deteccao_fraude_cartao.ipynb
│   ├── deteccao_fraude_cartao.py
│   └── README.md
├── Projetando o Prompt de um Agente de Atendimento ao Cliente/
│   ├── prompt_do_agente_de_atendimento_ao_cliente.md
│   └── README.md
└── README.md
```

---

## Projetos concluídos

| # | Projeto | Principais Tecnologias e Conceitos | Pasta |
| :-: | :--- | :--- | :--- |
| **01** | **Detecção de Anomalias em Transações em Python** | Python, scikit-learn, XGBoost, LightGBM, SMOTE, SHAP, `ImbPipeline` | [Acessar projeto](<./Detecção de Anomalias em Transações em Python/README.md>) |
| **02** | **Projetando o Prompt de um Agente de Atendimento ao Cliente** | Prompt Engineering, Guardrails, UX Conversacional, Escalonamento Humano | [Acessar projeto](<./Projetando o Prompt de um Agente de Atendimento ao Cliente/README.md>) |

---

## Detalhamento dos projetos

### Detecção de Anomalias em Transações em Python

Pipeline completo de Machine Learning voltado à identificação de fraudes em transações de cartão de crédito em um cenário de desbalanceamento extremo (0,1727% de fraudes em 284.807 operações reais).

- **Destaques:**
  - Engenharia de atributos temporais causais sem vazamento de dados futuros (`Hour`, `Time_Diff`, `Amount_Rolling_Mean_20` e `Amount_To_Rolling_Ratio`).
  - Comparação controlada entre Regressão Logística, Random Forest, XGBoost, LightGBM, *RandomUnderSampler* e *SMOTE* dentro de `Pipeline`/`ImbPipeline`.
  - Ajuste de limiar de decisão (`0.5` vs. `0.3`) e interpretabilidade global e local com **SHAP** (*Beeswarm* e *Waterfall*).
- [Acessar documentação completa](<./Detecção de Anomalias em Transações em Python/README.md>)

### Projetando o Prompt de um Agente de Atendimento ao Cliente

Especificação de sistema para um agente de suporte via WhatsApp de uma loja online de eletrônicos e informática, focado em resolução no primeiro contato, leitura rápida em dispositivos móveis e prevenção de alucinações.

- **Destaques:**
  - Definição clara de persona, público-alvo e quatro fluxos de atendimento suportados (rastreio, troca/devolução, segunda via de nota fiscal e garantia).
  - Restrições de formato para celular (limite de 5 linhas, listas numeradas e checagem final em uma linha).
  - Regras rígidas de privacidade (proibição de coleta de senhas, cartão, CVV ou códigos SMS) e gatilhos objetivos de transferência para atendimento humano.
- [Acessar documentação completa](<./Projetando o Prompt de um Agente de Atendimento ao Cliente/README.md>)

---

## Competências e ferramentas consolidadas

- **Engenharia de Prompts para Agentes:** definição de papel, escopo operacional, tom de voz, formatação de saída, guardrails de privacidade e critérios de escalonamento humano.
- **Detecção de Anomalias e Machine Learning:** tratamento de bases desbalanceadas, prevenção de *data leakage*, engenharia de atributos temporais, otimização de hiperparâmetros e ajuste de limiar.
- **Explicabilidade e Ferramentas:** SHAP (*Beeswarm* e *Waterfall*), Python, Jupyter Notebook, Google Colab, scikit-learn, XGBoost, LightGBM e Markdown.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
