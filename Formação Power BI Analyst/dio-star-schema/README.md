# Modelagem Dimensional (Star Schema) — Formação Power BI Analyst (DIO)

![Modelagem Dimensional](https://img.shields.io/badge/Data_Modeling-Star_Schema-0078D4?style=for-the-badge&logo=databricks&logoColor=white)
![dbdiagram.io](https://img.shields.io/badge/dbdiagram.io-DBML-2C3E50?style=for-the-badge&logo=diagramsdotnet&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo deste trabalho é transformar um modelo relacional (OLTP) de uma universidade em um **diagrama dimensional (Star Schema)** voltado para análise de Business Intelligence, tendo como objeto principal de análise o **Professor**.

---

## Estrutura do Repositório

Para manter o projeto organizado e de fácil navegação, o repositório segue a estrutura abaixo:

```text
📦 dio-desafio-star-schema-universidade
 ┣ 📂 codigo
 ┃ ┗ 📜 star_schema.dbml              # Script DBML utilizado para gerar o diagrama no dbdiagram.io
 ┣ 📂 imagens
 ┃ ┣ 🖼️ 01_modelo_relacional.png      # Diagrama relacional original (base do desafio)
 ┃ ┗ 🖼️ 02_star_schema_professor.png  # Diagrama dimensional (Star Schema) resultante
 ┗ 📜 README.md                       # Documentação do projeto
```

---

## Objetivo e Escopo da Modelagem

A partir do diagrama entidade-relacionamento original da universidade, a modelagem dimensional foi conduzida seguindo as diretrizes propostas no desafio:

- **Foco de Análise (Grão):** O **Professor** é o objeto central de estudo, refletindo sua atuação nos cursos ministrados, disciplinas lecionadas e vínculo departamental.
- **Exclusão de Entidades Fora de Escopo:** As tabelas `Aluno` e `Matriculado` do modelo original foram desconsideradas, pois o contexto analítico não exige métricas estudantis.
- **Desnormalização (Padrão Estrela):** Para evitar a estrutura *Snowflake*, todas as dimensões conectam-se diretamente à Tabela Fato. Os dados de `Pré-requisitos` e `Pré-requisitos das disciplinas` foram absorvidos pela dimensão de disciplinas (`Dim_Disciplina`).
- **Dimensão Temporal (`Dim_Data`):** Como o modelo relacional original não possuía atributos temporais, foi criada uma dimensão de datas com múltiplas granularidades (dia, mês, trimestre, semestre e ano) para suportar análises de datas de oferta de cursos e disciplinas.

---

## Arquitetura do Star Schema

O esquema em estrela foi estruturado com **1 Tabela Fato** central e **5 Tabelas Dimensão**:

### Tabela Fato

- **`Fato_Atividade_Docente`**: Centraliza as chaves estrangeiras das dimensões (`idProfessor`, `idDepartamento`, `idCurso`, `idDisciplina`, `idData_Oferta_Disciplina`, `idData_Oferta_Curso`) e armazena os indicadores quantitativos da atividade docente:
  - `carga_horaria_ministrada`
  - `qtd_disciplinas_ministradas`
  - `qtd_cursos_atuacao`
  - `flag_coordenador`

### Tabelas Dimensão

- **`Dim_Professor`**: Atributos descritivos do docente (`idProfessor`, `nome_professor`, `titulacao`, `regime_trabalho`).
- **`Dim_Departamento`**: Informações sobre a unidade acadêmica e coordenação (`idDepartamento`, `nome`, `campus`, `idProfessor_coordenador`).
- **`Dim_Curso`**: Detalhes dos cursos em que o professor atua (`idCurso`, `nome_curso`, `modalidade`, `turno`).
- **`Dim_Disciplina`**: Dados das matérias ministradas, já desnormalizados com informações de pré-requisitos (`idDisciplina`, `nome_disciplina`, `carga_horaria_padrao`, `possui_pre_requisito`, `lista_pre_requisitos`).
- **`Dim_Data`**: Calendário analítico com diferentes níveis de granularidade temporal (`idData`, `data_completa`, `dia`, `mes`, `nome_mes`, `trimestre`, `semestre`, `ano`).

---

## Diagramas (Relacional vs. Dimensional)

### 1. Modelo Relacional Original (OLTP)

Diagrama fornecido como ponto de partida contendo as entidades operacionais da universidade:

![Modelo Relacional Original](./imagens/01_modelo_relacional.png)

---

### 2. Modelo Dimensional Resultante (Star Schema / OLAP)

Diagrama em estrela gerado no **dbdiagram.io** com foco exclusivo nos indicadores dos professores:

![Star Schema Professor](./imagens/02_star_schema_professor.png)

---

## Ferramentas e Conceitos Aplicados

- **dbdiagram.io (DBML):** Criação do esquema visual e exportação do diagrama dimensional.
- **Modelagem Dimensional (Kimball):** Separação clara entre fatos (métricas e chaves) e dimensões (contexto descritivo).
- **Desnormalização e Granularidade:** Consolidação de tabelas auxiliares e definição de múltiplos níveis temporais na `Dim_Data`.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
