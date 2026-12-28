# Rastreabilidade de ponta a ponta

A [matriz inicial](01-escopo-e-requisitos.md) fixa classificação e aceite. Cada RN aponta para a seção de mesmo código em [regras](02-regras-de-negocio.md). Os nomes abaixo identificam tabelas do [dicionário](03-dicionario-de-dados.md) e do [DBML](../models/logical/ecommerce-logico.dbml). R remete aos vínculos da [matriz](04-matriz-de-relacionamentos.md), e C aos [cenários](../validation/cenarios-de-teste.md). Uma restrição local não cria uma aresta.

| Regra | Origem | Objetivo | Entidades | Vínculos | Evidência de aceite prevista |
|---|---|---|---|---|---|
| RN001 | 5.4 | Cada conta é exatamente PF ou PJ | cliente, pessoa_fisica, pessoa_juridica | R01, R02 | C01, C02, C03, C04, C05 |
| RN002 | 5.4 | Cadastrar várias formas por cliente | cliente, forma_pagamento | R03 | C06 |
| RN003 | 5.4 | Excluir códigos de segurança | forma_pagamento | Restrição local | C07 |
| RN004 | 5.4 | Manter situação e rastreio | pedido, entrega | R05 | C19, C20, C24 |
| RN005 | 5.1–5.3 | Vincular compras ao titular | cliente, pedido | R04 | C09 |
| RN006 | 5.3 | Registrar produtos e quantidades compradas | pedido, item_pedido, oferta, produto | R09, R10, R12 | C10 |
| RN007 | 5.3 | Controlar quantidade por localização | produto, saldo, estoque | R13, R14 | C11 |
| RN008 | 5.3 | Relacionar fornecedores e catálogo | fornecedor, fornecimento, produto | R15, R16 | C12 |
| RN009 | 5.1–5.3 | Preservar parceiros e quantidade à venda | vendedor, oferta, produto | R11, R12 | C13 |
| RN010 | 5.1–5.2 | Fixar frete e destino na compra | cliente, pedido | R04 | C14 |
| RN011 | 5.1 | Cancelar antes do envio e guardar prazo para devolução | pedido, entrega | R05 | C15, C22 |
| RN012 | Briefing §10 | Exigir item e congelar preço unitário | pedido, item_pedido, oferta | R09, R10 | C16, C17 |
| RN013 | Briefing §7 | Usar referência tokenizada de cartão, excluir número integral | forma_pagamento | Restrição local | C08 |
| RN014 | Briefing §7 | Separar parcela alocada e eventos financeiros | forma_pagamento, pagamento, pedido, transacao | R06, R07, R08 | C18, C23, C25, C26 |
| RN015 | Briefing §8 | Admitir remessas independentes | pedido, entrega | R05 | C19 |
| RN016 | Lacuna §5.3 | Compartilhar saldo físico entre ofertas | produto, saldo, oferta | R12, R14 | C21 |
| RN017 | Lacuna §5.1 | Contar prazo por remessa recebida | pedido, entrega | R05 | C22 |
