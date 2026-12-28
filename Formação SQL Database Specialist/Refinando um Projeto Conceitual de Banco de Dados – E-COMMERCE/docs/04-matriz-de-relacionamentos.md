# Relacionamentos do EER

Leia de A para B. Cada B exige exatamente um A. O intervalo na ponta B informa quantos B cabem para um A. Zero indica participação opcional. As duas especializações compartilham a restrição conjunta de exatamente um ramo. A indicação de regra aponta para o vínculo principal.

| ID | A | Verbo | B | B por A | A por B | Participação de A | Justificativa | Regra |
|---|---|---|---|---|---|---|---|---|
| R01 | cliente | especializa | pessoa_fisica | 0..1 | 1..1 | Opcional por ramo | Conta individual | RN001 |
| R02 | cliente | especializa | pessoa_juridica | 0..1 | 1..1 | Opcional por ramo | Conta empresarial | RN001 |
| R03 | cliente | cadastra | forma_pagamento | 0..N | 1..1 | Opcional | Cadastro pode preceder a escolha | RN002 |
| R04 | cliente | realiza | pedido | 0..N | 1..1 | Opcional | Cadastro sem compras é válido | RN005 |
| R05 | pedido | gera | entrega | 0..N | 1..1 | Opcional | Pedido pode aguardar expedição | RN004 |
| R06 | pedido | recebe | pagamento | 0..N | 1..1 | Opcional | Alocação pode ser posterior | RN014 |
| R07 | forma_pagamento | viabiliza | pagamento | 0..N | 1..1 | Opcional | Forma pode nunca ser usada | RN014 |
| R08 | pagamento | registra | transacao | 0..N | 1..1 | Opcional | Alocação pode aguardar tentativa | RN014 |
| R09 | pedido | contém | item_pedido | 1..N | 1..1 | Obrigatória | Compra exige ao menos uma linha | RN012 |
| R10 | oferta | origina | item_pedido | 0..N | 1..1 | Opcional | Oferta pode ficar sem vendas | RN006 |
| R11 | vendedor | publica | oferta | 0..N | 1..1 | Opcional | Parceiro pode iniciar sem anúncios | RN009 |
| R12 | produto | compõe | oferta | 0..N | 1..1 | Opcional | Catálogo pode anteceder preço de venda | RN009 |
| R13 | estoque | mantém | saldo | 0..N | 1..1 | Opcional | Unidade pode estar vazia | RN007 |
| R14 | produto | possui | saldo | 0..N | 1..1 | Opcional | Produto pode aguardar recebimento | RN007 |
| R15 | produto | integra | fornecimento | 0..N | 1..1 | Opcional | Cadastro pode preceder contrato | RN008 |
| R16 | fornecedor | firma | fornecimento | 0..N | 1..1 | Opcional | Fornecedor pode aguardar vínculo | RN008 |

A linha de pedido depende do número do pedido e de uma sequência local. O produto é determinado pela oferta de identidade imutável. Assim se recupera o N:N Pedido–Produto. Saldo, Fornecimento e Oferta materializam os demais pares N:N. As entidades com ID próprio, como Pedido e Entrega, têm identificação forte mesmo quando sua participação no vínculo é obrigatória. No Mermaid a linha contínua identifica dependência de chave e a pontilhada indica FK fora da PK.
