# Modelagem Dimensional (Star Schema) — Formação Power BI Analyst (DIO)

![Modelagem Dimensional](https://img.shields.io/badge/Data_Modeling-Star_Schema-0078D4?style=for-the-badge&logo=databricks&logoColor=white)
![dbdiagram.io](https://img.shields.io/badge/dbdiagram.io-DBML-2C3E50?style=for-the-badge&logo=diagramsdotnet&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo deste trabalho é transformar um modelo relacional (OLTP) de uma universidade em um **diagrama dimensional (Star Schema)** voltado para análise de Business Intelligence, tendo como objeto principal de análise o **Professor**.

---

## Índice

1. [Objetivo e escopo da modelagem](#objetivo-e-escopo-da-modelagem)
2. [Arquitetura do Star Schema](#arquitetura-do-star-schema)
3. [Diagramas (Relacional vs. Dimensional)](#diagramas-relacional-vs-dimensional)
4. [Tecnologias utilizadas](#tecnologias-utilizadas)
5. [Estrutura do repositório](#estrutura-do-repositório)
6. [Como visualizar](#como-visualizar)
7. [Autor](#autor)

---

## Objetivo e escopo da modelagem

A partir do diagrama entidade-relacionamento original da universidade, a modelagem dimensional foi conduzida seguindo as diretrizes do desafio:

- **Foco de análise (grão):** o **Professor** é o objeto central de estudo, refletindo sua atuação nos cursos ministrados, disciplinas lecionadas e vínculo departamental.
- **Exclusão de entidades fora de escopo:** as tabelas `Aluno` e `Matriculado` do modelo original foram desconsideradas, pois o contexto analítico não exige métricas estudantis.
- **Desnormalização (padrão estrela):** para evitar a estrutura *Snowflake*, todas as dimensões conectam-se diretamente à Tabela Fato. Os dados de `Pré-requisitos` e `Pré-requisitos das disciplinas` foram absorvidos pela dimensão `Dim_Disciplina`.
- **Dimensão temporal (`Dim_Data`):** como o modelo relacional original não possuía atributos temporais, foi criada uma dimensão de datas com múltiplas granularidades (dia, mês, trimestre, semestre e ano) para suportar análises de datas de oferta de cursos e disciplinas.

---

## Arquitetura do Star Schema

O esquema em estrela foi estruturado com **1 Tabela Fato** central e **5 Tabelas Dimensão**:

### Tabela Fato

- **`Fato_Atividade_Docente`**: centraliza as chaves estrangeiras das dimensões (`idProfessor`, `idDepartamento`, `idCurso`, `idDisciplina`, `idData_Oferta_Disciplina`, `idData_Oferta_Curso`) e armazena os indicadores quantitativos da atividade docente:
  - `carga_horaria_ministrada`
  - `qtd_disciplinas_ministradas`
  - `qtd_cursos_atuacao`
  - `flag_coordenador`

### Tabelas Dimensão

- **`Dim_Professor`**: atributos descritivos do docente (`idProfessor`, `nome_professor`, `titulacao`, `regime_trabalho`).
- **`Dim_Departamento`**: informações sobre a unidade acadêmica e coordenação (`idDepartamento`, `nome`, `campus`, `idProfessor_coordenador`).
- **`Dim_Curso`**: detalhes dos cursos em que o professor atua (`idCurso`, `nome_curso`, `modalidade`, `turno`).
- **`Dim_Disciplina`**: dados das matérias ministradas, desnormalizados com informações de pré-requisitos (`idDisciplina`, `nome_disciplina`, `carga_horaria_padrao`, `possui_pre_requisito`, `lista_pre_requisitos`).
- **`Dim_Data`**: calendário analítico com múltiplos níveis de granularidade temporal (`idData`, `data_completa`, `dia`, `mes`, `nome_mes`, `trimestre`, `semestre`, `ano`).

---

## Diagramas (Relacional vs. Dimensional)

### 1. Modelo Relacional Original (OLTP)

Diagrama fornecido como ponto de partida contendo as entidades operacionais da universidade:

![Modelo Relacional Original](./imagens/01_modelo_relacional.png)

### 2. Modelo Dimensional Resultante (Star Schema / OLAP)

Diagrama em estrela gerado no **dbdiagram.io** com foco exclusivo nos indicadores dos professores:

![Star Schema Professor](./imagens/02_star_schema_professor.png)

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **dbdiagram.io (DBML)** | Criação do esquema visual e exportação do diagrama dimensional |
| **Modelagem Dimensional (Kimball)** | Separação entre fatos (métricas e chaves) e dimensões (contexto descritivo) |
| **Desnormalização e Granularidade** | Consolidação de tabelas auxiliares e múltiplos níveis temporais em `Dim_Data` |

---

## Estrutura do repositório

```text
dio-star-schema/
├── codigo/
│   └── star_schema.dbml               # Script DBML utilizado no dbdiagram.io
├── imagens/
│   ├── 01_modelo_relacional.png       # Diagrama relacional original (base do desafio)
│   └── 02_star_schema_professor.png   # Diagrama dimensional (Star Schema) resultante
└── README.md                          # Documentação do projeto
```

---

## Como visualizar

1. Consulte os diagramas exportados na pasta `./imagens/`.
2. Para editar ou explorar o esquema interativamente, copie o conteúdo de `./codigo/star_schema.dbml` no [dbdiagram.io](https://dbdiagram.io/).

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
