# Machine Learning — Desafios de Projeto (DIO)

![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![TensorFlow](https://img.shields.io/badge/TensorFlow-2.22-FF6F00?style=for-the-badge&logo=tensorflow&logoColor=white)
![Keras](https://img.shields.io/badge/Keras-3.16-D00000?style=for-the-badge&logo=keras&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-F7931E?style=for-the-badge&logo=scikitlearn&logoColor=white)
![Trilha](https://img.shields.io/badge/DIO-Machine_Learning-6E5494?style=for-the-badge)

Diretório central dos projetos desenvolvidos na trilha de **Machine Learning** da **DIO (Digital Innovation One)**. Reúne soluções de **Deep Learning / Visão Computacional** com *Transfer Learning* e fundamentos matemáticos de **pré-processamento de imagens** implementados em Python puro.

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

Os projetos desta pasta cobrem dois extremos complementares da Visão Computacional: a compreensão de baixo nível de como pixels, canais RGB e limiares funcionam sem abstrações externas, e a aplicação de redes convolucionais pré-treinadas modernas com *feature extraction* e *fine-tuning*.

---

## Estrutura do diretório

```text
Machine Learning/
├── Classificação de Gatos e Cães/
│   ├── data/
│   ├── images/
│   ├── models/
│   ├── notebooks/
│   ├── src/
│   ├── .gitignore
│   ├── requirements.txt
│   └── README.md
├── Dimensionalidade em Imagens/
│   ├── images/
│   ├── src/
│   ├── tests/
│   ├── .gitignore
│   ├── main.py
│   └── README.md
└── README.md
```

---

## Projetos concluídos

|      #      | Projeto                                                        | Principais Tecnologias e Conceitos                                                                          | Pasta                                                            |
| :----------: | :------------------------------------------------------------- | :---------------------------------------------------------------------------------------------------------- | :--------------------------------------------------------------- |
| **01** | **Classificação de Gatos e Cães (Transfer Learning)** | TensorFlow 2.22, Keras 3.16, MobileNetV2, *Fine-Tuning*, scikit-learn                                     | [Acessar projeto](<./Classificação de Gatos e Cães/README.md>) |
| **02** | **Redução de Dimensionalidade em Imagens**             | Python puro (zero dependências), `PPM (P3)`, `PGM (P2)`, `PNG` via `struct`/`zlib`, ITU-R BT.601 | [Acessar projeto](<./Dimensionalidade em Imagens/README.md>)      |

---

## Detalhamento dos projetos

### Classificação de Gatos e Cães (`Classificação de Gatos e Cães`)

Pipeline de classificação binária de imagens utilizando **Transfer Learning com MobileNetV2** pré-treinada na ImageNet, dividido em *feature extraction* e *fine-tuning* sobre 23.422 imagens válidas do dataset Microsoft Cats vs Dogs.

- **Destaques:**
  - **98,81% de acurácia** no conjunto de teste (2.348 imagens inéditas, apenas 28 erros balanceados entre as duas classes).
  - Código modularizado em `src/` (`data_loader.py`, `model.py`, `train.py`) e experimento completo em `notebooks/transfer_learning.ipynb`.
  - Documentação completa com evolução por época, curvas de acurácia/loss, matriz de confusão e registro de desafios técnicos.
- [Acessar documentação completa](<./Classificação de Gatos e Cães/README.md>)

### Redução de Dimensionalidade em Imagens (`Dimensionalidade em Imagens`)

Implementação do zero, sem OpenCV, NumPy ou Pillow, dos algoritmos de conversão de imagens coloridas RGB para escala de cinza (média ponderada ITU-R BT.601) e binarização (*thresholding*).

- **Destaques:**
  - Leitura manual de arquivos `PPM (P3)`, gravação em `PGM (P2)` e codificação nativa de comparativos `PNG` usando `struct` e `zlib`.
  - Arquitetura modular (`image_reader.py`, `image_processor.py`, `image_writer.py`) com validação unitária via `assert`.
  - Processamento validado tanto em matriz sintética (`6 x 6` px) quanto em imagem real (`676 x 1024` px).
- [Acessar documentação completa](<./Dimensionalidade em Imagens/README.md>)

---

## Competências e ferramentas consolidadas

- **Deep Learning e Visão Computacional:** Transfer Learning, *feature extraction*, *fine-tuning*, *data augmentation*, MobileNetV2 e avaliação via matriz de confusão.
- **Fundamentos de Processamento de Imagens:** representação matricial RGB, luminância ITU-R BT.601, limiarização e manipulação de formatos Netpbm/PNG.
- **Engenharia de Software em Python:** modularização em pacotes `src/`, testes automatizados, gerenciamento de ambientes virtuais (`.venv`) e reprodutibilidade.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
