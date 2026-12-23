<h1 align="center">
  Portfólio de Projetos & Desafios de Código | DIO
</h1>

<h2 align="center">
  <img src="https://hermes.digitalinnovation.one/assets/diome/logo.png" width="220px" alt="Logo DIO">
</h2>

<p align="center">
  <a href="#sobre-o-repositório">Sobre</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#tecnologias-e-ferramentas">Tecnologias</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#visão-geral-das-formações">Formações</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#estrutura-do-repositório">Arquitetura</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#como-navegar-e-executar">Execução</a>&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;
  <a href="#autor">Autor</a>
</p>

---

## Sobre o Repositório

Este repositório centraliza os projetos práticos, dashboards analíticos, modelagens dimensionais, pipelines de Machine Learning, especificações de Agentes de IA, estudos de Cibersegurança e resoluções de desafios de código desenvolvidos ao longo das formações e bootcamps da **[Digital Innovation One (DIO)](https://www.dio.me/)**.

O objetivo deste portfólio é documentar a evolução técnica em **Business Intelligence, Análise de Dados, Machine Learning, Agentes de IA, Inteligência Artificial Generativa, Cibersegurança e Lógica de Programação**, reunindo soluções reprodutíveis com documentação individual detalhada em cada subdiretório.

---

## Tecnologias e Ferramentas

<p align="center">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python" title="Python">
  <img src="https://img.shields.io/badge/TensorFlow-FF6F00?style=for-the-badge&logo=tensorflow&logoColor=white" alt="TensorFlow" title="TensorFlow">
  <img src="https://img.shields.io/badge/Keras-D00000?style=for-the-badge&logo=keras&logoColor=white" alt="Keras" title="Keras">
  <img src="https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white" alt="scikit-learn" title="scikit-learn">
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI" title="Power BI">
  <img src="https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white" alt="Microsoft Excel" title="Microsoft Excel">
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL" title="MySQL">
  <img src="https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazonaws&logoColor=white" alt="AWS" title="AWS">
  <img src="https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" alt="Microsoft Azure" title="Microsoft Azure">
  <img src="https://img.shields.io/badge/JavaScript-323330?style=for-the-badge&logo=javascript&logoColor=F7DF1E" alt="JavaScript" title="JavaScript">
  <img src="https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white" alt="HTML5" title="HTML5">
  <img src="https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white" alt="CSS3" title="CSS3">
  <img src="https://img.shields.io/badge/Git-E44C30?style=for-the-badge&logo=git&logoColor=white" alt="Git" title="Git">
  <img src="https://img.shields.io/badge/Markdown-000000?style=for-the-badge&logo=markdown&logoColor=white" alt="Markdown" title="Markdown">
</p>

---

## Visão Geral das Formações

| Formação / Trilha | Projetos Documentados | Principais Competências |
| :--- | :---: | :--- |
| [Agentes de IA do Zero a Prática](#agentes-de-ia-do-zero-a-prática) | 2 (+ índice central) | Detecção de anomalias (SHAP/SMOTE), engenharia de prompts, guardrails e escalonamento humano |
| [Cibersegurança](#cibersegurança) | 2 | Resposta a incidentes em nuvem (GuardDuty), análise de logs em Python, testes automatizados |
| [Formação Análise de Dados com Excel e IA](#formação-análise-de-dados-com-excel-e-ia) | 4 | Dashboards interativos, Excel avançado, HTML/CSS/JS + SVG nativo, engenharia de prompts |
| [Formação Fundamentos de Inteligência Artificial](#formação-fundamentos-de-inteligência-artificial) | 1 | IA generativa aplicada à criação musical e engenharia de prompt |
| [Formação Lógica de Programação](#formação-lógica-de-programação) | 20 scripts (10 Python + 10 JS) | Estruturas condicionais, laços, funções, strings e POO |
| [Formação Power BI Analyst](#formação-power-bi-analyst) | 7 projetos (+ índice central) | Power Query (ETL), DAX, Star Schema (Kimball), UI/UX para BI, Analytics avançado |
| [Machine Learning](#machine-learning) | 2 (+ índice central) | Transfer Learning (MobileNetV2), Fine-Tuning e visão computacional em Python puro |

---

## Agentes de IA do Zero a Prática

Entregas práticas combinando **engenharia de prompts orientada a regras de negócio e privacidade** para agentes conversacionais e **pipelines analíticos de detecção de anomalias** com explicabilidade. Consulte também o [índice central da trilha](<./Agentes de IA do Zero a Prática/README.md>).

| Projeto | Foco e Recursos Principais | Documentação |
| :--- | :--- | :---: |
| **Detecção de Anomalias em Transações em Python** | Pipeline ponta a ponta sobre 284.807 transações (0,1727% fraudes) com atributos temporais causais, prevenção de *data leakage* via `Pipeline`/`ImbPipeline`, comparação entre Regressão Logística, Random Forest, XGBoost, LightGBM, *RandomUnderSampler* e *SMOTE*, ajuste de limiar (`0.5` vs. `0.3`) e explicabilidade global e local com **SHAP** (*Beeswarm* e *Waterfall*). | [Ver README](<./Agentes de IA do Zero a Prática/Detecção de Anomalias em Transações em Python/README.md>) |
| **Projetando o Prompt de um Agente de Atendimento ao Cliente** | Especificação de sistema para agente de suporte via WhatsApp (loja online de eletrônicos e informática), cobrindo 4 fluxos (rastreio, troca/devolução, segunda via de nota fiscal e garantia), formatação mobile (máximo de 5 linhas), guardrails rígidos de privacidade e critérios de escalonamento humano. | [Ver README](<./Agentes de IA do Zero a Prática/Projetando o Prompt de um Agente de Atendimento ao Cliente/README.md>) |

---

## Cibersegurança

Projetos voltados à investigação de alertas de segurança, correlação de evidências e análise defensiva de registros de autenticação.

| Projeto | Foco e Recursos Principais | Documentação |
| :--- | :--- | :---: |
| **Do Alerta à Resposta — Amazon GuardDuty** | Engenharia de prompt e roteiro de testes (`PROMPT.md` e `TESTES.md`) para investigar um alerta simulado `UnauthorizedAccess:EC2/SSHBruteForce` em instância EC2 (`sa-east-1`), correlacionando GuardDuty, VPC Flow Logs, `sshd`, CloudTrail e controle de mudanças. | [Ver README](<./Cibersegurança/Amazon GuardDuty/README.md>) |
| **Simulando um Ataque de Brute Force (Medusa e Kali Linux)** | Estudo documentado com script local em Python 3.12 (módulos nativos + 6 testes em `unittest`). Analisa 18 eventos sintéticos (`FTP`, `DVWA` e `SMB`) em janelas de 5 minutos, distinguindo ataques concentrados, distribuídos (*password spraying*) e sucesso após falhas. | [Ver README](<./Cibersegurança/Brute Force com Medusa e Kali Linux/README.md>) |

---

## Formação Análise de Dados com Excel e IA

Projetos práticos voltados para estruturação e sanitização de bases de dados, modelagem financeira, automação com fórmulas avançadas e criação de painéis interativos com foco em tomada de decisão e experiência do usuário (UI/UX).

| Projeto | Foco e Recursos Principais | Documentação | Arquivo Principal |
| :--- | :--- | :---: | :---: |
| **Dashboard de Vendas Porsche Sales Intelligence** | Painel interativo em arquivo único (`HTML/CSS/JS`) com tema *Dark Mode*, gráficos em SVG nativo, *cross-filtering* em 5 dimensões, sanitização de datas inválidas e *data masking*. Documenta também os prompts de lógica e UI/UX utilizados com IA. | [Ver README](<./Formação Análise de Dados com Excel e IA/Dashboard da Porsche com Agentes de IA/README.md>) | [Abrir Dashboard](https://Cardasz.github.io/dio-desafios/Formação%20Análise%20de%20Dados%20com%20Excel%20e%20IA/Dashboard%20da%20Porsche%20com%20Agentes%20de%20IA/Dashboard_Porsche_IA.html) |
| **Dashboard de Vendas do Xbox** | Análise de faturamento de assinaturas (*Game Pass*, *EA Play*, *Minecraft*), Tabelas e Gráficos Dinâmicos, *Slicers* (Anual, Mensal, Trimestral) e interface customizada dividida em 4 abas. | [Ver README](<./Formação Análise de Dados com Excel e IA/Dashboard de Vendas do Xbox com Excel/README.md>) | [Planilha .xlsx](<./Formação Análise de Dados com Excel e IA/Dashboard de Vendas do Xbox com Excel/Dashboard de Vendas do Xbox com Excel.xlsx>) |
| **Organizador de Declaração de Imposto de Renda** | Controle de declarante, informes de rendimentos e notas dedutíveis em 4 abas com navegação estruturada, validação de dados (*Data Validation*) e funções lógicas e de busca. | [Ver README](<./Formação Análise de Dados com Excel e IA/Organizador de Declaração de Imposto de Renda/README.md>) | [Planilha .xlsx](<./Formação Análise de Dados com Excel e IA/Organizador de Declaração de Imposto de Renda/Organizador de Declaração de Imposto de Renda.xlsx>) |
| **Simulador de Investimentos e Alocação em FIIs** | Projeção patrimonial com juros compostos (Valor Futuro) para 2, 5, 10, 20 e 30 anos, estimativa de *Dividend Yield* mensal e alocação dinâmica entre 6 classes de FIIs conforme o perfil de risco (Conservador, Moderado, Agressivo). | [Ver README](<./Formação Análise de Dados com Excel e IA/Simulador Investimentos FII/README.md>) | [Planilha .xlsx](<./Formação Análise de Dados com Excel e IA/Simulador Investimentos FII/Project_DIO_Invest.xlsx>) |

---

## Formação Fundamentos de Inteligência Artificial

Projetos exploratórios aplicando Inteligência Artificial Generativa e Engenharia de Prompt em processos criativos.

| Projeto | Foco e Recursos Principais | Documentação |
| :--- | :--- | :---: |
| **Break These Chains** | Projeto experimental de criação musical (*Christian Thrash Metal*) com IA generativa. Inclui direção sonora detalhada (*sound design*), estruturação em 9 seções (`[INTRO]` a `[OUTRO]`) e letra original em inglês sobre fé e redenção. | [Ver README](<./Formação Fundamentos de Inteligência Artificial/break-these-chains/README.md>) |

---

## Formação Lógica de Programação

Resoluções de algoritmos e desafios de código abordando estruturas condicionais, laços de repetição, funções, manipulação de strings e Programação Orientada a Objetos (POO), implementados tanto em **Python** quanto em **JavaScript**.

> Clique nas seções abaixo para expandir a lista de scripts ou acesse os diretórios completos de [Python](<./Formação Lógica de Programação/Python/README.md>) e [JavaScript](<./Formação Lógica de Programação/JavaScript/README.md>).

<details>
<summary><b>Desafios em Python (10 algoritmos)</b></summary>

<br>

| # | Desafio | Conceitos Aplicados | Código-Fonte |
| :-: | :--- | :--- | :---: |
| 01 | Calculadora de Partidas Rankeadas | Funções, Operadores e Estruturas Condicionais | [Ver Script](<./Formação Lógica de Programação/Python/Calculadora de Partidas Rankeadas.py>) |
| 02 | Capturando Pokémons Iniciais | Entrada/Saída de Dados e Condicionais | [Ver Script](<./Formação Lógica de Programação/Python/Capturando Pokémons Iniciais.py>) |
| 03 | Classificador de Nível de Heróis | Variáveis, Operadores Lógicos e Decisão | [Ver Script](<./Formação Lógica de Programação/Python/Classificador de Nível de Heróis.py>) |
| 04 | Coleta de Tesouros no Dungeon | Laços de Repetição e Controle de Fluxo | [Ver Script](<./Formação Lógica de Programação/Python/Coleta de Tesouros no Dungeion.py>) |
| 05 | Combinando Nomes de Pokémons | Manipulação de Strings e Funções | [Ver Script](<./Formação Lógica de Programação/Python/Combinando Nomes de Pokémons.py>) |
| 06 | Escrevendo as Classes de Um Jogo | Programação Orientada a Objetos (Classes e Métodos) | [Ver Script](<./Formação Lógica de Programação/Python/Escrevendo as Classes de Um Jogo.py>) |
| 07 | Geração de Biomas em um Mundo de Blocos | Loops, Listas e Lógica Algorítmica | [Ver Script](<./Formação Lógica de Programação/Python/Geração de Biomas em um Mundo de Blocos.py>) |
| 08 | Gerenciamento de Itens Mágicos | POO, Atributos e Instanciação de Objetos | [Ver Script](<./Formação Lógica de Programação/Python/Gerenciamento de Itens Mágicos.py>) |
| 09 | Jornada do Herói | Operadores Matemáticos e Posicionamento | [Ver Script](<./Formação Lógica de Programação/Python/Jornada do Herói.py>) |
| 10 | Pontos de Experiência | Cálculos Matemáticos e Retorno de Valores | [Ver Script](<./Formação Lógica de Programação/Python/Pontos de Experiência.py>) |

</details>

<details>
<summary><b>Desafios em JavaScript (10 algoritmos)</b></summary>

<br>

| # | Desafio | Conceitos Aplicados | Código-Fonte |
| :-: | :--- | :--- | :---: |
| 01 | Calculadora de Partidas Rankeadas | Funções, Operadores e Estruturas Condicionais | [Ver Script](<./Formação Lógica de Programação/JavaScript/Calculadora de Partidas Rankeadas.js>) |
| 02 | Capturando Pokémons Iniciais | Entrada/Saída de Dados e Condicionais | [Ver Script](<./Formação Lógica de Programação/JavaScript/Capturando Pokémons Iniciais.js>) |
| 03 | Classificador de Nível de Herói | Variáveis, Operadores Lógicos e Decisão | [Ver Script](<./Formação Lógica de Programação/JavaScript/Classificador de Nível de Herói.js>) |
| 04 | Coleta de Tesouros no Dungeon | Laços de Repetição e Controle de Fluxo | [Ver Script](<./Formação Lógica de Programação/JavaScript/Coleta de Tesouros no Dungeon.js>) |
| 05 | Combinando Nomes de Pokémons | Manipulação de Strings e Funções | [Ver Script](<./Formação Lógica de Programação/JavaScript/Combinando Nomes de Pokémons.js>) |
| 06 | Escrevendo as Classes de Um Jogo | Programação Orientada a Objetos (Classes e Métodos) | [Ver Script](<./Formação Lógica de Programação/JavaScript/Escrevendo as Classes de Um Jogo.js>) |
| 07 | Geração de Biomas em um Mundo de Blocos | Loops, Arrays e Lógica Algorítmica | [Ver Script](<./Formação Lógica de Programação/JavaScript/Geração de Biomas em um Mundo de Blocos.js>) |
| 08 | Gerenciamento de Itens Mágicos | POO, Atributos e Instanciação de Objetos | [Ver Script](<./Formação Lógica de Programação/JavaScript/Gerenciamento de Itens Mágicos.js>) |
| 09 | Jornada do Herói | Operadores Matemáticos e Posicionamento | [Ver Script](<./Formação Lógica de Programação/JavaScript/Jornada do Herói.js>) |
| 10 | Pontos de Experiência | Cálculos Matemáticos e Retorno de Valores | [Ver Script](<./Formação Lógica de Programação/JavaScript/Pontos de Experiência.js>) |

</details>

---

## Formação Power BI Analyst

Conjunto modular com **7 desafios de projeto** abrangendo ETL no Power Query, modelagem dimensional (*Star Schema*), DAX, UI/UX para dashboards e recursos avançados de *Analytics*. Consulte também o [índice central da formação](<./Formação Power BI Analyst/README.md>).

| # | Projeto | Foco e Recursos Principais | Documentação |
| :-: | :--- | :--- | :---: |
| 01 | **Integração e Transformação Corporativa (MySQL & Azure)** | ETL completo da base `azure_company` (6 tabelas) em camadas (`01_Staging`, `02_Dimensoes`, `03_Fatos_e_Agregacoes`), *Left Outer Merge*, *Self-Merge*, divisão de `Address`, dimensão `Store` e relacionamentos `1:*`. | [Ver README](<./Formação Power BI Analyst/dio-corporativo-integracao-mysql-azure/README.md>) |
| 02 | **Relatório Financeiro com Foco em UX (Dashboard Gerencial)** | Reformulação de painel financeiro guiada por Posicionamento, Contraste, Proporção Áurea e Segmentação, com menu lateral, estados de botão (*Hover*/Selecionado) e *bookmarks*. | [Ver README](<./Formação Power BI Analyst/dio-dashboard-gerencial/README.md>) |
| 03 | **Dashboard de Relatórios Dinâmicos (Analytics Avançado)** | Relatório de **9 páginas** sobre *Financial Sample* com *Play Axis*, *Clusters*, detecção de *Outliers*, *Buckets* (histograma), *Top N*, *Bullet Chart*, *Ribbon Chart*, Sankey e *Trend Line*. | [Ver README](<./Formação Power BI Analyst/dio-dashboard-relatorios-dinamicos/README.md>) |
| 04 | **Dashboard de Vendas e Lucro (Multipáginas & Sankey)** | Relatório de **4 páginas** integradas comparando *Sales*, *Gross Sales*, *Profit*, *COGS* e descontos, com matriz trimestral dinâmica, *Waterfall* e Diagrama de Sankey. | [Ver README](<./Formação Power BI Analyst/dio-dashboard-vendas-lucro/README.md>) |
| 05 | **Modelagem Star Schema e Análise de Vendas com DAX** | Normalização de `Financial Sample.xlsx` em esquema estrela via referências no Power Query, chaves `SK_ID`/`ID_Produto`, estatísticas agrupadas em `D_Produtos` e `D_Calendário` dinâmica em DAX (`E-commerce.pbit`). | [Ver README](<./Formação Power BI Analyst/dio-ecommerce-dax/README.md>) |
| 06 | **Análise de Vendas e Lucro (Sales Report)** | Dashboard de **3 páginas** sobre `Financial_Sample.xlsx` com foco em *Data Storytelling*, *bookmarks*, Árvore de Decomposição, *Waterfall* e mapas geográficos. | [Ver README](<./Formação Power BI Analyst/dio-powerbi-sales-report/README.md>) |
| 07 | **Modelagem Dimensional Universitária (Star Schema)** | Conversão de um modelo OLTP universitário em esquema estrela (Kimball) focado no Professor, escrito em DBML (`dbdiagram.io`), com `Fato_Atividade_Docente` e 5 dimensões desnormalizadas. | [Ver README](<./Formação Power BI Analyst/dio-star-schema/README.md>) |

> Nota: Os projetos 03, 04, 05 e 06 utilizam a base *Financial Sample*, evoluindo da modelagem dimensional em esquema estrela até relatórios multipáginas com recursos avançados de visualização e *Analytics*.

---

## Machine Learning

Projetos de **Deep Learning / Visão Computacional** com *Transfer Learning* e fundamentos matemáticos de **pré-processamento de imagens** implementados em Python puro. Consulte também o [índice central da trilha](<./Machine Learning/README.md>).

| Projeto | Foco e Recursos Principais | Documentação |
| :--- | :--- | :---: |
| **Classificação de Gatos e Cães (Transfer Learning com MobileNetV2)** | Classificação binária em **23.422 imagens** (`PetImages`) com MobileNetV2 pré-treinada na ImageNet em duas fases (*feature extraction* + *fine-tuning*), alcançando **98,81% de acurácia** no conjunto de teste (28 erros em 2.348 imagens). Código modularizado em `src/` + notebook Jupyter. | [Ver README](<./Machine Learning/Classificação de Gatos e Cães/README.md>) |
| **Redução de Dimensionalidade em Imagens** | Implementação em **Python puro** (sem OpenCV, NumPy ou Pillow) da conversão de imagens `PPM (P3)` para escala de cinza (ITU-R BT.601) e binarização (*thresholding*), gravando saídas em `PGM (P2)` e exportando comparativos em `PNG` via `struct` e `zlib`, com testes unitários via `assert`. | [Ver README](<./Machine Learning/Dimensionalidade em Imagens/README.md>) |

---

## Estrutura do Repositório

```text
dio-desafios
├── Agentes de IA do Zero a Prática/
│   ├── Detecção de Anomalias em Transações em Python/
│   │   ├── deteccao_fraude_cartao.ipynb
│   │   ├── deteccao_fraude_cartao.py
│   │   └── README.md
│   ├── Projetando o Prompt de um Agente de Atendimento ao Cliente/
│   │   ├── prompt_do_agente_de_atendimento_ao_cliente.md
│   │   └── README.md
│   └── README.md
├── Cibersegurança/
│   ├── Amazon GuardDuty/
│   │   ├── PROMPT.md
│   │   ├── README.md
│   │   └── TESTES.md
│   └── Brute Force com Medusa e Kali Linux/
│       ├── dados/
│       ├── resultados/
│       ├── src/
│       ├── tests/
│       ├── README.md
│       └── TESTES.md
├── Formação Análise de Dados com Excel e IA/
│   ├── Dashboard da Porsche com Agentes de IA/
│   │   ├── images/
│   │   ├── Dashboard_Porsche_IA.html
│   │   ├── base_dados_porsche.xlsx
│   │   └── README.md
│   ├── Dashboard de Vendas do Xbox com Excel/
│   │   ├── images/
│   │   ├── Dashboard de Vendas do Xbox com Excel.xlsx
│   │   └── README.md
│   ├── Organizador de Declaração de Imposto de Renda/
│   │   ├── images/
│   │   ├── Organizador de Declaração de Imposto de Renda.xlsx
│   │   └── README.md
│   └── Simulador Investimentos FII/
│       ├── images/
│       ├── Project_DIO_Invest.xlsx
│       └── README.md
├── Formação Fundamentos de Inteligência Artificial/
│   └── break-these-chains/
│       ├── docs/
│       ├── LICENSE
│       └── README.md
├── Formação Lógica de Programação/
│   ├── JavaScript/
│   │   ├── (*.js - 10 scripts de resolução)
│   │   └── README.md
│   └── Python/
│       ├── (*.py - 10 scripts de resolução)
│       └── README.md
├── Formação Power BI Analyst/
│   ├── dio-corporativo-integracao-mysql-azure/
│   ├── dio-dashboard-gerencial/
│   ├── dio-dashboard-relatorios-dinamicos/
│   ├── dio-dashboard-vendas-lucro/
│   ├── dio-ecommerce-dax/
│   ├── dio-powerbi-sales-report/
│   ├── dio-star-schema/
│   └── README.md
├── Machine Learning/
│   ├── Classificação de Gatos e Cães/
│   │   ├── data/
│   │   ├── images/
│   │   ├── models/
│   │   ├── notebooks/
│   │   ├── src/
│   │   ├── requirements.txt
│   │   └── README.md
│   ├── Dimensionalidade em Imagens/
│   │   ├── images/
│   │   ├── src/
│   │   ├── tests/
│   │   ├── main.py
│   │   └── README.md
│   └── README.md
├── LICENSE
└── README.md
```

---

## Como Navegar e Executar

1. **Clone o repositório:**
   ```bash
   git clone https://github.com/Cardasz/dio-desafios.git
   cd dio-desafios
   ```
2. **Acesse a pasta do projeto desejado:** cada diretório possui seu próprio `README.md` com pré-requisitos, instruções de execução, fontes de dados e evidências visuais.
3. **Execução conforme a tecnologia:**
   - **Python / Machine Learning / Agentes de IA / Cibersegurança:** scripts puros podem ser executados diretamente com `python <arquivo>.py`. Projetos com dependências externas (como `Classificação de Gatos e Cães`) incluem `requirements.txt` e notebook `.ipynb`. Datasets muito grandes não são versionados e possuem links oficiais de download no respectivo `README.md`.
   - **JavaScript:** os desafios de lógica podem ser executados com `node "<arquivo>.js"`.
   - **Excel e Power BI:** abra os arquivos `.xlsx`, `.pbix` ou `.pbit` no Microsoft Excel ou Power BI Desktop.
   - **Dashboards Web:** o painel Porsche Sales Intelligence está publicado no GitHub Pages e também pode ser aberto localmente pelo navegador.

---

## Licença

Os projetos deste repositório seguem a licença definida na raiz ([LICENSE](./LICENSE)), salvo indicação específica em subdiretórios (como o projeto *Break These Chains*, licenciado sob **MIT**).

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
