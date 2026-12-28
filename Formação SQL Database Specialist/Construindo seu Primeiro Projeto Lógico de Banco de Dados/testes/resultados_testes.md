# Resultado da validação

## Ambiente e escopo

Execução local no MySQL Community Server 8.0.46 para Windows, com cliente mysql da mesma instalação. A instância de testes usou diretório de dados novo dentro do desafio, canal nomeado local e TCP desativado. Nenhuma conexão aos bancos preexistentes. Os dois schemas foram criados, carregados com COMMIT, encerrados e reabertos para consulta.

| Indicador | Original | Refinado |
| :--- | ---: | ---: |
| Tabelas e PKs | 10 | 14 |
| Colunas | 37 | 64 |
| FKs | 9 | 14 |
| UNIQUE além da PK | 5 | 8 |
| CHECK | 12 | 25 |
| Linhas persistidas | 250 | 354 |
| Consultas de negócio | 4 | 16 |
| Casos de integridade executados | 13 | 34 |
| Aprovados | 13 | 34 |
| Reprovados | 0 | 0 |
| Não executados na bateria | 0 | 0 |

Foram 47 casos, incluindo inserções aceitas e rejeições esperadas. A contagem exclui as 20 consultas, quatro diagnósticos complementares e seis planos de execução. Os testes usam procedimentos de curta duração, identificam MYSQL_ERRNO e executam ROLLBACK após cada caso. CHECKSUM TABLE retornou os mesmos resultados antes e depois nas 24 tabelas. O contador de AUTO_INCREMENT pode avançar mesmo com rollback. Os scripts não dependem da próxima sequência.

## Como ler os resultados

O prefixo O indica original e R indica refinado. A numeração dos testes é própria e independe da numeração das consultas. O código zero indica instrução aceita com a quantidade de linhas esperada. As rejeições verificam os códigos 1048 para nulo proibido, 1062 para duplicação, 1451 e 1452 para integridade referencial, 1644 para erro sinalizado por gatilho e 3819 para CHECK violado.

| Teste | Caso | Esperado | Observado | Resultado |
| :--- | :--- | :--- | :--- | :--- |
| O01 | PF válida | 0 | 0 | Aprovado |
| O02 | CPF repetido | 1062 | 1062 | Aprovado |
| O03 | Formato inválido de CPF | 3819 | 3819 | Aprovado |
| O04 | Pedido sem cliente | 1452 | 1452 | Aprovado |
| O05 | Produto ausente | 1452 | 1452 | Aprovado |
| O06 | Quantidade zero | 3819 | 3819 | Aprovado |
| O07 | Quantidade negativa | 3819 | 3819 | Aprovado |
| O08 | Preço de linha negativo | 3819 | 3819 | Aprovado |
| O09 | Estoque negativo | 3819 | 3819 | Aprovado |
| O10 | Preço de catálogo negativo | 3819 | 3819 | Aprovado |
| O11 | Bloqueio de exclusão do comprador | 1451 | 1451 | Aprovado |
| O12 | Preservação de preço contratado | 1644 | 1644 | Aprovado |
| O13 | Frete negativo | 3819 | 3819 | Aprovado |
| R01 | PF válida | 0 | 0 | Aprovado |
| R02 | CPF repetido | 1062 | 1062 | Aprovado |
| R03 | Formato inválido de CPF | 3819 | 3819 | Aprovado |
| R04 | Pedido sem cliente | 1452 | 1452 | Aprovado |
| R05 | Produto ausente | 1452 | 1452 | Aprovado |
| R06 | Quantidade zero | 3819 | 3819 | Aprovado |
| R07 | Quantidade negativa | 3819 | 3819 | Aprovado |
| R08 | Preço de linha negativo | 3819 | 3819 | Aprovado |
| R09 | Estoque negativo | 3819 | 3819 | Aprovado |
| R10 | Preço de catálogo negativo | 3819 | 3819 | Aprovado |
| R11 | Bloqueio de exclusão do comprador | 1451 | 1451 | Aprovado |
| R12 | Preservação de preço contratado | 1644 | 1644 | Aprovado |
| R13 | Frete negativo | 3819 | 3819 | Aprovado |
| R14 | PJ válida | 0 | 0 | Aprovado |
| R15 | CNPJ duplicado | 1062 | 1062 | Aprovado |
| R16 | PF e PJ na mesma conta | 3819 | 3819 | Aprovado |
| R17 | Sem classificação | 1048 | 1048 | Aprovado |
| R18 | PF sem documento | 3819 | 3819 | Aprovado |
| R19 | PJ com documento malformado | 3819 | 3819 | Aprovado |
| R20 | Discriminador inválido | 3819 | 3819 | Aprovado |
| R21 | Duas novas opções do cliente 15 | 0 | 0 | Aprovado |
| R22 | Cartão sem token | 3819 | 3819 | Aprovado |
| R23 | Forma 2 não pertence ao cliente 6 | 1452 | 1452 | Aprovado |
| R24 | Troca indevida de titular no pagamento | 1452 | 1452 | Aprovado |
| R25 | Pagamento negativo | 3819 | 3819 | Aprovado |
| R26 | Segundo pagamento para o mesmo pedido | 1062 | 1062 | Aprovado |
| R27 | Proteção do pagamento | 1644 | 1644 | Aprovado |
| R28 | Pedido inexistente | 1452 | 1452 | Aprovado |
| R29 | Rastreio duplicado | 1062 | 1062 | Aprovado |
| R30 | Estado logístico inválido | 3819 | 3819 | Aprovado |
| R31 | Recebimento anterior ao envio | 3819 | 3819 | Aprovado |
| R32 | Enviado sem rastreio | 3819 | 3819 | Aprovado |
| R33 | Nova remessa em preparação | 0 | 0 | Aprovado |
| R34 | Entrega completa válida | 0 | 0 | Aprovado |


## Reconciliação das cargas

| Tabela | Original | Refinado |
| :--- | :--- | :--- |
| cliente | 15 | 15 |
| estoque | 4 | 4 |
| fornecedor | 8 | 8 |
| pedido | 30 | 30 |
| produto | 20 | 20 |
| produto_estoque | 40 | 40 |
| produto_fornecedor | 27 | 27 |
| produto_pedido | 60 | — |
| produto_vendedor | 40 | — |
| vendedor | 6 | 6 |
| entrega | — | 26 |
| forma_pagamento | — | 20 |
| item_pedido | — | 60 |
| oferta | — | 40 |
| pagamento | — | 30 |
| transacao | — | 28 |


Os controles adicionais retornaram zero desvios em pedidos sem itens nos dois schemas, divergência financeira no refinado e inconsistência logística no refinado. A comparação linha a linha da carga com os registros consultados também coincidiu. SHOW TABLES, SHOW CREATE TABLE cliente, DESCRIBE pedido e INFORMATION_SCHEMA foram usados para verificar a implantação. A conferência comparou tipos, nulabilidade, autoincrementos, chaves, ordem das colunas e referências compostas.

## Consultas de negócio

| Consulta | Pergunta | Linhas retornadas |
| :--- | :--- | :--- |
| O01 | Quantos pedidos foram feitos por cada cliente? | 15 |
| O02 | Algum vendedor também é fornecedor? | 2 |
| O03 | Qual é a relação entre produtos, fornecedores e estoques? | 40 |
| O04 | Quais são os nomes dos fornecedores e dos produtos fornecidos? | 27 |
| R01 | Quantos pedidos cada cliente realizou? | 15 |
| R02 | Quais vendedores também fornecem? | 2 |
| R03 | Como se distribuem fornecedores e saldos por produto? | 20 |
| R04 | Quais produtos cada fornecedor disponibiliza? | 8 |
| R05 | Quem fez mais de dois pedidos? | 4 |
| R06 | Quais produtos lideram em unidades e em frequência? | 18 |
| R07 | Qual é o total de cada pedido? | 30 |
| R08 | Qual é o ticket médio por tipo de cliente? | 2 |
| R09 | Quais produtos nunca foram vendidos? | 2 |
| R10 | Quais produtos têm menos de dez unidades? | 5 |
| R11 | Quantos pedidos há por estado comercial? | 4 |
| R12 | Quem tem várias formas cadastradas? | 5 |
| R13 | Qual é a distribuição dos pagamentos liquidados? | 4 |
| R14 | Quais entregas chegaram tarde ou continuam vencidas? | 12 |
| R15 | Qual é o valor das compras por mês? | 3 |
| R16 | Quem anuncia a maior variedade de produtos? | 6 |


- O01 e R01 retornaram todos os clientes, inclusive os dois sem pedido. O02 e R02 encontraram duas empresas em ambos os papéis. O03 trouxe 40 posições. R03 consolidou 20 produtos. O04 retornou 27 pares e R04 agrupou esses vínculos por oito fornecedores.
- O refinado contém 10 PF e 5 PJ. R05 encontrou quatro clientes com mais de dois pedidos. R09 retornou os SKUs 19 e 20. R10 incluiu o saldo zero do SKU 20. R12 encontrou cinco carteiras com mais de uma opção.
- R07 calculou R$ 208,00 para a primeira compra. R08 encontrou 17 pedidos PF com ticket de R$ 364,47 e sete PJ com ticket de R$ 333,14. R11 mostrou 15 concluídos, nove confirmados, três abertos e três cancelados.
- R13 totalizou R$ 8.528,00 em 24 pagamentos liquidados. R15 retornou R$ 3.386,00 em janeiro, R$ 3.903,00 em fevereiro e R$ 1.239,00 em março de 2026. As somas coincidem. R14 encontrou 12 remessas em atraso no recorte, incluindo atrasos já realizados.

## Planos de execução

EXPLAIN foi executado sem ANALYZE. Os tipos abaixo resumem o acesso observado, incluindo resultados intermediários.

| Consulta | Linhas do plano | Acessos observados |
| :--- | ---: | :--- |
| O03 | 6 | ALL, ref, eq_ref |
| R03 | 5 | index, ref |
| R06 | 4 | ALL, ref, eq_ref |
| R08 | 4 | ALL, eq_ref, ref |
| R13 | 2 | ALL, eq_ref |
| R15 | 3 | ALL, ref |

As consultas agregam boa parte da base. Uma leitura completa em tabelas pequenas pode ser adequada. O uso de ref e eq_ref mostra buscas por chaves nas junções. O número de linhas do plano não mede tempo nem quantidade de registros lidos. Não houve ensaio de concorrência ou aferição em volume de produção.

## Critérios de aceite

| Critério | Situação | Evidência |
| :--- | :--- | :--- |
| Pasta criada no destino solicitado | Aprovado | Estrutura local conferida |
| Modelo lógico original | Aprovado | 10 tabelas em modelagem/original/modelo_logico.md |
| Modelo lógico refinado | Aprovado | 14 tabelas em modelagem/refinado/modelo_logico.md |
| Dois bancos independentes | Aprovado | ecommerce_original e ecommerce_refinado executados na mesma instância de teste |
| Scripts de criação | Aprovado | Dois arquivos 01_criacao_schema.sql executados |
| Persistência fictícia | Aprovado | Dois arquivos 02_insercao_dados.sql, 250 e 354 registros |
| Chaves primárias e estrangeiras | Aprovado | 24 PKs e 23 FKs verificadas no catálogo |
| Associações N:M | Aprovado | Quatro associações por modelo, com pares e trio no item refinado |
| Exclusividade PF e PJ | Aprovado | R01–R03 e R14–R20 dos testes de integridade |
| Múltiplas formas | Aprovado | R21–R24 dos testes e R12 das consultas |
| Status e rastreamento | Aprovado | R28–R34 dos testes e R14 das consultas |
| SELECT, WHERE, ORDER BY, GROUP BY, HAVING e JOIN | Aprovado | Scripts 03 executados. R05 combina junção, agrupamento, ordenação e HAVING. R06 filtra vendas |
| Atributos derivados | Aprovado | R07 calcula mercadorias e total com frete |
| Quatro perguntas da DIO | Aprovado | O01–O04 e R01–R04 das consultas |
| Consultas complementares | Aprovado | R05–R16 executadas |
| Diagramas consistentes | Aprovado | Mermaid e SVG confrontados com metadados |
| Dicionário de dados | Aprovado | 101 colunas documentadas, inclusive nulabilidade e restrições |
| Normalização | Aprovado | Dependências e limites discutidos em docs/normalizacao.md |
| Testes de integridade | Aprovado | 47 casos com resultado esperado e observado iguais |
| README compatível com GitHub | Aprovado | Estrutura Markdown, âncoras, imagens SVG e caminhos relativos conferidos localmente |
| Preservação de projetos anteriores | Aprovado | Comparação de caminhos, conteúdo e datas dos arquivos da formação |


A classificação refere-se aos artefatos e ao ambiente descrito. Não executado — renderização pelo GitHub, execução em outras versões do MySQL e importação pelo Workbench. Não aplicável — publicação remota e entrega de arquivo nativo obrigatório do Workbench, fora do escopo autorizado. Os testes de integridade não implementam reserva de saldo, processamento bancário ou transições automáticas de pedidos.
