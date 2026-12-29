# Relatório de validação da oficina

## Ambiente e alcance

A execução de 28/12/2026 usou MySQL Community Server 8.0.46 para Windows, InnoDB e utf8mb4. O servidor de teste utilizou canal nomeado local, TCP desabilitado e diretório de dados exclusivo. A consulta inicial mostrou apenas os schemas internos. Não houve acesso aos bancos do serviço instalado.

A primeira tentativa revelou um delimitador incompleto nos gatilhos de itens. Após o ajuste, o esquema foi criado em instância vazia e a carga foi confirmada com COMMIT. Os dados foram lidos novamente após reiniciar o servidor isolado. Outra instância vazia reproduziu a implantação, a execução das consultas e os resultados dos testes. Os números abaixo contam os casos distintos uma vez.

Na retomada de 29/12/2026, os scripts persistidos eram anteriores à última execução bem-sucedida. Os resultados deste relatório vêm das saídas observadas naquela execução. Os casos e as perguntas foram associados aos IDs dos scripts preservados. A conferência adicional da carga em Python usou Decimal e arredondamento por linha. Não houve nova execução SQL na retomada.

| Objeto | Resultado |
| :--- | ---: |
| Tabelas e chaves primárias | 11 |
| Colunas de tabelas | 44 |
| Chaves estrangeiras | 10 |
| UNIQUE além das PKs | 2 |
| CHECK | 24 |
| Gatilhos | 10 |
| Procedimentos permanentes | 2 |
| Visão de totais | 1 |
| Linhas da carga | 407 |
| Consultas de negócio | 25 |
| Planos EXPLAIN | 6 |
| Testes em integridade.sql | 48 aprovados |
| Ensaios adicionais de abrir_os | 2 aprovados |
| Testes reprovados ou não executados nesses dois grupos | 0 |
| Diagnósticos | 11 sem desvios |

O procedimento de teste é criado e removido no próprio [script de integridade](integridade.sql). Não entra na contagem de rotinas permanentes. O catálogo foi verificado com SHOW TABLES, SHOW CREATE TABLE, DESCRIBE e INFORMATION_SCHEMA. Os diagramas representam as tabelas físicas. A visão é documentada à parte.

## Carga persistida

| Tabela | Linhas |
| :--- | :--- |
| cliente | 20 |
| veiculo | 30 |
| mecanico | 10 |
| equipe | 4 |
| equipe_mecanico | 13 |
| referencia_mao_obra | 10 |
| servico | 20 |
| peca | 30 |
| ordem_servico | 50 |
| item_servico | 100 |
| item_peca | 120 |


Há 50 visitas, 100 linhas de trabalho e 120 de materiais. Dez ordens não têm peças. A contagem considera a carga confirmada antes dos ensaios adicionais de abertura. As associações de equipe refletem a composição atual.

## Testes de integridade

O ensaio usa tratamento de exceções, GET DIAGNOSTICS e ROLLBACK em cada caso. Rejeições só passam quando o número do erro e o trecho identificador da constraint ou da mensagem coincidem. Para os casos positivos, o código zero exige também o número de linhas esperado ou uma condição explícita de prova. As contagens e o CHECKSUM TABLE das 11 tabelas permaneceram iguais antes e depois da bateria. O rollback não promete restaurar a sequência de AUTO_INCREMENT.

O código 1062 indica duplicação, 1451 e 1452 indicam integridade referencial, 3819 indica CHECK violado e 1644 indica rejeição explícita da regra. T05 verifica o cliente inexistente na associação da visita, pois a oficina não possui cadastro de propriedade legal do veículo.

| Caso | Cenário | Código esperado e observado | Controle | Resultado |
| :--- | :--- | :--- | :--- | :--- |
| T01 | Cliente válido | 0 | linhas | Aprovado |
| T02 | Veículo válido | 0 | linhas | Aprovado |
| T03 | Placa duplicada | 1062 | uq_veiculo_placa | Aprovado |
| T04 | Placa fora do padrão | 3819 | ck_veiculo_placa | Aprovado |
| T05 | Visita sem cliente existente | 1452 | fk_ordem_servico_cliente | Aprovado |
| T06 | Visita sem veiculo existente | 1452 | fk_ordem_servico_veiculo | Aprovado |
| T07 | Visita sem equipe existente | 1452 | fk_ordem_servico_equipe | Aprovado |
| T08 | Serviço ausente | 1452 | fk_item_servico_servico | Aprovado |
| T09 | Peça ausente | 1452 | fk_item_peca_peca | Aprovado |
| T10 | Peça em OS ausente | 1452 | fk_item_peca_ordem_servico | Aprovado |
| T11 | Quantidade 0 em servico | 3819 | ck_item_servico_quantidade | Aprovado |
| T12 | Quantidade -1 em servico | 3819 | ck_item_servico_quantidade | Aprovado |
| T13 | Preço negativo em servico | 3819 | ck_item_servico_valor | Aprovado |
| T14 | Quantidade 0 em peca | 3819 | ck_item_peca_quantidade | Aprovado |
| T15 | Quantidade -1 em peca | 3819 | ck_item_peca_quantidade | Aprovado |
| T16 | Preço negativo em peca | 3819 | ck_item_peca_valor | Aprovado |
| T17 | Tarifa negativa | 3819 | ck_referencia_mao_obra_valor | Aprovado |
| T18 | Preço negativo de catálogo | 3819 | ck_peca_preco | Aprovado |
| T19 | Preço divergente da referência | 1644 | TARIFA_DIVERGENTE | Aprovado |
| T20 | Preço divergente da peça | 1644 | PRECO_DIVERGENTE | Aprovado |
| T21 | Fração de unidade indivisível | 1644 | UNIDADE_INDIVISIVEL | Aprovado |
| T22 | Estado inicial inexistente | 1644 | OS_ESTADO_INICIAL | Aprovado |
| T23 | Previsão anterior à emissão | 3819 | ck_ordem_servico_prazos | Aprovado |
| T24 | Conclusão anterior à emissão | 3819 | ck_ordem_servico_conclusao | Aprovado |
| T25 | Entrega antes da conclusão | 3819 | ck_ordem_servico_entrega | Aprovado |
| T26 | Início sem autorização | 1644 | OS_TRANSICAO_INVALIDA | Aprovado |
| T27 | Autorização sem resposta | 3819 | ck_ordem_servico_resposta | Aprovado |
| T28 | Início simultâneo à autorização | 3819 | ck_ordem_servico_inicio | Aprovado |
| T29 | Decisor diferente do solicitante | 1644 | SOLICITANTE_OU_ETAPA_INVALIDA | Aprovado |
| T30 | Segunda decisão | 1644 | SOLICITANTE_OU_ETAPA_INVALIDA | Aprovado |
| T31 | Alteração de equipe | 1644 | OS_IDENTIDADE_FIXA | Aprovado |
| T32 | Mudança da resposta original | 1644 | OS_HISTORICO_FIXO | Aprovado |
| T33 | Orçamento encaminhado sem serviços | 1644 | OS_SEM_SERVICO | Aprovado |
| T34 | Equipe sem profissionais | 1644 | EQUIPE_SEM_MEMBRO | Aprovado |
| T35 | Inclusão após envio ao cliente | 1644 | ORCAMENTO_FECHADO | Aprovado |
| T36 | Alteração de quantidade após autorização | 1644 | ITEM_PROTEGIDO | Aprovado |
| T37 | Exclusão de atendimento | 1644 | OS_PROTEGIDA | Aprovado |
| T38 | Exclusão de material histórico | 1644 | ITEM_PROTEGIDO | Aprovado |
| T39 | Remoção do solicitante referenciado | 1451 | fk_ordem_servico_cliente | Aprovado |
| T40 | Serviço repetido na mesma OS | 1062 | PRIMARY | Aprovado |
| T41 | Múltiplos serviços na avaliação | 0 | linhas | Aprovado |
| T42 | Múltiplas peças na avaliação | 0 | linhas | Aprovado |
| T43 | Preço histórico após dois reajustes | 0 | prova | Aprovado |
| T44 | Dois serviços e duas peças sem multiplicação | 0 | prova | Aprovado |
| T45 | OS sem materiais | 0 | prova | Aprovado |
| T46 | Arredondamento de meio centavo | 0 | prova | Aprovado |
| T47 | Autorização pelo solicitante seguida de execução | 0 | prova | Aprovado |
| T48 | Recusa cancela a ordem | 0 | prova | Aprovado |


### Ensaios adicionais da abertura atômica

A rotina abrir_os controla a própria transação. Estes dois ensaios ocorreram na cópia descartável, depois da validação da massa, fora do procedimento que sempre faz rollback.

| Caso | Entrada | Resultado observado |
| :--- | :--- | :--- |
| A01 | Primeiro serviço com quantidade zero | Aprovado. ck_item_servico_quantidade rejeitou a linha e o cabeçalho foi revertido. Permaneceram 50 ordens. |
| A02 | Primeiro serviço com quantidade um | Aprovado. A nova ordem foi confirmada com uma atividade e total de R$ 150,00. |

Para reproduzir, use apenas uma base descartável recém-carregada. Execute cada comando isoladamente. A primeira chamada deve falhar. A segunda cria uma ordem persistente na cópia.

```sql
USE oficina_mecanica;
CALL abrir_os(1, 1, 1, '2026-06-01', '2026-06-02', '2026-06-03', 1, 0, @os);
SELECT COUNT(*) FROM ordem_servico;
CALL abrir_os(1, 1, 1, '2026-06-01', '2026-06-02', '2026-06-03', 1, 1, @os);
SELECT * FROM vw_valores_os WHERE numero_os = @os;
```

## Diagnósticos de qualidade

| ID | Verificação | Desvios |
| :--- | :--- | :--- |
| D01 | Pais ausentes | 0 |
| D02 | Chaves repetidas | 0 |
| D03 | Preços negativos | 0 |
| D04 | Quantidade ou unidade inválida | 0 |
| D05 | Etapa e datas efetivas | 0 |
| D06 | Cronologia | 0 |
| D07 | Autorização | 0 |
| D08 | Equipes vazias | 0 |
| D09 | OS sem serviço válido | 0 |
| D10 | Finalizadas sem serviço válido | 0 |
| D11 | Composição divergente | 0 |


D11 compara cada classe da visão com subtotais recalculados por consultas correlacionadas em todas as ordens. A diferença zero por ordem impede que erros de sinal oposto se compensem no consolidado.

## Reconciliação financeira

A população é a mesma nos dois lados da conferência FIN. Entram as 10 ordens CONCLUIDA e as 24 ENTREGUE. A conferência empilha os itens com UNION ALL e compara a soma com a visão, que agrega os dois conjuntos separadamente antes da junção. Não há pagamentos ou notas fiscais na base.

| Indicador | Resultado |
| :--- | ---: |
| Mão de obra executada | R$ 11.205,00 |
| Peças utilizadas | R$ 8.247,28 |
| Descontos | Não aplicável |
| Valor consolidado das 34 ordens | R$ 19.452,28 |
| Divergência | **R$ 0,00** |

A OS 1 tem duas atividades de R$ 150,00 e R$ 100,00, dois litros de óleo a R$ 80,00 e um filtro de R$ 40,00. A visão retornou R$ 250,00 de mão de obra e R$ 200,00 de peças. O controle EXEMPLO combinou deliberadamente os dois serviços com os dois materiais, formando quatro pares e repetindo cada subtotal duas vezes. Essa consulta incorreta produziu R$ 900,00. O valor correto é **R$ 450,00**. O erro demonstrado pertence à forma de junção, sem inconsistência nos registros.

## Resultados das consultas

O [script 03](../sql/03_consultas.sql) identifica pergunta, objetivo, técnica e grão. As contagens de saída não devem ser somadas como medidas de negócio.

| ID | Pergunta | Linhas retornadas |
| :--- | :--- | :--- |
| Q01 | Quais clientes estão cadastrados? | 20 |
| Q02 | Quais veículos cada cliente apresentou? | 50 |
| Q03 | Quem apresentou mais de um veículo? | 18 |
| Q04 | Quais veículos nunca receberam atendimento? | 2 |
| Q05 | Quantas ordens foram abertas por cliente? | 20 |
| Q06 | Qual é o histórico de cada veículo? | 50 |
| Q07 | Quais ordens estão abertas em avaliação ou aguardando autorização? | 6 |
| Q08 | Como as ordens se distribuem por situação? | 7 |
| Q09 | Quais serviços foram mais executados? | 18 |
| Q10 | Quais serviços nunca foram executados em OS finalizadas? | 2 |
| Q11 | Quais peças foram mais utilizadas? | 28 |
| Q12 | Quais peças nunca foram utilizadas em OS finalizadas? | 2 |
| Q13 | Quais serviços e peças compõem cada ordem? | 220 |
| Q14 | Qual é o valor total de cada OS? | 50 |
| Q15 | Como se divide o valor da OS? | 50 |
| Q16 | Qual é o valor dos trabalhos concluídos por mês? | 4 |
| Q17 | Qual é o ticket médio concluído? | 1 |
| Q18 | Quem acumula maior valor em atendimentos concluídos? | 18 |
| Q19 | Qual a participação de mão de obra e materiais nas conclusões? | 1 |
| Q20 | Quantas ordens foram atribuídas e concluídas por equipe? | 4 |
| Q21 | Quanto tempo leva a conclusão? | 1 |
| Q22 | Quais ordens foram concluídas com atraso? | 8 |
| Q23 | Qual percentual foi concluído no prazo? | 1 |
| Q24 | Qual equipe tem mais atendimentos finalizados? | 1 |
| Q25 | Como evoluem quantidade e valor mensais? | 4 |


| Mês da conclusão técnica | Ordens | Valor das ordens |
| :--- | ---: | ---: |
| Janeiro de 2026 | 10 | R$ 5.433,76 |
| Fevereiro de 2026 | 9 | R$ 5.376,76 |
| Março de 2026 | 10 | R$ 5.822,26 |
| Abril de 2026 | 5 | R$ 2.819,50 |
| **Total** | **34** | **R$ 19.452,28** |

- Q04 encontrou os veículos 29 e 30 sem visita. Q06 registrou a placa ZZZ0001 com o cliente 1 na OS 1 e com o cliente 5 na OS 29.
- Q09 apontou seis execuções de troca de amortecedor em três ordens. Q10 identificou alinhamento e balanceamento sem execução finalizada. Q12 encontrou lâmpada e retrovisor sem utilização finalizada.
- Q17 retornou ticket médio de R$ 572,13, mínimo de R$ 145,00 e máximo de R$ 1.320,00. Q18 apontou o cliente 8 com R$ 3.323,00 em três visitas concluídas. Q19 apurou 57,60% de mão de obra e 42,40% de materiais.
- Q21 apurou média de 31,29 horas da emissão à conclusão e 28,29 horas do início ao término. Q23 contou 26 ordens no prazo e oito atrasadas, com 76,47% de pontualidade. A equipe Âmbar liderou com 14 finalizações em 20 atribuições.

## Planos de execução

| Consulta | Linhas do plano | Acessos | Chaves observadas |
| :--- | ---: | :--- | :--- |
| Q03 | 2 | ALL, eq_ref | PRIMARY |
| Q09 | 3 | ALL, eq_ref, ref | PRIMARY, fk_item_servico_servico |
| Q14 | 6 | eq_ref, index, ref | PRIMARY e chave automática do resultado derivado |
| Q18 | 7 | ALL, eq_ref, index, ref | PRIMARY e chave automática do resultado derivado |
| Q24 | 3 | ALL, eq_ref | PRIMARY |
| Q25 | 7 | ALL, eq_ref, index, range, ref | PRIMARY, chave automática e ix_ordem_servico_situacao_concluido_em |

O intervalo em Q25 aproveitou o índice de situação e conclusão. Q14 e Q18 usam resultados derivados para evitar multiplicar os itens. Leitura completa de conjuntos pequenos em consultas agregadas não basta para recomendar mais índices. EXPLAIN fornece planos, sem medir latência em produção. Não foram feitos testes de concorrência ou de carga.

## Critérios de aceite

| Critério | Classificação | Evidência |
| :--- | :--- | :--- |
| Pasta no destino autorizado | Aprovado | Caminho validado na formação, sem links indiretos |
| Conceitual anterior analisado | Aprovado | Diagrama, requisitos, dicionário e regras RN01 a RN19 da oficina |
| Regras originais preservadas | Aprovado | 19 códigos em regras_de_negocio.md com controles e dependências da aplicação |
| Mapeamento documentado | Aprovado | Matriz em mapeamento_conceitual_logico.md, R01 a R08 |
| Modelo lógico desenvolvido | Aprovado | 11 tabelas e uma visão, em Mermaid e SVG |
| Granularidades documentadas | Aprovado | Grão de cada tabela no dicionário e de cada pergunta no script 03 |
| Banco implementado | Aprovado | MySQL 8.0.46 isolado, schema oficina_mecanica |
| Criação completa | Aprovado | Script 01 executado em bases vazias após correção de delimitador |
| Persistência desenvolvida | Aprovado | Script 02, COMMIT e 407 linhas de demonstração |
| PKs e FKs corretas | Aprovado | 11 PKs e 10 FKs confrontadas com INFORMATION_SCHEMA |
| Constraints de integridade | Aprovado | 2 UNIQUE e 24 CHECK, com rejeições verificadas |
| N:M resolvidos | Aprovado | equipe_mecanico, item_servico e item_peca com PKs compostas |
| Normalização documentada | Aprovado | Dependências, chaves, decomposição e hipóteses de BCNF em normalizacao.md |
| Histórico de preços preservado | Aprovado | T35–T38 e T43, reajuste de mão de obra e material |
| Consultas desenvolvidas | Aprovado | Q01 a Q25, 586 linhas de resultado somadas |
| Recursos SQL obrigatórios | Aprovado | SELECT em Q01, WHERE em Q04, ORDER BY em Q02, JOIN, GROUP BY e HAVING em Q03 |
| Atributos derivados | Aprovado | Q13 a Q15, Q19, Q21 a Q23 e Q25 |
| Perguntas respondidas | Aprovado | Comentários do script 03 e resultados por pergunta neste documento |
| Testes de integridade | Aprovado | T01 a T48 em integridade.sql e dois ensaios da rotina de abertura |
| Reconciliação validada | Aprovado | D11, FIN e EXEMPLO com ordens e valores conferidos |
| Diagramas consistentes | Aprovado | Colunas e vínculos conferidos com o DDL, catálogo e revisão visual do SVG |
| Dicionário completo | Aprovado | 44 colunas físicas, grupos de chaves, tipos, nulabilidade e visão |
| README profissional | Aprovado | Título, índice, diagrama incorporado, execução, exemplos e autor |
| Projetos anteriores preservados | Aprovado | A impressão SHA-256 combinada de 48 arquivos coincide com o levantamento inicial |
| Preparação para publicação | Aprovado | Estrutura final e referências locais conferidas, sem dados da instância temporária |


O aceite é da entrega acadêmica local. Os mínimos de participação da equipe e da OS dependem do fluxo de escrita e dos controles D08 e D09. A autenticação do decisor depende da aplicação. O SVG foi inspecionado visualmente e o Mermaid conferido estruturalmente. Não houve publicação, importação pelo Workbench nem visualização no GitHub.
