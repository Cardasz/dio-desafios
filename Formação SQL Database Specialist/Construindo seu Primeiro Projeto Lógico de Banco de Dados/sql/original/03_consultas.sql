USE ecommerce_original;
SET NAMES utf8mb4;

-- O01 | Quantos pedidos foram feitos por cada cliente?
-- Objetivo: Medir a atividade de toda a base, inclusive cancelamentos.
-- Técnica: LEFT JOIN mantém contas sem compras. COUNT ignora o identificador nulo.
SELECT c.id_cliente, c.nome, COUNT(p.id_pedido) AS pedidos
FROM cliente AS c
LEFT JOIN pedido AS p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY pedidos DESC, c.id_cliente;

-- O02 | Algum vendedor também é fornecedor?
-- Objetivo: Localizar empresas que atuam nos dois papéis.
-- Técnica: O CNPJ único por papel liga cadastros mesmo quando os nomes divergem.
SELECT v.id_vendedor, v.razao_social AS vendedor,
       f.id_fornecedor, f.razao_social AS fornecedor
FROM vendedor AS v
INNER JOIN fornecedor AS f ON f.cnpj = v.cnpj
ORDER BY v.id_vendedor;

-- O03 | Qual é a relação entre produtos, fornecedores e estoques?
-- Objetivo: Exibir o saldo por produto e local junto às fontes possíveis.
-- Técnica: A CTE agrupa fornecedores antes de associar os saldos. Não atribui um lote a uma empresa.
WITH fontes AS (
    SELECT pf.id_produto, GROUP_CONCAT(f.razao_social ORDER BY f.id_fornecedor SEPARATOR ', ') AS fornecedores
    FROM produto_fornecedor AS pf
    JOIN fornecedor AS f ON f.id_fornecedor = pf.id_fornecedor
    GROUP BY pf.id_produto
)
SELECT p.id_produto, p.descricao, fo.fornecedores, e.localidade, pe.quantidade
FROM produto AS p
LEFT JOIN fontes AS fo ON fo.id_produto = p.id_produto
LEFT JOIN produto_estoque AS pe ON pe.id_produto = p.id_produto
LEFT JOIN estoque AS e ON e.id_estoque = pe.id_estoque
ORDER BY p.id_produto, e.id_estoque;

-- O04 | Quais são os nomes dos fornecedores e dos produtos fornecidos?
-- Objetivo: Conferir cada vínculo de fornecimento.
-- Técnica: Dois JOINs recuperam os nomes em uma linha por par.
SELECT f.id_fornecedor, f.razao_social, p.id_produto, p.descricao
FROM fornecedor AS f
JOIN produto_fornecedor AS pf ON pf.id_fornecedor = f.id_fornecedor
JOIN produto AS p ON p.id_produto = pf.id_produto
ORDER BY f.razao_social, p.descricao, p.id_produto;
