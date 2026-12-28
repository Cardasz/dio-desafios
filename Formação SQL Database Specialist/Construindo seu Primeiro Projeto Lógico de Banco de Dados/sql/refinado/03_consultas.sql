USE ecommerce_refinado;
SET NAMES utf8mb4;

-- R01 | Quantos pedidos cada cliente realizou?
-- Objetivo: Comparar PF e PJ, inclusive sem compras.
-- Técnica: Conta todas as ordens e destaca as canceladas sem filtrar a junção.
SELECT c.id_cliente, c.nome, c.tipo, COUNT(p.id_pedido) AS pedidos,
       SUM(CASE WHEN p.status_pedido = 'CANCELADO' THEN 1 ELSE 0 END) AS cancelados
FROM cliente AS c
LEFT JOIN pedido AS p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome, c.tipo
ORDER BY pedidos DESC, c.id_cliente;

-- R02 | Quais vendedores também fornecem?
-- Objetivo: Reconhecer parceiros com dupla atuação.
-- Técnica: O identificador empresarial é a chave de comparação.
SELECT v.id_vendedor, v.razao_social, f.id_fornecedor, f.razao_social AS nome_fornecedor
FROM vendedor AS v
JOIN fornecedor AS f ON v.cnpj = f.cnpj
ORDER BY v.id_vendedor;

-- R03 | Como se distribuem fornecedores e saldos por produto?
-- Objetivo: Confrontar capilaridade e disponibilidade.
-- Técnica: As duas agregações independentes mantêm uma linha por SKU. Saldo ausente continua nulo.
WITH fontes AS (
    SELECT id_produto, COUNT(*) AS fornecedores FROM produto_fornecedor GROUP BY id_produto
), saldos AS (
    SELECT id_produto, COUNT(*) AS locais, SUM(quantidade) AS saldo
    FROM produto_estoque GROUP BY id_produto
)
SELECT p.sku, COALESCE(f.fornecedores, 0) AS fornecedores,
       COALESCE(s.locais, 0) AS locais, s.saldo
FROM produto AS p
LEFT JOIN fontes AS f ON f.id_produto = p.id_produto
LEFT JOIN saldos AS s ON s.id_produto = p.id_produto
ORDER BY p.sku;

-- R04 | Quais produtos cada fornecedor disponibiliza?
-- Objetivo: Comparar a variedade dos fornecedores.
-- Técnica: Lista os nomes por empresa e ordena pelo número de pares.
SELECT f.id_fornecedor, f.razao_social, COUNT(*) AS variedade,
       GROUP_CONCAT(p.descricao ORDER BY p.descricao SEPARATOR ', ') AS produtos
FROM fornecedor AS f
JOIN produto_fornecedor AS pf ON pf.id_fornecedor = f.id_fornecedor
JOIN produto AS p ON p.id_produto = pf.id_produto
GROUP BY f.id_fornecedor, f.razao_social
ORDER BY variedade DESC, f.id_fornecedor;

-- R05 | Quem fez mais de dois pedidos?
-- Objetivo: Identificar recorrência bruta.
-- Técnica: HAVING filtra grupos já contados, sem excluir cancelamentos.
SELECT c.id_cliente, c.nome, COUNT(*) AS pedidos
FROM cliente AS c JOIN pedido AS p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(*) > 2
ORDER BY pedidos DESC, c.id_cliente;

-- R06 | Quais produtos lideram em unidades e em frequência?
-- Objetivo: Distinguir volume de presença em pedidos.
-- Técnica: DENSE_RANK preserva empates. COUNT DISTINCT evita contar vendedores como pedidos.
WITH vendas AS (
    SELECT i.id_produto, SUM(i.quantidade) AS unidades,
           COUNT(DISTINCT i.id_pedido) AS frequencia
    FROM item_pedido AS i JOIN pedido AS p ON p.id_pedido = i.id_pedido
    WHERE p.status_pedido IN ('CONFIRMADO','CONCLUIDO')
    GROUP BY i.id_produto
)
SELECT p.descricao, v.unidades, v.frequencia,
       DENSE_RANK() OVER (ORDER BY v.unidades DESC) AS posicao_volume,
       DENSE_RANK() OVER (ORDER BY v.frequencia DESC) AS posicao_frequencia
FROM vendas AS v JOIN produto AS p ON p.id_produto = v.id_produto
ORDER BY posicao_volume, p.id_produto;

-- R07 | Qual é o total de cada pedido?
-- Objetivo: Conferir mercadorias e frete por compra.
-- Técnica: Somar linhas antes de adicionar o frete uma vez, inclusive em orçamentos cancelados.
WITH totais AS (
    SELECT p.id_pedido, p.id_cliente, p.data_pedido, p.status_pedido,
           SUM(i.quantidade * i.preco_unitario) AS mercadorias, p.frete,
           SUM(i.quantidade * i.preco_unitario) + p.frete AS total
    FROM pedido AS p
    INNER JOIN item_pedido AS i ON i.id_pedido = p.id_pedido
    GROUP BY p.id_pedido, p.id_cliente, p.data_pedido, p.status_pedido, p.frete
)
SELECT id_pedido, status_pedido, mercadorias, frete, total
FROM totais ORDER BY id_pedido;

-- R08 | Qual é o ticket médio por tipo de cliente?
-- Objetivo: Comparar valores das compras válidas.
-- Técnica: A média tem peso de um por pedido e inclui frete.
WITH totais AS (
    SELECT p.id_pedido, p.id_cliente, p.data_pedido, p.status_pedido,
           SUM(i.quantidade * i.preco_unitario) AS mercadorias, p.frete,
           SUM(i.quantidade * i.preco_unitario) + p.frete AS total
    FROM pedido AS p
    INNER JOIN item_pedido AS i ON i.id_pedido = p.id_pedido
    GROUP BY p.id_pedido, p.id_cliente, p.data_pedido, p.status_pedido, p.frete
)
SELECT c.tipo, COUNT(*) AS compras, ROUND(AVG(t.total), 2) AS ticket_medio,
       MIN(t.total) AS menor, MAX(t.total) AS maior
FROM totais AS t JOIN cliente AS c ON c.id_cliente = t.id_cliente
WHERE t.status_pedido IN ('CONFIRMADO','CONCLUIDO')
GROUP BY c.tipo ORDER BY c.tipo;

-- R09 | Quais produtos nunca foram vendidos?
-- Objetivo: Encontrar SKUs sem compra válida.
-- Técnica: NOT EXISTS ignora pedidos abertos e cancelados.
SELECT pr.sku, pr.descricao
FROM produto AS pr
WHERE NOT EXISTS (
    SELECT 1 FROM item_pedido AS i JOIN pedido AS p ON p.id_pedido = i.id_pedido
    WHERE i.id_produto = pr.id_produto AND p.status_pedido IN ('CONFIRMADO','CONCLUIDO')
)
ORDER BY pr.sku;

-- R10 | Quais produtos têm menos de dez unidades?
-- Objetivo: Priorizar reposição.
-- Técnica: O limite incide sobre a soma das localizações com posição conhecida.
SELECT p.sku, p.descricao, SUM(e.quantidade) AS saldo
FROM produto AS p JOIN produto_estoque AS e ON e.id_produto = p.id_produto
GROUP BY p.sku, p.descricao
HAVING SUM(e.quantidade) < 10
ORDER BY saldo, p.sku;

-- R11 | Quantos pedidos há por estado comercial?
-- Objetivo: Acompanhar a carteira de pedidos.
-- Técnica: Cada cabeçalho contribui uma vez.
SELECT status_pedido, COUNT(*) AS pedidos
FROM pedido GROUP BY status_pedido ORDER BY pedidos DESC, status_pedido;

-- R12 | Quem tem várias formas cadastradas?
-- Objetivo: Medir a variedade da carteira.
-- Técnica: Conta opções, inclusive duas do mesmo meio.
SELECT c.id_cliente, c.nome, COUNT(*) AS opcoes
FROM cliente AS c JOIN forma_pagamento AS f ON f.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome HAVING COUNT(*) > 1
ORDER BY opcoes DESC, c.id_cliente;

-- R13 | Qual é a distribuição dos pagamentos liquidados?
-- Objetivo: Conciliar volume e montante por meio.
-- Técnica: A junção usa a chave inteira da carteira. Recusas não multiplicam o pagamento.
SELECT f.metodo, COUNT(*) AS pagamentos, SUM(pg.valor) AS montante
FROM pagamento AS pg
JOIN forma_pagamento AS f ON f.id_cliente = pg.id_cliente AND f.numero_forma = pg.numero_forma
WHERE pg.status_pagamento = 'PAGO'
GROUP BY f.metodo ORDER BY montante DESC, f.metodo;

-- R14 | Quais entregas chegaram tarde ou continuam vencidas?
-- Objetivo: Separar atrasos realizados dos pendentes em 01/04/2026.
-- Técnica: Compara o recebimento ou o corte fixo com a previsão. Cada remessa é independente.
SELECT id_entrega, id_pedido, status_entrega, previsao, entregue_em,
       CASE WHEN entregue_em IS NULL THEN 'PENDENTE' ELSE 'REALIZADO' END AS atraso,
       TIMESTAMPDIFF(HOUR, previsao, COALESCE(entregue_em,'2026-04-01 00:00:00')) AS horas
FROM entrega
WHERE status_entrega <> 'CANCELADO'
  AND COALESCE(entregue_em,'2026-04-01 00:00:00') > previsao
ORDER BY horas DESC, id_entrega;

-- R15 | Qual é o valor das compras por mês?
-- Objetivo: Apurar pedidos confirmados ou concluídos com frete.
-- Técnica: A data é a da compra, sem inferir emissão fiscal.
WITH totais AS (
    SELECT p.id_pedido, p.id_cliente, p.data_pedido, p.status_pedido,
           SUM(i.quantidade * i.preco_unitario) AS mercadorias, p.frete,
           SUM(i.quantidade * i.preco_unitario) + p.frete AS total
    FROM pedido AS p
    INNER JOIN item_pedido AS i ON i.id_pedido = p.id_pedido
    GROUP BY p.id_pedido, p.id_cliente, p.data_pedido, p.status_pedido, p.frete
)
SELECT DATE_FORMAT(data_pedido, '%Y-%m') AS mes, COUNT(*) AS pedidos, SUM(total) AS valor
FROM totais WHERE status_pedido IN ('CONFIRMADO','CONCLUIDO')
GROUP BY DATE_FORMAT(data_pedido, '%Y-%m') ORDER BY mes;

-- R16 | Quem anuncia a maior variedade de produtos?
-- Objetivo: Comparar o catálogo dos parceiros.
-- Técnica: A chave de oferta permite contar um anúncio por produto e vendedor.
SELECT v.id_vendedor, v.razao_social, COUNT(o.id_produto) AS variedade
FROM vendedor AS v LEFT JOIN oferta AS o ON o.id_vendedor = v.id_vendedor
GROUP BY v.id_vendedor, v.razao_social
ORDER BY variedade DESC, v.id_vendedor;
