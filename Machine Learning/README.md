# Transfer Learning com MobileNetV2 — Classificação de Gatos e Cães

![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![TensorFlow](https://img.shields.io/badge/TensorFlow-2.22-FF6F00?style=for-the-badge&logo=tensorflow&logoColor=white)
![Keras](https://img.shields.io/badge/Keras-3.16-D00000?style=for-the-badge&logo=keras&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

Projeto desenvolvido como **Desafio de Projeto da DIO (Digital Innovation One)** na formação de **Machine Learning**. O objetivo é aplicar a técnica de **Transfer Learning** em uma rede de *Deep Learning* para classificar imagens de **gatos** e **cães**, partindo de uma **MobileNetV2 pré-treinada na ImageNet**, em duas etapas: *feature extraction* e *fine-tuning*.

> **Resultado final:** **98,81% de acurácia** no conjunto de teste (2.348 imagens inéditas para o modelo), com apenas 28 erros.

---

## Índice

1. [Objetivo e conceito de Transfer Learning](#objetivo-e-conceito-de-transfer-learning)
2. [Dataset](#dataset)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Arquitetura do modelo](#arquitetura-do-modelo)
5. [Estrutura do repositório](#estrutura-do-repositório)
6. [Como executar](#como-executar)
7. [Resultados](#resultados)
8. [Desafios encontrados e aprendizados](#desafios-encontrados-e-aprendizados)
9. [Limitações e próximos passos](#limitações-e-próximos-passos)
10. [Referências](#referências)

---

## Objetivo e conceito de Transfer Learning

**Transfer Learning** (aprendizado por transferência) consiste em reaproveitar o conhecimento de uma rede neural já treinada em uma tarefa grande para resolver uma tarefa nova, normalmente com menos dados e menos tempo de treino.

Uma rede convolucional treinada na **ImageNet** (mais de 1 milhão de imagens, 1.000 classes) já aprendeu a reconhecer bordas, texturas, formas e partes de objetos nas suas primeiras camadas. Em vez de treinar uma rede do zero, o projeto reutiliza essas camadas como **extrator de características** e treina apenas uma pequena "cabeça" de classificação para a nossa tarefa binária.

O treinamento foi dividido em duas fases:

| Fase | Estratégia | O que é treinado | Learning rate |
| :-: | :--- | :--- | :-: |
| **1** | *Feature extraction* | Apenas a cabeça nova (1.281 parâmetros); a base MobileNetV2 fica **congelada** | `1e-3` |
| **2** | *Fine-tuning* | As camadas da base a partir da **camada 100** são descongeladas e ajustadas junto com a cabeça | `1e-5` |

No *fine-tuning* usa-se um learning rate bem menor para ajustar os pesos pré-treinados com cuidado, sem destruir o que a rede já aprendeu.

---

## Dataset

- **Nome:** Cats vs Dogs (Microsoft Research / Asirra), pasta `PetImages`.
- **Classes:** `Cat` (gato) e `Dog` (cão).
- **Quantidade:** **23.422 imagens válidas** após a limpeza de arquivos corrompidos.
- **Pré-processamento:** redimensionamento para **160 × 160 px** e normalização com `preprocess_input` da MobileNetV2 (valores entre -1 e 1).

| Conjunto | Imagens | Proporção | Uso |
| :--- | :-: | :-: | :--- |
| Treino | 18.738 | 80% | Ajuste dos pesos |
| Validação | 2.336 | 10% | Acompanhamento durante o treino |
| Teste | 2.348 | 10% | Avaliação final |

> O dataset **não está versionado neste repositório** (cerca de 800 MB). As instruções de download estão em [Como executar](#como-executar).

Origem do dataset: [Microsoft — Dogs vs. Cats](https://www.microsoft.com/en-us/download/details.aspx?id=54765) · Catálogo: [TensorFlow Datasets — cats_vs_dogs](https://www.tensorflow.org/datasets/catalog/cats_vs_dogs).

---

## Tecnologias utilizadas

| Ferramenta | Uso no projeto |
| :--- | :--- |
| **Python 3.12** | Linguagem principal |
| **TensorFlow 2.22 / Keras 3.16** | Construção, treino e avaliação do modelo |
| **MobileNetV2 (ImageNet)** | Modelo base pré-treinado |
| **scikit-learn** | Relatório de classificação e matriz de confusão |
| **Matplotlib / Seaborn** | Gráficos e visualizações |
| **Pillow** | Validação e limpeza das imagens |
| **Jupyter Notebook (VS Code)** | Ambiente de desenvolvimento e documentação dos experimentos |

O treinamento foi executado **localmente em CPU**, dentro do VS Code. O notebook também pode ser executado no Google Colab com GPU.

---

## Arquitetura do modelo

```text
Entrada (160 × 160 × 3)
  └─ Data Augmentation ........ RandomFlip (horizontal) + RandomRotation (0.1)
      └─ MobileNetV2 ......... include_top=False, pesos da ImageNet → (5 × 5 × 1280)
          └─ GlobalAveragePooling2D → (1280)
              └─ Dropout (0.2)
                  └─ Dense (1, sigmoid) → probabilidade de ser "Dog"
```

| Item | Valor |
| :--- | :--- |
| Parâmetros totais | 2.259.265 (8,62 MB) |
| Parâmetros treináveis (fase 1) | 1.281 |
| Parâmetros congelados (fase 1) | 2.257.984 |
| Otimizador | Adam |
| Função de perda | `binary_crossentropy` |
| Métrica | Acurácia |
| Batch size | 32 |
| Épocas | 5 (fase 1) + 5 (fase 2) |
| Fine-tuning | Camadas 0 a 99 congeladas, demais treináveis |

A *data augmentation* e o *dropout* atuam **apenas durante o treino**. Na avaliação, o modelo recebe as imagens sem alterações.

---

## Estrutura do repositório

```text
📦 Machine Learning
 ┣ 📂 data
 ┃ ┣ 📂 raw              # Dataset original (PetImages/Cat e Dog) — não versionado
 ┃ ┗ 📂 processed        # Reservada para dados processados — não versionada
 ┣ 📂 images             # Gráficos gerados pelo notebook e usados neste README
 ┣ 📂 models             # Modelo treinado (.keras) — não versionado (gerado pelo notebook)
 ┣ 📂 notebooks
 ┃ ┗ 📜 transfer_learning.ipynb   # Pipeline completo: dados, treino, avaliação e gráficos
 ┣ 📂 src
 ┃ ┣ 📜 data_loader.py   # Carga, divisão treino/validação/teste e pré-processamento
 ┃ ┣ 📜 model.py         # Construção do modelo (base pré-treinada + cabeça)
 ┃ ┗ 📜 train.py         # Compilação e treinamento
 ┣ 📜 requirements.txt   # Dependências do projeto
 ┣ 📜 .gitignore
 ┗ 📜 README.md
```

---

## Como executar

**1. Clone o repositório e entre na pasta do projeto**

```bash
git clone https://github.com/Cardasz/dio-desafios.git
cd dio-desafios/"Machine Learning"
```

**2. Crie o ambiente virtual e instale as dependências** (Python 3.10 a 3.12)

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1        # Windows (PowerShell)
# source .venv/bin/activate       # Linux / macOS
pip install -r requirements.txt
```

**3. Baixe o dataset**

Baixe o arquivo `.zip` em [microsoft.com/en-us/download/details.aspx?id=54765](https://www.microsoft.com/en-us/download/details.aspx?id=54765) e extraia em `data/raw/`, de forma que fique assim:

```text
data/raw/PetImages/
├── Cat/
└── Dog/
```

**4. Remova as imagens corrompidas**

O dataset original contém arquivos inválidos. Execute (a partir da pasta `notebooks/`):

```python
from pathlib import Path
from PIL import Image

removidos = 0
for p in Path("../data/raw/PetImages").rglob("*"):
    if not p.is_file():
        continue
    try:
        with open(p, "rb") as f:
            if b"JFIF" not in f.peek(10):
                raise ValueError("não é JPEG válido")
        with Image.open(p) as img:
            img.verify()
    except Exception:
        p.unlink()
        removidos += 1
print("Arquivos inválidos removidos:", removidos)
```

**5. Execute o notebook**

Abra `notebooks/transfer_learning.ipynb` no VS Code, selecione o kernel `.venv` e use **Run All**. O notebook gera os gráficos em `images/` e salva o modelo em `models/modelo_transfer_learning.keras`.

> Em CPU, o treinamento completo levou cerca de **14 min** (fase 1) e **21 min** (fase 2). Para um teste rápido do fluxo, use uma fração do dataset ou execute no Google Colab com GPU.

---

## Resultados

### Resumo

| Métrica | Fase 1 (época 5) | Fase 2 — Fine-tuning (época 10) |
| :--- | :-: | :-: |
| Acurácia de treino | 97,56% | 98,85% |
| Acurácia de validação | 98,07% | 98,59% |
| Loss de treino | 0,0620 | 0,0327 |
| Loss de validação | 0,0499 | 0,0406 |

**Desempenho no conjunto de teste:** acurácia de **98,81%** e loss de **0,0390**.

### Evolução por época

| Época | Fase | Acc. treino | Loss treino | Acc. validação | Loss validação |
| :-: | :-: | :-: | :-: | :-: | :-: |
| 1 | Extração | 0,9601 | 0,1059 | 0,9803 | 0,0533 |
| 2 | Extração | 0,9738 | 0,0712 | 0,9833 | 0,0541 |
| 3 | Extração | 0,9753 | 0,0661 | 0,9824 | 0,0493 |
| 4 | Extração | 0,9768 | 0,0615 | 0,9837 | 0,0462 |
| 5 | Extração | 0,9756 | 0,0620 | 0,9807 | 0,0499 |
| 6 | Fine-tuning | 0,9765 | 0,0626 | 0,9820 | 0,0480 |
| 7 | Fine-tuning | 0,9829 | 0,0475 | 0,9837 | 0,0433 |
| 8 | Fine-tuning | 0,9844 | 0,0400 | 0,9829 | 0,0513 |
| 9 | Fine-tuning | 0,9859 | 0,0388 | 0,9846 | 0,0393 |
| 10 | Fine-tuning | 0,9885 | 0,0327 | 0,9859 | 0,0406 |

### Curvas de acurácia e loss

As épocas 1 a 5 (eixo x de 0 a 4) correspondem à *feature extraction*; a partir da época 6 (eixo x = 5) começa o *fine-tuning*.

![Curva de acurácia](images/curva_acuracia.png)

![Curva de loss](images/curva_loss.png)

**Análise:**

- Na fase 1, a validação ficou **acima** do treino. Isso é esperado: durante o treino, o *dropout* e a *data augmentation* deixam a tarefa mais difícil, enquanto na validação o modelo é avaliado sem essas perturbações.
- Já na primeira época o modelo atingiu cerca de 98% de validação, o que mostra o poder das características aprendidas na ImageNet.
- O *fine-tuning* trouxe um ganho **modesto, porém consistente**: a validação passou de 98,07% (fim da fase 1) para 98,59% (aumento de cerca de 0,5 ponto percentual), e a loss de treino caiu de 0,0620 para 0,0327.
- Ao final, treino (98,85%) e validação (98,59%) ficaram próximos, sem sinal forte de *overfitting*. A loss de validação oscilou entre as épocas 7 e 10, indicando que poucas épocas adicionais já trariam retorno pequeno.

### Matriz de confusão (conjunto de teste)

![Matriz de confusão](images/matriz_confusao.png)

| | Previsto: Cat | Previsto: Dog |
| :--- | :-: | :-: |
| **Real: Cat** | 1.167 | 14 |
| **Real: Dog** | 14 | 1.153 |

Foram **28 erros em 2.348 imagens** (1,19%), distribuídos de forma equilibrada: 14 gatos classificados como cães e 14 cães classificados como gatos. Precisão e *recall* ficaram em torno de **98,8%** nas duas classes, ou seja, o modelo não favorece nenhuma delas.

### Exemplos de predições

![Predições de exemplo](images/predicoes_exemplo.png)

Nas 9 imagens de exemplo do conjunto de teste, todas as previsões estão corretas (título em verde).

---

## Desafios encontrados e aprendizados

| Desafio | Como foi resolvido |
| :--- | :--- |
| **Python não encontrado** no terminal do VS Code (atalho da Microsoft Store) | Instalação do Python 3.12 com a opção *Add python.exe to PATH* e reinício do VS Code |
| **Ativação do `.venv` no PowerShell** | Uso do `Activate.ps1` e ajuste da política de execução de scripts |
| **Avisos do Pylance** em `tensorflow.keras` | Seleção do interpretador do `.venv` e uso de `import keras` diretamente |
| **`ModuleNotFoundError: importlib_resources`** ao usar o `tensorflow-datasets` | Instalação do pacote e inclusão no `requirements.txt` |
| **Timeout no download automático** (`download.microsoft.com`) via `tfds.load` | Download manual do dataset e troca para `keras.utils.image_dataset_from_directory` |
| **Imagens corrompidas** no `PetImages` | Etapa de validação e remoção de arquivos inválidos com Pillow |
| **Avaliação inconsistente:** o `evaluate` dava 98,81%, mas o relatório de classificação mostrava ~52% | O dataset é embaralhado a cada passada; rótulos reais e previsões passaram a ser coletados **no mesmo loop** |
| **Treino lento em CPU** | Uso de poucas épocas, base congelada na fase 1 e possibilidade de rodar no Colab |

**Principais aprendizados:**

- Transfer Learning entrega resultados muito altos com pouco treino: a base congelada, com apenas 1.281 parâmetros treináveis, já passou de 98% de validação.
- O *fine-tuning* exige learning rate baixo e rende ganhos pequenos quando a base já é boa.
- Métricas precisam ser **cruzadas entre si**: o conflito entre `evaluate` e matriz de confusão revelou um erro de código, e não do modelo.
- Documentar os problemas do ambiente (PATH, dependências, rede) faz parte de um projeto reprodutível.

---

## Limitações e próximos passos

- **Conjuntos fixos:** validação e teste foram obtidos por `take`/`skip` de um dataset embaralhado a cada iteração. Para garantir conjuntos fixos e totalmente disjuntos, o ideal é separá-los uma única vez (por exemplo, com `shuffle=False` ou salvando listas de arquivos).
- Testar outras bases pré-treinadas (EfficientNet, ResNet50) e comparar resultados.
- Treinar com mais épocas e `EarlyStopping`.
- Avaliar o modelo com **fotos próprias** (distribuição diferente do dataset).
- Analisar as 28 imagens erradas e aplicar técnicas de interpretabilidade (Grad-CAM).
- Exportar o modelo para uso em aplicações (TensorFlow Lite) e criar um script de inferência.

---

## Referências

- [Notebook de referência: transfer-learning.ipynb (ml4a-guides)](https://colab.research.google.com/github/kylemath/ml4a-guides/blob/master/notebooks/transfer-learning.ipynb)
- [TensorFlow Datasets — cats_vs_dogs](https://www.tensorflow.org/datasets/catalog/cats_vs_dogs)
- [Microsoft — Dataset Dogs vs. Cats (download)](https://www.microsoft.com/en-us/download/details.aspx?id=54765)
- [Keras — Transfer learning & fine-tuning](https://keras.io/guides/transfer_learning/)
- [Sandler et al. (2018) — MobileNetV2: Inverted Residuals and Linear Bottlenecks](https://arxiv.org/abs/1801.04381)

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
