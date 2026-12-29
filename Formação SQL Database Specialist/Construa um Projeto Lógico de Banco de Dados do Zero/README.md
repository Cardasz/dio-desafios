# Construa um Projeto Lógico de Banco de Dados do Zero — Formação SQL Database Specialist (DIO)

![MySQL](https://img.shields.io/badge/MySQL-8.0.46-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-InnoDB-2C3E50?style=for-the-badge)
![Mermaid](https://img.shields.io/badge/Mermaid-FF3670?style=for-the-badge&logo=mermaid&logoColor=white)

Projeto desenvolvido como parte do **Desafio de Projeto da Formação SQL Database Specialist da DIO (Digital Innovation One)**. O banco `oficina_mecanica` acompanha uma ordem de serviço (OS) da avaliação do veículo à entrega e preserva os preços apresentados ao cliente.

---

## Índice

1. [Objetivo e escopo][sec1]
2. [Modelo lógico][sec2]
3. [Regras de negócio][sec3]
4. [Consultas de negócio][sec4]
5. [Tecnologias utilizadas][sec5]
6. [Estrutura do repositório][sec6]
7. [Como executar][sec7]
8. [Testes e resultados][sec8]
9. [Limitações][sec9]
10. [Referências][sec10]
11. [Autor][sec11]

[sec1]: #objetivo-e-escopo
[sec2]: #modelo-lógico
[sec3]: #regras-de-negócio
[sec4]: #consultas-de-negócio
[sec5]: #tecnologias-utilizadas
[sec6]: #estrutura-do-repositório
[sec7]: #como-executar
[sec8]: #testes-e-resultados
[sec9]: #limitações
[sec10]: #referências
[sec11]: #autor

---

## Objetivo e escopo

O desafio transforma o modelo conceitual da oficina em um banco relacional transacional. A oficina precisa identificar quem solicitou cada visita, qual equipe avaliou o veículo, quando houve autorização e quanto custaram os serviços e materiais.

Um mesmo veículo pode voltar com outra pessoa. Na carga fictícia, por exemplo, o veículo de placa ZZZ0001 aparece nas ordens 1 e 29 com solicitantes diferentes. Por isso, o histórico associa cliente e veículo por atendimento. A oficina não mantém um cadastro de propriedade legal.

---

## Modelo lógico

![Modelo lógico da oficina com a ordem de serviço ligada ao cliente, veículo, equipe e itens de mão de obra e materiais](./assets/diagramas/modelo_logico.svg)

[Ampliar diagrama](./assets/diagramas/modelo_logico.svg) · [Abrir modelo em Mermaid](./modelagem/modelo_logico.md) · [Consultar dicionário de dados](./docs/dicionario_de_dados.md)

O mapeamento preserva as oito entidades conceituais e resolve três relacionamentos muitos-para-muitos em tabelas associativas. O esquema possui **11 tabelas, 44 colunas e uma visão de totais**.

| Elemento conceitual | Implementação relacional |
| :--- | :--- |
| Cliente, veículo e solicitação | Cada `ordem_servico` referencia um `cliente` e um `veiculo`. |
| Equipe e mecânicos | `equipe_mecanico` admite participação em várias equipes. Uma única equipe avalia e executa a OS. |
| Serviço e tarifa | Cada `servico` consulta uma `referencia_mao_obra`. Uma tarifa pode atender várias atividades. |
| Composição da OS | `item_servico` e `item_peca` guardam quantidade e valor unitário aplicado. Uma OS pode dispensar peças. |
| Decisão do cliente | A resposta e o instante ficam no cabeçalho da OS. O solicitante é o único responsável pela decisão. |
| Valor total | `vw_valores_os` soma os subtotais arredondados por item, com uma linha por atendimento. |

O [mapeamento conceitual e lógico](./docs/mapeamento_conceitual_logico.md) registra as cardinalidades e as decisões adotadas. A [análise de normalização](./docs/normalizacao.md) examina chaves candidatas, dependências funcionais e redundâncias.

---

## Regras de negócio

- **Abertura.** A rotina `abrir_os` grava o cabeçalho e o primeiro serviço na mesma transação. Uma falha no item reverte a abertura.
- **Autorização.** Após a avaliação, o orçamento fica fechado para alterações. A rotina `registrar_decisao` verifica o solicitante e a etapa. O início precisa ser posterior à aprovação.
- **Execução.** A equipe permanece a mesma durante a visita. A conclusão técnica e a devolução do veículo têm prazos e datas efetivas separados.
- **Histórico.** Alterações no tarifário ou no cadastro de peças não recalculam orçamentos anteriores.
- **Indicadores.** As análises de trabalho finalizado incluem as situações `CONCLUIDA` e `ENTREGUE`, usando a data de conclusão técnica.

Consulte as [19 regras de negócio](./docs/regras_de_negocio.md) para ver os estados permitidos e os controles de cada etapa.

---

## Consultas de negócio

O [script de consultas](./sql/03_consultas.sql) contém 25 perguntas com objetivo, granularidade, explicação e SQL.

| Consultas | Domínio | Pergunta de exemplo |
| :--- | :--- | :--- |
| Q01–Q08 | Cadastro e operação | Quais veículos nunca receberam atendimento? |
| Q09–Q13 | Serviços e peças | Quais atividades foram mais executadas? |
| Q14–Q19 | Valores | Qual é a participação dos materiais no valor das ordens finalizadas? |
| Q20–Q25 | Desempenho | Qual é o percentual de ordens concluídas no prazo? |

### Clientes que apresentaram mais de um veículo

```sql
SELECT c.id_cliente, c.nome, COUNT(DISTINCT o.id_veiculo) AS veiculos
FROM cliente AS c
JOIN ordem_servico AS o ON o.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(DISTINCT o.id_veiculo) > 1
ORDER BY veiculos DESC, c.id_cliente;
```

A consulta Q03 encontrou 18 clientes na carga de demonstração. O uso de DISTINCT evita contar visitas repetidas do mesmo veículo como veículos adicionais.

### Conferência do valor de uma ordem

```sql
SELECT numero_os, valor_servicos, valor_pecas, valor_total
FROM vw_valores_os
WHERE numero_os = 1;
```

| OS | Serviços | Peças | Total |
| :--- | ---: | ---: | ---: |
| 1 | R$ 250,00 | R$ 200,00 | **R$ 450,00** |

A OS 1 tem dois serviços e dois tipos de peça. Uma junção direta das duas listas pelo número da ordem produz quatro combinações e eleva a soma para R$ 900,00. A visão agrega cada lista antes de juntar os valores.

---

## Tecnologias utilizadas

| Ferramenta / Conceito | Aplicação no projeto |
| :--- | :--- |
| **MySQL Community Server 8.0.46** | Criação do esquema e execução dos scripts em ambiente isolado |
| **InnoDB e utf8mb4** | Transações, integridade referencial e texto Unicode |
| **SQL** | Restrições, gatilhos, rotinas, visão, CTEs e funções de janela |
| **Mermaid e SVG** | Modelo lógico editável e diagrama vetorial |
| **Python e PowerShell** | Geração e conferência dos artefatos, cálculos independentes e validação local |
| **Markdown** | Documentação e rastreabilidade dos resultados |

---

## Estrutura do repositório

```text
Construa um Projeto Lógico de Banco de Dados do Zero/
├── assets/
│   └── diagramas/
│       └── modelo_logico.svg                # Diagrama vetorial
├── docs/
│   ├── dicionario_de_dados.md
│   ├── mapeamento_conceitual_logico.md      # Matriz de rastreabilidade
│   ├── normalizacao.md
│   ├── referencias.md
│   └── regras_de_negocio.md
├── modelagem/
│   └── modelo_logico.md                     # Mermaid
├── sql/
│   ├── 01_criacao_schema.sql
│   ├── 02_insercao_dados.sql
│   └── 03_consultas.sql
├── testes/
│   ├── integridade.sql
│   └── resultados_testes.md
└── README.md
```

---

## Como executar

Use MySQL 8.0.16 ou superior com modo estrito e suporte a CHECK. A versão testada foi a 8.0.46. Escolha uma instância de desenvolvimento onde o nome `oficina_mecanica` esteja livre. São necessárias permissões de criação de banco, tabelas, visão, gatilhos e rotinas, além de leitura e escrita na base de teste.

1. Execute a [criação do esquema](./sql/01_criacao_schema.sql) uma única vez. Se o banco já existir ou ocorrer qualquer erro, interrompa a execução.
2. Execute a [carga fictícia](./sql/02_insercao_dados.sql) em tabelas vazias. Se a carga falhar, interrompa o script e execute `ROLLBACK` antes de continuar.
3. Execute as [consultas](./sql/03_consultas.sql) e compare os resultados com o relatório.
4. Em uma sessão sem transação pendente, execute os [testes de integridade](./testes/integridade.sql). A rotina de teste utiliza e remove o procedimento `ensaiar_oficina_dio`. Interrompa se a criação falhar.

No cliente **mysql**, iniciado na raiz do projeto e já conectado à instância de desenvolvimento, execute uma linha por vez. No MySQL Workbench, abra os arquivos completos na mesma ordem, preservando os comandos DELIMITER.

```text
SOURCE sql/01_criacao_schema.sql
SOURCE sql/02_insercao_dados.sql
SOURCE sql/03_consultas.sql
SOURCE testes/integridade.sql
```

---

## Testes e resultados

A carga determinística tem 407 registros, incluindo 50 ordens, 100 itens de serviço e 120 itens de peças. Os 48 testes do script passaram e os 11 diagnósticos retornaram zero desvios. Dois ensaios adicionais da abertura atômica passaram em uma cópia descartável.

| Indicador da carga | Resultado |
| :--- | ---: |
| Ordens finalizadas | 34 |
| Mão de obra | R$ 11.205,00 |
| Materiais | R$ 8.247,28 |
| Valor das ordens finalizadas | R$ 19.452,28 |
| Diferença entre visão e cálculo independente | R$ 0,00 |
| Ticket médio | R$ 572,13 |
| Conclusões no prazo | 26 de 34 (76,47%) |

O [relatório de validação](./testes/resultados_testes.md) detalha os casos, as respostas das consultas, os seis planos EXPLAIN e a avaliação dos critérios de aceite.

---

## Limitações

O valor das ordens representa trabalho concluído. Pagamentos, emissão fiscal, descontos e controle de estoque ficam fora do escopo. A aplicação deve autenticar o solicitante e manter pelo menos um profissional por equipe. A composição das equipes registra apenas os vínculos atuais. A abertura normal deve usar a rotina transacional, pois inserir o cabeçalho diretamente pode deixar uma avaliação sem serviço.

---

## Referências

Ullman, Widom e Codd orientam a análise relacional. Kimball, Ross e Inmon fornecem referências complementares para granularidade, integração e histórico. As [fontes e referências](./docs/referencias.md) distinguem o material consultado dos referenciais metodológicos.

---

## Autor

Desenvolvido por **Gabriel Cardoso de Moraes**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/gabriel-cardoso-de-moraes-9129451a7/)
[![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Cardasz)
