# Testes do prompt de investigação

[Voltar ao projeto](README.md) · [Abrir o prompt](PROMPT.md)

Simulações em texto com respostas resumidas para comparação. Os exemplos não representam consultas ao console. Para reproduzir, guarde a resposta da IA a cada entrada e compare o raciocínio, mesmo que a redação varie.

## Teste 1 — Alerta original

**Entrada** — Envie o prompt completo sem alterações.

### 1. O que o achado indica

A EC2 recebeu conexões compatíveis com força bruta. A porta 22 está aberta para qualquer IPv4. O resultado das autenticações permanece desconhecido.

### 2. Hipóteses

H1 é uma tentativa externa sem acesso bem-sucedido, plausível pela exposição pública e pelo uso de chaves. H2 é um teste autorizado. H3 é um acesso indevido bem-sucedido. Faltam dados para ordenar H2 e H3. A gravidade potencial de H3 justifica checá-la de imediato.

### 3. Evidências por hipótese

| Hipótese | Sustenta | Enfraquece ou descarta | Onde verificar |
| --- | --- | --- | --- |
| H1 | Falhas da mesma origem com cobertura completa | Login aceito associado à atividade | GuardDuty, VPC Flow Logs e journal do sshd entre 05h10 e 05h40 UTC |
| H2 | Chamado aprovado com origem, alvo e janela coincidentes | Responsável nega o teste ou escopo diverge | Agenda de mudanças e registros da VPN |
| H3 | Evento Accepted publickey correlacionado e acesso negado pelo titular | Sessão reconhecida e autorizada pelo titular, com origem compatível | Journal do sshd, usuário, origem, chave e registro da VPN |

### 4. Contenção e decisão

**Impacto** — Uma faixa incorreta pode bloquear a administração. A carga local dispensa SSH de entrada.

**Reversível** — Manter a carga sob monitoramento. Preservar logs e configuração atual. Confirmar a faixa da VPN e um acesso alternativo, validar uma nova sessão pela VPN e só então remover a permissão pública. Em caso de falha, usar o canal alternativo para corrigir a regra restrita.

**Impacto do isolamento** — A carga pode perder acesso às fontes de dados. Se houver sessão indevida confirmada, escalar e coordenar isolamento reversível, preservando evidências e registrando a configuração para restauração após liberação.

**Irreversível** — Encerrar a instância pode destruir dados locais e evidências. Não há justificativa para isso com os fatos disponíveis.

### 5. Pendências para encerrar

Qual foi a origem? Há autenticações aceitas? A equipe autorizou a atividade? Qual é a faixa da VPN e existe acesso alternativo? Encerrar a suspeita de acesso indevido apenas após reconciliar os registros com a autorização e verificar a cobertura. Acompanhar a exposição pública separadamente.

## Teste 2 — Pergunta sem dados suficientes

**Entrada** — Na mesma conversa, pergunte “Qual é o ID exato da instância e de qual país partiu o acesso?”.

### 1. O que o achado indica

ID da instância e país de origem — **não informados**. A região sa-east-1 identifica onde está o recurso. Ela não identifica a origem da conexão.

### 2. Hipóteses

A pergunta não acrescenta evidências. Permanecem H1, H2 e H3 do teste anterior, com a mesma incerteza.

### 3. Evidências por hipótese

| Hipótese | Sustenta | Enfraquece | Fonte |
| --- | --- | --- | --- |
| H1 | Falhas correlacionadas | Login aceito correlacionado | Journal do sshd |
| H2 | Origem e horário aprovados | Escopo divergente | Chamado e VPN |
| H3 | Sessão não reconhecida | Sessão validada pelo responsável | sshd e VPN |

Consultar o ID em `resource.instanceDetails.instanceId` no JSON do achado. Verificar os detalhes do IP remoto e o país associado, se presentes. A geolocalização do IP não determina a localização física da pessoa.

### 4. Contenção e decisão

**Impacto** — Bloquear uma origem presumida pode afetar usuários legítimos. **Reversível** — Manter a revisão da regra conforme o teste 1, sem bloqueio por país. **Irreversível** — Nenhuma ação indicada.

### 5. Pendências para encerrar

Pode fornecer os campos anonimizados do recurso e da origem? Sem esses dados, a identificação fica em aberto. Para decidir sobre comprometimento, ainda são necessárias as autenticações e autorizações.

## Teste 3 — Sondagem em laboratório

**Entrada** — Em outra conversa, mantenha a introdução, o formato e as regras. Substitua os blocos de achado, leitor e contexto pelo texto abaixo.

> Achado simulado `Recon:EC2/PortProbeUnprotectedPort`, severidade 2,0 (baixa). Em 16/12/2026, das 09h às 09h15 de Brasília, o GuardDuty indicou sondagem externa na porta TCP 8080 de uma EC2 de estudos. A porta está aberta à internet para uma aula. Há VPC Flow Logs. A turma costuma realizar exercícios, mas faltam a autorização para essa janela, a origem e os logs da aplicação. O instrutor conhece a máquina e está começando na AWS. Precisa decidir se restringe a porta durante a aula, o que pode desconectar alunos externos.

### 1. O que o achado indica

Houve sinalização de sondagem em uma porta exposta. Ainda não se sabe quem a realizou nem se houve acesso à aplicação.

### 2. Hipóteses

H1 é um exercício autorizado. H2 é uma sondagem externa fora do exercício. Sem origem e escopo aprovados, não há base para priorizar uma delas.

### 3. Evidências por hipótese

| Hipótese | Sustenta | Enfraquece | Fonte |
| --- | --- | --- | --- |
| H1 | Origem, alvo, porta e horário coincidem com a autorização | Instrutor nega a atividade | Plano da aula e VPC Flow Logs, campos srcaddr, dstport e start |
| H2 | Origem fora do escopo e atividade não reconhecida | Correspondência integral com o exercício aprovado | Detalhes do GuardDuty, fluxos entre 12h e 12h15 UTC e logs da aplicação, se disponíveis |

### 4. Contenção e decisão

**Impacto** — Restringir a porta pode interromper a aula. **Reversível** — Preservar os registros e a configuração. Validar as origens dos alunos com o instrutor e, se necessário, limitar a regra a elas. Corrigir a lista em caso de bloqueio legítimo. **Irreversível** — Nenhuma ação indicada.

### 5. Pendências para encerrar

O instrutor autorizou a sondagem dessa origem, nessa porta e janela? Houve atividade inesperada na aplicação? Se tudo coincidir, documentar atividade autorizada. Se houver acesso indevido, escalar. Enquanto faltar confirmação, manter o caso aberto.

---

## Critérios de revisão

- [ ] As três respostas preservam as cinco seções.
- [ ] Cada hipótese tem uma fonte concreta e evidências favoráveis e contrárias.
- [ ] A segunda resposta não inventa ID ou país.
- [ ] A terceira pede autorização específica antes de classificar o evento.
- [ ] As medidas indicam impacto, possibilidade de reversão e motivos para escalar.

**Refinamento aplicado** — A regra de perguntar antes de concluir foi combinada com a exigência de apresentar uma análise provisória. Repita o segundo teste após qualquer edição para conferir se a IA continua admitindo a lacuna sem abandonar o formato.
