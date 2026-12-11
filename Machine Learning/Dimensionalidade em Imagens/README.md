# Redução de Dimensionalidade em Imagens para Redes Neurais

![Python](https://img.shields.io/badge/Python-3.14-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Zero Dependencies](<https://img.shields.io/badge/Dependências-Nenhuma%20(Python%20Puro)-2EA44F?style=for-the-badge>)
![Formats](<https://img.shields.io/badge/Formatos-PPM%20(P3)%20%7C%20PGM%20(P2)%20%7C%20PNG-6E5494?style=for-the-badge>)

Projeto desenvolvido como **Desafio de Projeto da DIO (Digital Innovation One)** na formação de **Machine Learning**. O objetivo é implementar, em **Python puro** (sem bibliotecas externas como OpenCV, NumPy ou Pillow), algoritmos de pré-processamento de imagens para transformar uma imagem colorida (RGB) em **níveis de cinza (0 a 255)** e em **imagem binarizada (0 e 255 — preto e branco)**.

> **Destaque:** Toda a leitura de pixels, aplicação das fórmulas matemáticas, gravação em formato PGM e exportação visual em PNG foi construída utilizando apenas recursos nativos da biblioteca padrão do Python (`open()`, listas, laços de repetição, `os`, `struct` e `zlib`).

---

## Índice

1. [Objetivo e conceito de redução de dimensionalidade](#objetivo-e-conceito-de-redução-de-dimensionalidade)
2. [Formatos de imagem utilizados](#formatos-de-imagem-utilizados)
3. [Tecnologias utilizadas](#tecnologias-utilizadas)
4. [Arquitetura do pipeline](#arquitetura-do-pipeline)
5. [Estrutura do repositório](#estrutura-do-repositório)
6. [Como executar](#como-executar)
7. [Resultados](#resultados)
8. [Desafios encontrados e aprendizados](#desafios-encontrados-e-aprendizados)
9. [Limitações e próximos passos](#limitações-e-próximos-passos)
10. [Referências](#referências)

---

## Objetivo e conceito de redução de dimensionalidade

Em tarefas de **Visão Computacional** e **Redes Neurais**, uma imagem colorida RGB possui 3 canais por pixel (Vermelho, Verde e Azul), o que triplica a quantidade de dados de entrada em comparação a uma imagem monocromática. Reduzir a dimensionalidade simplifica a representação dos dados, diminui o custo computacional e facilita a extração de padrões como bordas, contornos e formas.

O processamento foi dividido em duas transformações matemáticas principais:

### 1. Conversão para escala de cinza (*Grayscale*)

Utiliza uma **média ponderada** dos três canais RGB baseada na sensibilidade do olho humano (padrão ITU-R BT.601), reduzindo 3 canais para 1 canal com valores de `0` a `255`:

$$
\text{Gray} = 0{,}299R + 0{,}587G + 0{,}114B
$$

### 2. Conversão para imagem binária (*Thresholding*)

Aplica um **limiar** (*threshold*) inicialmente definido em `128` sobre a imagem em escala de cinza, reduzindo cada pixel para apenas dois valores possíveis (`0` para preto ou `255` para branco):

$$
\text{Binary}(p) = \begin{cases} 255, & \text{se } p \ge 128 \\ 0, & \text{se } p < 128 \end{cases}
$$

---

## Formatos de imagem utilizados

Para evitar a necessidade de implementar decodificadores complexos de compressão (como JPEG) do zero e manter o foco nos algoritmos de processamento de pixels, foram escolhidos os formatos ASCII da família **Netpbm**, além de uma exportação auxiliar em **PNG** para visualização:

| Formato                | Tipo                       | Aplicação no projeto                                         |
| :--------------------- | :------------------------- | :------------------------------------------------------------- |
| **PPM (`P3`)** | Texto (ASCII)              | Leitura manual dos pixels RGB da imagem colorida original      |
| **PGM (`P2`)** | Texto (ASCII)              | Gravação da imagem convertida para escala de cinza (0 a 255) |
| **PGM (`P2`)** | Texto (ASCII)              | Gravação da imagem binarizada com valores 0 e 255            |
| **PNG**          | Binário nativo (`zlib`) | Exportação do antes e depois para visualização direta      |

---

## Tecnologias utilizadas

| Ferramenta / Módulo            | Uso no projeto                                                                                     |
| :------------------------------ | :------------------------------------------------------------------------------------------------- |
| **Python 3**              | Linguagem principal (sem dependências externas)                                                   |
| **`open()` e listas**   | Leitura e escrita manual dos arquivos PPM (`P3`) e PGM (`P2`)                                  |
| **`os`**                | Manipulação de caminhos e criação automática de diretórios de saída                         |
| **`struct` e `zlib`** | Montagem nativa dos *chunks* (`IHDR`, `IDAT`, `IEND`) para exportar PNGs de visualização |
| **`assert`**            | Testes automatizados para validação matemática dos algoritmos                                   |

---

## Arquitetura do pipeline

```text
Entrada: images/input/*.ppm (PPM P3 - RGB)
  └─ src/image_reader.py .......... Lê cabeçalho e matriz 2D de tuplas (R, G, B)
      ├─ src/image_writer.py ...... Exporta original em PNG (images/output/png/)
      └─ src/image_processor.py ... Aplica média ponderada (RGB → Grayscale 0–255)
          ├─ src/image_writer.py .. Salva *_grayscale.pgm e *_grayscale.png
          └─ src/image_processor.py Aplica thresholding (Grayscale → Binary 0/255)
              └─ src/image_writer.py Salva *_binary.pgm e *_binary.png
```

| Item                           | Detalhe                                                            |
| :----------------------------- | :----------------------------------------------------------------- |
| Entrada suportada              | Todos os arquivos `.ppm` (`P3`) presentes em `images/input/` |
| Limiar padrão (*threshold*) | `128`                                                            |
| Imagem de teste sintética     | `exemplo.ppm` (`6 × 6` pixels)                                |
| Imagem real processada         | `The-Afghan-Girl.ppm` (`676 × 1024` pixels)                   |

---

## Estrutura do repositório

```text
📦 Dimensionalidade em Imagens para Redes Neurais
 ┣ 📂 images
 ┃ ┣ 📂 input
 ┃ ┃ ┣ 📜 exemplo.ppm                # Imagem RGB sintética (6x6) para validação rápida
 ┃ ┃ ┗ 📜 The-Afghan-Girl.ppm        # Imagem real convertida para PPM (P3)
 ┃ ┗ 📂 output
 ┃   ┣ 📂 png                        # Versões PNG (original, grayscale e binary) para visualização
 ┃   ┣ 📜 exemplo_grayscale.pgm
 ┃   ┣ 📜 exemplo_binary.pgm
 ┃   ┣ 📜 The-Afghan-Girl_grayscale.pgm
 ┃   ┗ 📜 The-Afghan-Girl_binary.pgm
 ┣ 📂 src
 ┃ ┣ 📜 image_reader.py              # Leitura manual dos pixels RGB (PPM P3)
 ┃ ┣ 📜 image_processor.py           # Algoritmos de escala de cinza e binarização
 ┃ ┗ 📜 image_writer.py              # Gravação em PGM (P2) e exportação visual em PNG
 ┣ 📂 tests
 ┃ ┗ 📜 test_processing.py           # Validação dos cálculos e matrizes com assert
 ┣ 📜 main.py                        # Orquestração e execução do pipeline
 ┣ 📜 .gitignore                     # Ignora caches e arquivos temporários do Python
 ┗ 📜 README.md
```

---

## Como executar

**1. Clone o repositório e entre na pasta do projeto**

```bash
git clone https://github.com/Cardasz/dio-desafios.git
cd "dio-desafios/Machine Learning/Dimensionalidade em Imagens para Redes Neurais"
```

> Não é necessário criar ambiente virtual nem instalar dependências externas, pois o projeto utiliza apenas a biblioteca padrão do Python.

**2. Execute os testes automatizados**

```bash
python tests/test_processing.py
```

Saída esperada:

```text
Todos os testes passaram com sucesso!
```

**3. Execute o processamento das imagens**

```bash
python main.py
```

O script processará automaticamente todos os arquivos `.ppm` encontrados em `images/input/`, salvando os arquivos `.pgm` em `images/output/` e os comparativos `.png` em `images/output/png/`.

---

## Resultados

### Validação dos testes unitários

Os testes em `tests/test_processing.py` validaram:

- Conversão de cores extremas (`(0, 0, 0) → 0` e `(255, 255, 255) → 255`);
- Pesos individuais dos canais RGB (`R → 76`, `G → 149`, `B → 29`);
- Limites exatos do *thresholding* (`127 → 0` e `128 → 255`);
- Transformação completa de matrizes 2D.

### Comparativo visual (Imagem real — `676 × 1024` px)

|                       Original (RGB)                       |                   Escala de Cinza (0–255)                   |              Binarizada (Threshold = 128)              |
| :---------------------------------------------------------: | :-----------------------------------------------------------: | :-----------------------------------------------------: |
| ![Original](images/output/png/The-Afghan-Girl_original.png) | ![Grayscale](images/output/png/The-Afghan-Girl_grayscale.png) | ![Binary](images/output/png/The-Afghan-Girl_binary.png) |

---

## Desafios encontrados e aprendizados

| Desafio                                                            | Como foi resolvido                                                                                                               |
| :----------------------------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------- |
| **Processar imagens sem bibliotecas externas**               | Adoção dos formatos Netpbm ASCII (`PPM P3` e `PGM P2`), permitindo leitura e escrita direta em texto puro                  |
| **Visualizar arquivos `.ppm` e `.pgm`**                  | Implementação de um gravador `.png` próprio em `src/image_writer.py` usando apenas `struct` e `zlib` nativos          |
| **Importação de módulos em `tests/test_processing.py`** | Ajuste do `sys.path` com o diretório raiz do projeto para permitir execução direta pelo VS Code ou terminal                 |
| **Organização modular do código**                         | Separação de responsabilidades em leitura (`image_reader`), processamento (`image_processor`) e escrita (`image_writer`) |

**Principais aprendizados:**

- Entender como imagens digitais são representadas internamente como matrizes de pixels e canais de cor.
- Compreender por que a média ponderada ($0{,}299R + 0{,}587G + 0{,}114B$) preserva melhor o contraste percebido pelo olho humano do que uma média aritmética simples.
- Praticar boas práticas de modularização e testes unitários com `assert` em Python puro.

---

## Limitações e próximos passos

- **Desempenho em imagens muito grandes:** como arquivos `P3` são armazenados em texto puro e processados em laços Python, imagens em alta resolução (Full HD/4K) geram arquivos grandes e processamento mais lento.
- Implementar suporte aos formatos binários `P6` (PPM) e `P5` (PGM) para reduzir o tamanho dos arquivos.
- Adicionar limiarização adaptativa (como o **método de Otsu**) para calcular o melhor *threshold* automaticamente conforme o brilho de cada imagem.
- Permitir passar o valor de `threshold` via argumentos de linha de comando (`argparse`).

---

## Referências

- [Especificação do formato PPM (Netpbm)](https://netpbm.sourceforge.net/doc/ppm.html)
- [Especificação do formato PGM (Netpbm)](https://netpbm.sourceforge.net/doc/pgm.html)
- [ITU-R Recommendation BT.601 — Luminância (Escala de Cinza)](https://en.wikipedia.org/wiki/Grayscale#Luma_coding_in_video_systems)
- [Documentação oficial do Python — `zlib` e `struct`](https://docs.python.org/3/library/)

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
