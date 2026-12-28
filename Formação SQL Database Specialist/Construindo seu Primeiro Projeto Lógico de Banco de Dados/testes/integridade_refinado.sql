-- Executar após a carga, em sessão exclusiva de testes e com parada no primeiro erro.
-- A rotina temporária de trabalho usa nome reservado a este ensaio.
USE ecommerce_refinado;
SET NAMES utf8mb4;
DELIMITER $$
CREATE PROCEDURE ensaio_dio_refinado()
BEGIN
    DECLARE erro INT DEFAULT 0;
    DECLARE linhas INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- PF válida
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PF','00000090100',NULL,'Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R01' AS teste, 'PF válida' AS caso,
           0 AS esperado, erro AS obtido,
           IF(erro = 0 AND linhas = 1, 'APROVADO', 'REPROVADO') AS resultado;

    -- CPF repetido
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PF','00000000100',NULL,'Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R02' AS teste, 'CPF repetido' AS caso,
           1062 AS esperado, erro AS obtido,
           IF(erro = 1062, 'APROVADO', 'REPROVADO') AS resultado;

    -- Formato inválido de CPF
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PF','123A',NULL,'Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R03' AS teste, 'Formato inválido de CPF' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Pedido sem cliente
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO pedido (id_pedido,id_cliente,data_pedido,destino) VALUES (901,9999,'2026-01-01','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R04' AS teste, 'Pedido sem cliente' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Produto ausente
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO item_pedido VALUES (1,999,3,1,30);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R05' AS teste, 'Produto ausente' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Quantidade zero
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO item_pedido VALUES (1,2,3,0,30);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R06' AS teste, 'Quantidade zero' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Quantidade negativa
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO item_pedido VALUES (1,2,3,-1,30);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R07' AS teste, 'Quantidade negativa' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Preço de linha negativo
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO item_pedido VALUES (1,2,3,1,-1);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R08' AS teste, 'Preço de linha negativo' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Estoque negativo
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE produto_estoque SET quantidade = -1 WHERE id_produto = 1 AND id_estoque = 2;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R09' AS teste, 'Estoque negativo' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Preço de catálogo negativo
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE produto SET preco = -1 WHERE id_produto = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R10' AS teste, 'Preço de catálogo negativo' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Bloqueio de exclusão do comprador
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        DELETE FROM cliente WHERE id_cliente = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R11' AS teste, 'Bloqueio de exclusão do comprador' AS caso,
           1451 AS esperado, erro AS obtido,
           IF(erro = 1451, 'APROVADO', 'REPROVADO') AS resultado;

    -- Preservação de preço contratado
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE item_pedido SET preco_unitario = 1 WHERE id_pedido = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R12' AS teste, 'Preservação de preço contratado' AS caso,
           1644 AS esperado, erro AS obtido,
           IF(erro = 1644, 'APROVADO', 'REPROVADO') AS resultado;

    -- Frete negativo
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE pedido SET frete = -1 WHERE id_pedido = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R13' AS teste, 'Frete negativo' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- PJ válida
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PJ',NULL,'TESTE000090100','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R14' AS teste, 'PJ válida' AS caso,
           0 AS esperado, erro AS obtido,
           IF(erro = 0 AND linhas = 1, 'APROVADO', 'REPROVADO') AS resultado;

    -- CNPJ duplicado
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PJ',NULL,'TESTE000000300','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R15' AS teste, 'CNPJ duplicado' AS caso,
           1062 AS esperado, erro AS obtido,
           IF(erro = 1062, 'APROVADO', 'REPROVADO') AS resultado;

    -- PF e PJ na mesma conta
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PF','00000090100','TESTE000090100','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R16' AS teste, 'PF e PJ na mesma conta' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Sem classificação
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste',NULL,NULL,NULL,'Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R17' AS teste, 'Sem classificação' AS caso,
           1048 AS esperado, erro AS obtido,
           IF(erro = 1048, 'APROVADO', 'REPROVADO') AS resultado;

    -- PF sem documento
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PF',NULL,NULL,'Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R18' AS teste, 'PF sem documento' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- PJ com documento malformado
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','PJ',NULL,'EMPRESA','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R19' AS teste, 'PJ com documento malformado' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Discriminador inválido
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','XX','00000090100',NULL,'Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R20' AS teste, 'Discriminador inválido' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Duas novas opções do cliente 15
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO forma_pagamento VALUES (15,2,'PIX',NULL),(15,3,'BOLETO',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R21' AS teste, 'Duas novas opções do cliente 15' AS caso,
           0 AS esperado, erro AS obtido,
           IF(erro = 0 AND linhas = 2, 'APROVADO', 'REPROVADO') AS resultado;

    -- Cartão sem token
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO forma_pagamento VALUES (15,2,'CREDITO',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R22' AS teste, 'Cartão sem token' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Forma 2 não pertence ao cliente 6
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE pagamento SET numero_forma = 2 WHERE id_pedido = 6;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R23' AS teste, 'Forma 2 não pertence ao cliente 6' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Troca indevida de titular no pagamento
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE pagamento SET id_cliente = 2 WHERE id_pedido = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R24' AS teste, 'Troca indevida de titular no pagamento' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Pagamento negativo
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE pagamento SET valor = -1 WHERE id_pedido = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R25' AS teste, 'Pagamento negativo' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Segundo pagamento para o mesmo pedido
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO pagamento VALUES (1,1,1,10,'PENDENTE');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R26' AS teste, 'Segundo pagamento para o mesmo pedido' AS caso,
           1062 AS esperado, erro AS obtido,
           IF(erro = 1062, 'APROVADO', 'REPROVADO') AS resultado;

    -- Proteção do pagamento
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        DELETE FROM pagamento WHERE id_pedido = 30;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R27' AS teste, 'Proteção do pagamento' AS caso,
           1644 AS esperado, erro AS obtido,
           IF(erro = 1644, 'APROVADO', 'REPROVADO') AS resultado;

    -- Pedido inexistente
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,9999,NULL,'AGUARDANDO_ENVIO',NULL,'2026-03-30',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R28' AS teste, 'Pedido inexistente' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Rastreio duplicado
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,24,'REM-001','AGUARDANDO_ENVIO',NULL,'2026-03-30',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R29' AS teste, 'Rastreio duplicado' AS caso,
           1062 AS esperado, erro AS obtido,
           IF(erro = 1062, 'APROVADO', 'REPROVADO') AS resultado;

    -- Estado logístico inválido
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,24,NULL,'OUTRO',NULL,'2026-03-30',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R30' AS teste, 'Estado logístico inválido' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Recebimento anterior ao envio
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,24,'NOVO','ENTREGUE','2026-03-25','2026-03-30','2026-03-24');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R31' AS teste, 'Recebimento anterior ao envio' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Enviado sem rastreio
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,24,NULL,'ENVIADO','2026-03-25','2026-03-30',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R32' AS teste, 'Enviado sem rastreio' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Nova remessa em preparação
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,24,NULL,'AGUARDANDO_ENVIO',NULL,'2026-03-30',NULL);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R33' AS teste, 'Nova remessa em preparação' AS caso,
           0 AS esperado, erro AS obtido,
           IF(erro = 0 AND linhas = 1, 'APROVADO', 'REPROVADO') AS resultado;

    -- Entrega completa válida
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO entrega VALUES (901,24,'NOVO','ENTREGUE','2026-03-25','2026-03-30','2026-03-28');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'R34' AS teste, 'Entrega completa válida' AS caso,
           0 AS esperado, erro AS obtido,
           IF(erro = 0 AND linhas = 1, 'APROVADO', 'REPROVADO') AS resultado;
END$$
DELIMITER ;
CALL ensaio_dio_refinado();
DROP PROCEDURE ensaio_dio_refinado;

-- Controles de conteúdo. Cada diagnóstico deve retornar zero.
SELECT 'pedidos_sem_itens' AS controle, COUNT(*) AS desvios
FROM pedido AS p WHERE NOT EXISTS (
    SELECT 1 FROM item_pedido AS i WHERE i.id_pedido = p.id_pedido
);

WITH mercadorias AS (
    SELECT id_pedido, SUM(quantidade * preco_unitario) AS valor
    FROM item_pedido GROUP BY id_pedido
), liquido AS (
    SELECT id_pedido, SUM(CASE WHEN operacao = 'CAPTURA' THEN valor ELSE -valor END) AS valor
    FROM transacao WHERE resultado = 'APROVADA' GROUP BY id_pedido
)
SELECT 'divergencia_financeira' AS controle, COUNT(*) AS desvios
FROM pedido AS p JOIN mercadorias AS m ON m.id_pedido = p.id_pedido
LEFT JOIN pagamento AS pg ON pg.id_pedido = p.id_pedido
LEFT JOIN liquido AS l ON l.id_pedido = p.id_pedido
WHERE pg.id_pedido IS NULL OR pg.valor <> m.valor + p.frete
   OR COALESCE(l.valor,0) <> CASE WHEN pg.status_pagamento = 'PAGO' THEN pg.valor ELSE 0 END;

SELECT 'logistica_inconsistente' AS controle, COUNT(*) AS desvios
FROM entrega AS e JOIN pedido AS p ON p.id_pedido = e.id_pedido
WHERE e.enviado_em < p.data_pedido OR e.previsao < p.data_pedido
   OR (p.status_pedido = 'CANCELADO' AND e.status_entrega <> 'CANCELADO');
