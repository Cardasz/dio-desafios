-- Executar após a carga, em sessão exclusiva de testes e com parada no primeiro erro.
-- A rotina temporária de trabalho usa nome reservado a este ensaio.
USE ecommerce_original;
SET NAMES utf8mb4;
DELIMITER $$
CREATE PROCEDURE ensaio_dio_original()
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
        INSERT INTO cliente VALUES (901,'Cadastro teste','00000090100','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O01' AS teste, 'PF válida' AS caso,
           0 AS esperado, erro AS obtido,
           IF(erro = 0 AND linhas = 1, 'APROVADO', 'REPROVADO') AS resultado;

    -- CPF repetido
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','00000000100','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O02' AS teste, 'CPF repetido' AS caso,
           1062 AS esperado, erro AS obtido,
           IF(erro = 1062, 'APROVADO', 'REPROVADO') AS resultado;

    -- Formato inválido de CPF
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO cliente VALUES (901,'Cadastro teste','123A','Rua teste');
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O03' AS teste, 'Formato inválido de CPF' AS caso,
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
    SELECT 'O04' AS teste, 'Pedido sem cliente' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Produto ausente
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO produto_pedido VALUES (1,999,1,30);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O05' AS teste, 'Produto ausente' AS caso,
           1452 AS esperado, erro AS obtido,
           IF(erro = 1452, 'APROVADO', 'REPROVADO') AS resultado;

    -- Quantidade zero
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO produto_pedido VALUES (1,2,0,30);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O06' AS teste, 'Quantidade zero' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Quantidade negativa
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO produto_pedido VALUES (1,2,-1,30);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O07' AS teste, 'Quantidade negativa' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;

    -- Preço de linha negativo
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        INSERT INTO produto_pedido VALUES (1,2,1,-1);
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O08' AS teste, 'Preço de linha negativo' AS caso,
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
    SELECT 'O09' AS teste, 'Estoque negativo' AS caso,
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
    SELECT 'O10' AS teste, 'Preço de catálogo negativo' AS caso,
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
    SELECT 'O11' AS teste, 'Bloqueio de exclusão do comprador' AS caso,
           1451 AS esperado, erro AS obtido,
           IF(erro = 1451, 'APROVADO', 'REPROVADO') AS resultado;

    -- Preservação de preço contratado
    SET erro = 0, linhas = 0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
            GET DIAGNOSTICS CONDITION 1 erro = MYSQL_ERRNO;
        UPDATE produto_pedido SET preco_unitario = 1 WHERE id_pedido = 1;
        SET linhas = ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'O12' AS teste, 'Preservação de preço contratado' AS caso,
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
    SELECT 'O13' AS teste, 'Frete negativo' AS caso,
           3819 AS esperado, erro AS obtido,
           IF(erro = 3819, 'APROVADO', 'REPROVADO') AS resultado;
END$$
DELIMITER ;
CALL ensaio_dio_original();
DROP PROCEDURE ensaio_dio_original;

-- Controles de conteúdo. Cada diagnóstico deve retornar zero.
SELECT 'pedidos_sem_itens' AS controle, COUNT(*) AS desvios
FROM pedido AS p WHERE NOT EXISTS (
    SELECT 1 FROM produto_pedido AS i WHERE i.id_pedido = p.id_pedido
);
