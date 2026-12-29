# Dicionário de dados

Cada seção identifica uma tabela e seu grão. PK indica chave primária, FK indica referência obrigatória à coluna homônima do pai e UK indica unicidade. Os sufixos CHECK correspondem aos nomes ck_tabela_sufixo. Os horários usam o fuso civil da oficina em São Paulo. O travessão em padrão indica que o chamador precisa fornecer um valor. Todas as FKs usam RESTRICT para exclusão e atualização de chaves.

## cliente

Grão de um solicitante.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_cliente | INT | Não | PK | — | AUTO_INCREMENT | Identidade estável do solicitante |
| nome | VARCHAR(120) | Não | — | nome | — | Nome de atendimento, admite homônimos |

- PK em `id_cliente`
- **nome** — `CHAR_LENGTH(TRIM(nome)) > 0`

## veiculo

Grão de um veículo.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_veiculo | INT | Não | PK | — | AUTO_INCREMENT | Identidade do veículo entre visitas |
| placa | VARCHAR(7) | Não | UK | placa | — | Placa atual em formato canônico |
| modelo | VARCHAR(80) | Não | — | modelo | — | Modelo do veículo |

- PK em `id_veiculo`
- UNIQUE em `placa`
- **modelo** — `CHAR_LENGTH(TRIM(modelo)) > 0`
- **placa** — `CHAR_LENGTH(placa) = 7 AND REGEXP_LIKE(placa, '^[A-Z]{3}[0-9][A-Z0-9][0-9]{2}$', 'c')`

## mecanico

Grão de um profissional.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_mecanico | INT | Não | PK | — | AUTO_INCREMENT | Código do mecânico |
| nome | VARCHAR(120) | Não | — | nome | — | Nome do profissional |
| endereco | VARCHAR(180) | Não | — | endereco | — | Linha postal de cadastro |
| especialidade | VARCHAR(60) | Não | — | especialidade | — | Especialidade principal |

- PK em `id_mecanico`
- **nome** — `CHAR_LENGTH(TRIM(nome)) > 0`
- **endereco** — `CHAR_LENGTH(TRIM(endereco)) > 0`
- **especialidade** — `CHAR_LENGTH(TRIM(especialidade)) > 0`

## equipe

Grão de uma equipe.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_equipe | INT | Não | PK | — | AUTO_INCREMENT | Código da equipe |
| nome | VARCHAR(60) | Não | UK | nome | — | Nome operacional único |

- PK em `id_equipe`
- UNIQUE em `nome`
- **nome** — `CHAR_LENGTH(TRIM(nome)) > 0`

## equipe_mecanico

Grão de uma participação atual de um profissional em uma equipe.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_equipe | INT | Não | PK, FK | — | — | Equipe do vínculo |
| id_mecanico | INT | Não | PK, FK | — | — | Profissional integrante |

- PK em `id_equipe, id_mecanico`
- FK em `id_equipe` para `equipe`
- FK em `id_mecanico` para `mecanico`

## referencia_mao_obra

Grão de uma tarifa de trabalho compartilhável.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_referencia | INT | Não | PK | — | AUTO_INCREMENT | Código da tarifa |
| valor | DECIMAL(12,2) | Não | — | valor | — | Preço vigente por execução em reais |

- PK em `id_referencia`
- **valor** — `valor >= 0`

## servico

Grão de uma atividade do catálogo.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_servico | INT | Não | PK | — | AUTO_INCREMENT | Código do serviço |
| descricao | VARCHAR(120) | Não | — | descricao | — | Atividade contratável |
| tipo | VARCHAR(10) | Não | — | tipo | — | Classificação do trabalho |
| id_referencia | INT | Não | FK | — | — | Tarifa vigente para a atividade |

- PK em `id_servico`
- FK em `id_referencia` para `referencia_mao_obra`
- **descricao** — `CHAR_LENGTH(TRIM(descricao)) > 0`
- **tipo** — `tipo IN ('CONSERTO','REVISAO')`

## peca

Grão de um componente do catálogo.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| id_peca | INT | Não | PK | — | AUTO_INCREMENT | Código do material |
| descricao | VARCHAR(120) | Não | — | descricao | — | Identificação do componente |
| unidade | VARCHAR(3) | Não | — | unidade | — | Unidade de consumo |
| preco | DECIMAL(12,2) | Não | — | preco | — | Preço vigente por unidade em reais |

- PK em `id_peca`
- **descricao** — `CHAR_LENGTH(TRIM(descricao)) > 0`
- **unidade** — `unidade IN ('UN','KIT','L')`
- **preco** — `preco >= 0`

## ordem_servico

Grão de uma visita de um veículo com solicitante e equipe determinados.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| numero_os | INT | Não | PK | — | AUTO_INCREMENT | Identificação do atendimento |
| id_cliente | INT | Não | FK | — | — | Solicitante e único decisor permitido |
| id_veiculo | INT | Não | FK | — | — | Veículo atendido |
| id_equipe | INT | Não | FK | — | — | Equipe de avaliação e execução |
| emitida_em | DATETIME | Não | — | prazos, decisao | — | Emissão após triagem |
| conclusao_prevista | DATETIME | Não | — | prazos | — | Prazo técnico |
| entrega_prevista | DATETIME | Não | — | prazos | — | Devolução planejada |
| situacao | VARCHAR(24) | Não | — | situacao, resposta, inicio, conclusao, entrega | 'EM_AVALIACAO' | Etapa atual |
| decisao | VARCHAR(10) | Sim | — | decisao, resposta | NULL | Resultado da resposta única |
| decidido_em | DATETIME | Sim | — | decisao, inicio | NULL | Instante da decisão |
| iniciado_em | DATETIME | Sim | — | inicio, conclusao | NULL | Início técnico |
| concluido_em | DATETIME | Sim | — | conclusao, entrega | NULL | Término efetivo dos trabalhos |
| entregue_em | DATETIME | Sim | — | entrega | NULL | Devolução efetiva |

- PK em `numero_os`
- FK em `id_cliente` para `cliente`
- FK em `id_veiculo` para `veiculo`
- FK em `id_equipe` para `equipe`
- **prazos** — `emitida_em <= conclusao_prevista AND conclusao_prevista <= entrega_prevista`
- **situacao** — `situacao IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO','AUTORIZADA','EM_EXECUCAO','CONCLUIDA','ENTREGUE','CANCELADA')`
- **decisao** — `(decisao IS NULL AND decidido_em IS NULL) OR (decisao IS NOT NULL AND decisao IN ('AUTORIZADA','RECUSADA') AND decidido_em IS NOT NULL AND decidido_em >= emitida_em)`
- **resposta** — `(situacao IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO') AND decisao IS NULL) OR (situacao IN ('AUTORIZADA','EM_EXECUCAO','CONCLUIDA','ENTREGUE') AND decisao IS NOT NULL AND decisao = 'AUTORIZADA') OR situacao = 'CANCELADA'`
- **inicio** — `(situacao IN ('EM_EXECUCAO','CONCLUIDA','ENTREGUE') AND iniciado_em IS NOT NULL AND iniciado_em > decidido_em) OR (situacao NOT IN ('EM_EXECUCAO','CONCLUIDA','ENTREGUE') AND iniciado_em IS NULL)`
- **conclusao** — `(situacao IN ('CONCLUIDA','ENTREGUE') AND concluido_em IS NOT NULL AND concluido_em >= iniciado_em) OR (situacao NOT IN ('CONCLUIDA','ENTREGUE') AND concluido_em IS NULL)`
- **entrega** — `(situacao = 'ENTREGUE' AND entregue_em IS NOT NULL AND entregue_em >= concluido_em) OR (situacao <> 'ENTREGUE' AND entregue_em IS NULL)`

## item_servico

Grão de um par OS e atividade.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| numero_os | INT | Não | PK, FK | — | — | Ordem de origem |
| id_servico | INT | Não | PK, FK | — | — | Código de catálogo |
| quantidade | INT | Não | — | quantidade | — | Quantidade orçada na unidade do catálogo |
| valor_unitario | DECIMAL(12,2) | Não | — | valor | — | Preço aplicado na inclusão, em reais |

- PK em `numero_os, id_servico`
- FK em `numero_os` para `ordem_servico`
- FK em `id_servico` para `servico`
- **quantidade** — `quantidade > 0`
- **valor** — `valor_unitario >= 0`

## item_peca

Grão de um par OS e componente.

| Coluna | Tipo | Aceita nulo | Chave | CHECK | Padrão | Descrição |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| numero_os | INT | Não | PK, FK | — | — | Ordem de origem |
| id_peca | INT | Não | PK, FK | — | — | Código de catálogo |
| quantidade | DECIMAL(10,3) | Não | — | quantidade | — | Quantidade orçada na unidade do catálogo |
| valor_unitario | DECIMAL(12,2) | Não | — | valor | — | Preço aplicado na inclusão, em reais |

- PK em `numero_os, id_peca`
- FK em `numero_os` para `ordem_servico`
- FK em `id_peca` para `peca`
- **quantidade** — `quantidade > 0`
- **valor** — `valor_unitario >= 0`

## vw_valores_os

Uma linha por OS. numero_os identifica o atendimento. valor_servicos e valor_pecas somam os subtotais arredondados por classe. valor_total soma os dois grupos. São valores decimais derivados, com zero para grupos ausentes. Não há PK física nem edição de totais na visão.

As regras entre linhas e os controles de transição constam em [regras de negócio](regras_de_negocio.md).
