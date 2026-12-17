# Detecção de Fraude em Transações de Cartão de Crédito

![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white)
![XGBoost](https://img.shields.io/badge/XGBoost-189FDD?style=for-the-badge)
![SHAP](https://img.shields.io/badge/Explicabilidade-SHAP-6E5494?style=for-the-badge)
![Trilha](https://img.shields.io/badge/DIO-Agentes_de_IA-232F3E?style=for-the-badge)

Projeto de Machine Learning ponta a ponta desenvolvido na trilha **Agentes de IA do Zero a Prática** da **DIO (Digital Innovation One)**, voltado à detecção de transações fraudulentas em um cenário de **desbalanceamento extremo**, da exploração dos dados à explicabilidade individual das decisões com **SHAP**.

> **Dataset:** [Credit Card Fraud Detection (Google Storage / TensorFlow)](https://storage.googleapis.com/download.tensorflow.org/data/creditcard.csv) — carregado diretamente via URL no notebook (não versionado no repositório por ultrapassar o limite de 100 MB do GitHub).

---

## Índice

1. [O problema e o impacto do desbalanceamento](#o-problema-e-o-impacto-do-desbalanceamento)
2. [Preparação dos dados](#preparação-dos-dados)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Estrutura do repositório](#estrutura-do-repositório)
5. [Como executar](#como-executar)
6. [Comparação entre modelos](#comparação-entre-modelos)
7. [Limiar de decisão e explicabilidade com SHAP](#limiar-de-decisão-e-explicabilidade-com-shap)
8. [Evoluções em relação ao caminho base](#evoluções-em-relação-ao-caminho-base)
9. [Limitações e próximos passos](#limitações-e-próximos-passos)
10. [Autor](#autor)

---

## O problema e o impacto do desbalanceamento

A base reúne **284.807 transações reais** de cartão de crédito europeias ocorridas em dois dias, com 30 variáveis explicativas (`Time`, `Amount` e `V1` a `V28`, anonimizadas via PCA) e o alvo `Class` (`0` = normal, `1` = fraude).

Apenas **492 transações (0,1727%) são fraudes**. Nesse contexto, a **acurácia é uma métrica enganosa**: um modelo trivial que classifica todas as operações como normais alcança **99,83% de acurácia**, mas não captura nenhuma fraude.

Por isso, a avaliação foi concentrada na **classe positiva (fraude)** usando:

- **Recall:** fração das fraudes reais efetivamente detectadas (prioridade para reduzir prejuízo financeiro direto).
- **Precisão:** fração dos alertas emitidos que eram fraudes reais (controla o atrito com clientes legítimos).
- **F1-Score:** equilíbrio harmônico entre precisão e recall.
- **PR-AUC (Precision-Recall AUC):** muito mais sensível a falsos positivos do que a curva ROC em bases altamente desbalanceadas.

---

## Preparação dos dados

1. **Transformação de valor:** aplicação de `np.log1p(Amount)` para reduzir a forte assimetria à direita dos valores transacionados.
2. **Engenharia de atributos temporais:** criação de variáveis causais (`Hour`, `Time_Diff`, `Amount_Rolling_Mean_20` e `Amount_To_Rolling_Ratio`) para capturar ritmo de transações e desvios de valor em sequência sem introduzir vazamento de dados futuros.
3. **Divisão estratificada:** separação em 80% treino e 20% teste com `stratify=y`, preservando a proporção exata de 0,17% de fraudes em ambos os conjuntos.
4. **Prevenção de *Data Leakage*:** `StandardScaler` e técnicas de reamostragem (`RandomUnderSampler` e `SMOTE`) encapsulados dentro de `Pipeline` / `ImbPipeline`, garantindo que estatísticas de escala e amostras sintéticas sejam ajustadas apenas nos dados de treino.

---

## Tecnologias utilizadas

| Ferramenta / Biblioteca | Uso no projeto |
| :--- | :--- |
| **Python 3** | Linguagem principal do pipeline e do script |
| **Pandas / NumPy** | Manipulação tabular, transformação logarítmica e atributos temporais |
| **scikit-learn** | Split estratificado, `StandardScaler`, `Pipeline`, `GridSearchCV` e métricas |
| **imbalanced-learn** | `ImbPipeline`, `RandomUnderSampler` e `SMOTE` |
| **XGBoost / LightGBM** | Modelos de *gradient boosting* com ponderação de classe |
| **SHAP** | Interpretabilidade global (*Beeswarm*) e local (*Waterfall*) |
| **Google Colab / Jupyter** | Execução reproduzível do experimento |

---

## Estrutura do repositório

```text
Detecção de Anomalias em Transações em Python/
├── deteccao_fraude_cartao.ipynb   # Notebook completo (EDA, modelagem, limiar e SHAP)
├── deteccao_fraude_cartao.py      # Script Python equivalente do pipeline
└── README.md                      # Documentação do projeto
```

---

## Como executar

### Opção 1 — Google Colab (recomendada)

1. Abra o arquivo `deteccao_fraude_cartao.ipynb` no [Google Colab](https://colab.research.google.com/drive/1k-QHKYG-Eet9qgKRD_dARJfN-8r9ZkaN?usp=sharing).
2. Execute **Ambiente de execução → Executar tudo**.
3. As bibliotecas extras são instaladas automaticamente na primeira célula e os dados são baixados diretamente da fonte oficial.

### Opção 2 — Execução local

```bash
git clone https://github.com/Cardasz/dio-desafios.git
cd "dio-desafios/Agentes de IA do Zero a Prática/Detecção de Anomalias em Transações em Python"
python deteccao_fraude_cartao.py
```

---

## Comparação entre modelos

Resultados no conjunto de teste para a **classe de fraude** com limiar padrão (`0.5`):

| Modelo | Recall | Precisão | F1-Score | ROC-AUC | PR-AUC |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Regressão Logística (Baseline) | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |
| Regressão Logística (Balanced) | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |
| Random Forest (Balanced) | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |
| XGBoost (`scale_pos_weight`) | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |
| LightGBM (`is_unbalance`) | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |
| XGBoost + RandomUnderSampler | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |
| XGBoost + SMOTE | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` | `[0.XXXX]` |

> **Análise de Reamostragem:** o *RandomUnderSampler* eleva o recall, porém derruba a precisão drasticamente pelo descarte massivo de exemplos normais. O *SMOTE* e o ajuste de peso de classe (`scale_pos_weight`) mantiveram melhor equilíbrio entre recall e PR-AUC.

> **Nota:** os campos marcados com `[0.XXXX]` e `[XX]` devem ser preenchidos com a saída da execução final consolidada do notebook.

---

## Limiar de decisão e explicabilidade com SHAP

### Ajuste de hiperparâmetros e limiar

Após otimizar o **XGBoost** via `GridSearchCV` com `StratifiedKFold` e métrica `recall`, comparamos os limiares `0.5` e `0.3`:

- **Limiar 0.5:** Recall = `[0.XXXX]` | Precisão = `[0.XXXX]` | Fraudes detectadas = `[XX/98]` | Falsos alarmes = `[XX]`
- **Limiar 0.3 (escolhido):** Recall = `[0.XXXX]` | Precisão = `[0.XXXX]` | Fraudes detectadas = `[XX/98]` | Falsos alarmes = `[XX]`

Reduzir o limiar para `0.3` permitiu capturar `[X]` fraudes adicionais a um custo controlado de falsos alarmes — trade-off justificável quando o custo de uma fraude não bloqueada supera o custo operacional de uma verificação preventiva.

### O que o SHAP mostrou

- **Visão Global (*Beeswarm*):** as componentes `V14`, `V4`, `V12`, `V10` e `V17` concentraram o maior poder discriminativo. Valores muito negativos em `V14` e `V12` e valores elevados em `V4` empurram consistentemente a probabilidade para a classe de fraude.
- **Visão Local (*Waterfall*):** na transação fraudulenta inspecionada individualmente, o gráfico de cascata quantificou exatamente quanto cada variável somou à log-odds base até ultrapassar o limiar `0.3`, permitindo auditar o motivo do bloqueio.

---

## Evoluções em relação ao caminho base

- **Engenharia de atributos temporais:** inclusão de hora do dia, intervalo entre transações consecutivas e razão do valor atual frente à média móvel recente.
- **Comparação sistemática de reamostragem:** teste controlado de *RandomUnderSampler* vs. *SMOTE* dentro de `ImbPipeline` (sem vazamento na validação cruzada).
- **Ampliação de algoritmos:** adição do **LightGBM** à bateria de comparação e validação do **Random Forest em Pipeline** com ajuste de limiar.
- **Curva de trade-off de limiares:** visualização contínua de Precisão, Recall e F1 entre `0.05` e `0.95` para embasar a escolha de `0.3`.
- **Explicação local com SHAP Waterfall:** além da importância global, decomposição individual de uma fraude detectada.

---

## Limitações e próximos passos

- Preencher os valores definitivos da tabela comparativa e dos limiares após congelar a semente de execução final.
- Validar a estabilidade temporal do modelo com divisão cronológica (*TimeSeriesSplit*) além da divisão estratificada.
- Salvar o pipeline treinado em disco (`joblib`) e criar uma função de inferência com explicação SHAP automatizada por transação.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
