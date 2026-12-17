# Integração e Transformação de Dados Corporativos — Formação Power BI Analyst (DIO)

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Power Query](https://img.shields.io/badge/Power_Query-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação Power BI Analyst da DIO (Digital Innovation One)**. O objetivo é realizar a ingestão, limpeza, transformação (ETL) e modelagem de dados da base corporativa `azure_company` utilizando **Power Query** e **Power BI Desktop**, preparando as tabelas para futuras análises em Modelo Estrela.

> **Nota sobre a fonte de dados:** Por indisponibilidade de acesso ativo à instância do MySQL na Azure no momento do desenvolvimento, os dados originais dos scripts SQL (`script_bd_company.sql` e `insercao_de_dados_e_queries_sql.sql`) foram estruturados fielmente em uma pasta de trabalho Excel (`azure_company_powerbi.xlsx`). Todas as etapas de tratamento, mesclas, agrupamentos e modelagem no Power Query e Power BI foram executadas integralmente conforme as diretrizes do desafio.

---

## Índice

1. [Base de dados](#base-de-dados)
2. [Organização das consultas no Power Query](#organização-das-consultas-no-power-query)
3. [Etapas de transformação dos dados (ETL)](#etapas-de-transformação-dos-dados-etl)
4. [Modelagem de dados e evidências](#modelagem-de-dados-e-evidências)
5. [Tecnologias utilizadas](#tecnologias-utilizadas)
6. [Estrutura do repositório](#estrutura-do-repositório)
7. [Como visualizar](#como-visualizar)
8. [Autor](#autor)

---

## Base de dados

A base utilizada corresponde ao esquema relacional **`azure_company`**, composta por 6 tabelas principais (disponíveis em SQL na pasta [`/sql`](./sql) e em Excel na pasta [`/dados`](./dados)):

- `employee` (Colaboradores, salários, endereços e hierarquia)
- `departament` (Departamentos e gerentes responsáveis)
- `dept_locations` (Localizações de cada departamento)
- `project` (Projetos e departamentos vinculados)
- `works_on` (Alocação de horas dos colaboradores nos projetos)
- `dependent` (Dependentes dos colaboradores)

---

## Organização das consultas no Power Query

As consultas foram organizadas em **grupos (pastas)** seguindo boas práticas de Engenharia de BI:

- **`01_Staging` (carga desabilitada):** `departament` e `dept_locations` — mantidas apenas como apoio para as operações de mescla, sem poluir o modelo final.
- **`02_Dimensoes`:** `employee`, `dim_departamento_local`, `project` e `dependent`.
- **`03_Fatos_e_Agregacoes`:** `works_on` e `Colaboradores_por_Gerente`.

---

## Etapas de transformação dos dados (ETL)

Todas as diretrizes do desafio foram aplicadas no **Editor do Power Query**:

1. **Cabeçalhos e tipos de dados:** promoção de cabeçalhos, conversão de identificadores (`Ssn`, `Super_ssn`, `Mgr_ssn`, `Essn`) para **Texto**, datas (`Bdate`) para **Data** e a coluna monetária `Salary` para **Número Decimal Fixo**.
2. **Análise de nulos e inconsistências:**
   - **Colaboradores sem gerente (`Super_ssn`):** identificado apenas um registro nulo (**James Borg**), mantido na base por se tratar do diretor geral (topo da hierarquia).
   - **Departamentos sem gerente (`Mgr_ssn`):** verificado que todos os 3 departamentos possuem gerente atribuído, sem lacunas pendentes.
   - **Horas de projetos (`works_on`):** verificada a alocação de horas, identificando o registro do colaborador `888665555` (James Borg) no projeto `20` com `0.0` horas.
3. **Separação de coluna complexa (`Address`):** divisão em 4 campos (`Numero`, `Rua`, `Cidade` e `Estado`) utilizando delimitador `-` em 3 etapas (mais à esquerda e mais à direita), preservando nomes compostos de ruas como `Fire-Oak`.
4. **Mescla `employee` + `departament`:** junção **Externa Esquerda** (*Left Outer*) com `employee` como tabela base (`Dno` = `Dnumber`), preservando todos os colaboradores e trazendo o nome do departamento (`Departamento`).
5. **Junção de colaboradores e gerentes (*Self-Merge*):** mescla da tabela `employee` com ela mesma (`Super_ssn` = `Ssn`, junção *Left Outer*) para associar cada colaborador ao nome completo do respectivo gerente (`Gerente`).
6. **Mescla de nome e sobrenome:** combinação de `Fname` e `Lname` separadas por espaço em uma única coluna **`Colaborador`**.
7. **Combinação departamento e localização (`dim_departamento_local`):** mescla de `dept_locations` com `departament` (`Dnumber`), unindo `Dlocation` e `Dname` na coluna **`Store`** (*Houston Headquarters*, *Stafford Administration*, *Bellaire Research*, *Sugarland Research* e *Houston Research*) para gerar chaves únicas visando o Modelo Estrela.
8. **Agrupamento de colaboradores por gerente:** criação da consulta de referência `Colaboradores_por_Gerente` com **Agrupar Por** (`Gerente`) e contagem de linhas (`Qtd_Colaboradores`).
9. **Remoção de colunas desnecessárias:** exclusão de colunas redundantes ou sem uso analítico (`Minit`, `Super_ssn`, `Dno` e chaves duplicadas após as mesclas).

### Por que usar Mesclar (*Merge*) e não Acrescentar (*Append*)?

Ao combinar `departament` e `dept_locations`, utiliza-se exclusivamente **Mesclar** (*Merge*), pois essa operação une tabelas **horizontalmente** (adicionando colunas lado a lado) com base em uma chave comum (`Dnumber`), relacionando cada departamento às suas cidades para formar a combinação única `Store`.

Já o **Acrescentar** (*Append*) empilha registros **verticalmente** (novas linhas) e exige tabelas com a mesma estrutura de colunas — o que não se aplica a `departament` e `dept_locations`, que possuem atributos distintos.

---

## Modelagem de dados e evidências

Na **Exibição de Modelo**, foram definidos os relacionamentos **Um para Muitos (`1:*`)** com direção única:

- `employee[Ssn]` → `works_on[Essn]`
- `employee[Ssn]` → `dependent[Essn]`
- `project[Pnumber]` → `works_on[Pno]`
- `employee[Ssn]` → `dim_departamento_local[Mgr_ssn]`

*(A tabela `Colaboradores_por_Gerente` foi mantida desconectada por se tratar de uma agregação pronta, e `dim_departamento_local` não foi ligada diretamente a `project` para evitar cardinalidade muitos-para-muitos.)*

### Capturas de tela

![Evidência 01](./prints/01.png)

![Evidência 02](./prints/02.png)

![Evidência 03](./prints/03.png)

![Evidência 04](./prints/04.png)

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **Microsoft Power BI Desktop e Power Query (M)** | ETL completo, limpeza, tipagem, mesclas (*Left Outer* e *Self-Merge*), divisão de colunas e agrupamento |
| **Modelagem Relacional** | Cardinalidade `1:*`, organização em camadas (`Staging`, `Dimensões` e `Fatos`) e preparação para Modelo Estrela |
| **SQL (MySQL)** | Análise dos scripts DDL/DML da base `azure_company` |
| **Microsoft Excel** | Armazenamento local estruturado da base em `azure_company_powerbi.xlsx` |

---

## Estrutura do repositório

```text
dio-corporativo-integracao-mysql-azure/
├── dados/
│   └── azure_company_powerbi.xlsx                                 # Base estruturada a partir dos scripts SQL
├── prints/
│   ├── 01.png                                                     # Transformação e tabelas no Power Query
│   ├── 02.png                                                     # Relação Gerente x Colaborador
│   ├── 03.png                                                     # Departamento + Localização (Store) e Agrupamento
│   └── 04.png                                                     # Exibição de Modelo (Relacionamentos)
├── sql/
│   ├── script_bd_company.sql                                      # Script DDL de criação do schema azure_company
│   └── insercao_de_dados_e_queries_sql.sql                        # Script DML de inserção e consultas SQL
├── Dashboard corporativo com integração com MySQL e Azure.pbix    # Projeto completo no Power BI Desktop
└── README.md                                                      # Documentação do projeto
```

---

## Como visualizar

1. Abra `Dashboard corporativo com integração com MySQL e Azure.pbix` no **Microsoft Power BI Desktop**.
2. Acesse **Transformar dados** para inspecionar os grupos e etapas aplicadas no Power Query, e **Exibição de Modelo** para validar os relacionamentos.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
