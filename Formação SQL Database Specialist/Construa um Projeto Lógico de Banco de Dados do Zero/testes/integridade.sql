-- Executar sobre a carga de demonstração em sessão de testes exclusiva.
-- Nenhuma alteração de teste é confirmada. Não prosseguir após erro de criação.
USE oficina_mecanica;
SET NAMES utf8mb4;
DELIMITER $$
CREATE PROCEDURE ensaiar_oficina_dio()
BEGIN
    DECLARE erro INT;
    DECLARE n INT;
    DECLARE afetadas INT;
    DECLARE mensagem TEXT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- T01 | Cliente válido
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO cliente VALUES (901,'Pessoa Teste');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T01' AS teste, 'Cliente válido' AS caso, 0 AS esperado, erro AS observado,
           'linhas' AS regra, IF(erro = 0 AND afetadas = 1,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0 AND afetadas = 1,'',mensagem) AS detalhe;

    -- T02 | Veículo válido
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO veiculo VALUES (901,'TST9A99','Protótipo');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T02' AS teste, 'Veículo válido' AS caso, 0 AS esperado, erro AS observado,
           'linhas' AS regra, IF(erro = 0 AND afetadas = 1,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0 AND afetadas = 1,'',mensagem) AS detalhe;

    -- T03 | Placa duplicada
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO veiculo VALUES (901,'ZZZ0001','Protótipo');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T03' AS teste, 'Placa duplicada' AS caso, 1062 AS esperado, erro AS observado,
           'uq_veiculo_placa' AS regra, IF(erro = 1062 AND LOCATE('uq_veiculo_placa', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1062 AND LOCATE('uq_veiculo_placa', mensagem) > 0,'',mensagem) AS detalhe;

    -- T04 | Placa fora do padrão
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO veiculo VALUES (901,'XXX','Teste');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T04' AS teste, 'Placa fora do padrão' AS caso, 3819 AS esperado, erro AS observado,
           'ck_veiculo_placa' AS regra, IF(erro = 3819 AND LOCATE('ck_veiculo_placa', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_veiculo_placa', mensagem) > 0,'',mensagem) AS detalhe;

    -- T05 | Visita sem cliente existente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,9999,1,1,'2026-06-01','2026-06-03','2026-06-05','EM_AVALIACAO');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T05' AS teste, 'Visita sem cliente existente' AS caso, 1452 AS esperado, erro AS observado,
           'fk_ordem_servico_cliente' AS regra, IF(erro = 1452 AND LOCATE('fk_ordem_servico_cliente', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1452 AND LOCATE('fk_ordem_servico_cliente', mensagem) > 0,'',mensagem) AS detalhe;

    -- T06 | Visita sem veiculo existente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,1,9999,1,'2026-06-01','2026-06-03','2026-06-05','EM_AVALIACAO');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T06' AS teste, 'Visita sem veiculo existente' AS caso, 1452 AS esperado, erro AS observado,
           'fk_ordem_servico_veiculo' AS regra, IF(erro = 1452 AND LOCATE('fk_ordem_servico_veiculo', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1452 AND LOCATE('fk_ordem_servico_veiculo', mensagem) > 0,'',mensagem) AS detalhe;

    -- T07 | Visita sem equipe existente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,1,1,9999,'2026-06-01','2026-06-03','2026-06-05','EM_AVALIACAO');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T07' AS teste, 'Visita sem equipe existente' AS caso, 1452 AS esperado, erro AS observado,
           'fk_ordem_servico_equipe' AS regra, IF(erro = 1452 AND LOCATE('fk_ordem_servico_equipe', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1452 AND LOCATE('fk_ordem_servico_equipe', mensagem) > 0,'',mensagem) AS detalhe;

    -- T08 | Serviço ausente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,9999,1,10);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T08' AS teste, 'Serviço ausente' AS caso, 1452 AS esperado, erro AS observado,
           'fk_item_servico_servico' AS regra, IF(erro = 1452 AND LOCATE('fk_item_servico_servico', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1452 AND LOCATE('fk_item_servico_servico', mensagem) > 0,'',mensagem) AS detalhe;

    -- T09 | Peça ausente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,9999,1,10);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T09' AS teste, 'Peça ausente' AS caso, 1452 AS esperado, erro AS observado,
           'fk_item_peca_peca' AS regra, IF(erro = 1452 AND LOCATE('fk_item_peca_peca', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1452 AND LOCATE('fk_item_peca_peca', mensagem) > 0,'',mensagem) AS detalhe;

    -- T10 | Peça em OS ausente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (9999,1,1,80);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T10' AS teste, 'Peça em OS ausente' AS caso, 1452 AS esperado, erro AS observado,
           'fk_item_peca_ordem_servico' AS regra, IF(erro = 1452 AND LOCATE('fk_item_peca_ordem_servico', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1452 AND LOCATE('fk_item_peca_ordem_servico', mensagem) > 0,'',mensagem) AS detalhe;

    -- T11 | Quantidade 0 em servico
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,1,0,150);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T11' AS teste, 'Quantidade 0 em servico' AS caso, 3819 AS esperado, erro AS observado,
           'ck_item_servico_quantidade' AS regra, IF(erro = 3819 AND LOCATE('ck_item_servico_quantidade', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_item_servico_quantidade', mensagem) > 0,'',mensagem) AS detalhe;

    -- T12 | Quantidade -1 em servico
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,1,-1,150);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T12' AS teste, 'Quantidade -1 em servico' AS caso, 3819 AS esperado, erro AS observado,
           'ck_item_servico_quantidade' AS regra, IF(erro = 3819 AND LOCATE('ck_item_servico_quantidade', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_item_servico_quantidade', mensagem) > 0,'',mensagem) AS detalhe;

    -- T13 | Preço negativo em servico
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,1,1,-1);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T13' AS teste, 'Preço negativo em servico' AS caso, 3819 AS esperado, erro AS observado,
           'ck_item_servico_valor' AS regra, IF(erro = 3819 AND LOCATE('ck_item_servico_valor', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_item_servico_valor', mensagem) > 0,'',mensagem) AS detalhe;

    -- T14 | Quantidade 0 em peca
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,1,0,80);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T14' AS teste, 'Quantidade 0 em peca' AS caso, 3819 AS esperado, erro AS observado,
           'ck_item_peca_quantidade' AS regra, IF(erro = 3819 AND LOCATE('ck_item_peca_quantidade', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_item_peca_quantidade', mensagem) > 0,'',mensagem) AS detalhe;

    -- T15 | Quantidade -1 em peca
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,1,-1,80);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T15' AS teste, 'Quantidade -1 em peca' AS caso, 3819 AS esperado, erro AS observado,
           'ck_item_peca_quantidade' AS regra, IF(erro = 3819 AND LOCATE('ck_item_peca_quantidade', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_item_peca_quantidade', mensagem) > 0,'',mensagem) AS detalhe;

    -- T16 | Preço negativo em peca
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,1,1,-1);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T16' AS teste, 'Preço negativo em peca' AS caso, 3819 AS esperado, erro AS observado,
           'ck_item_peca_valor' AS regra, IF(erro = 3819 AND LOCATE('ck_item_peca_valor', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_item_peca_valor', mensagem) > 0,'',mensagem) AS detalhe;

    -- T17 | Tarifa negativa
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE referencia_mao_obra SET valor=-1 WHERE id_referencia=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T17' AS teste, 'Tarifa negativa' AS caso, 3819 AS esperado, erro AS observado,
           'ck_referencia_mao_obra_valor' AS regra, IF(erro = 3819 AND LOCATE('ck_referencia_mao_obra_valor', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_referencia_mao_obra_valor', mensagem) > 0,'',mensagem) AS detalhe;

    -- T18 | Preço negativo de catálogo
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE peca SET preco=-1 WHERE id_peca=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T18' AS teste, 'Preço negativo de catálogo' AS caso, 3819 AS esperado, erro AS observado,
           'ck_peca_preco' AS regra, IF(erro = 3819 AND LOCATE('ck_peca_preco', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_peca_preco', mensagem) > 0,'',mensagem) AS detalhe;

    -- T19 | Preço divergente da referência
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,1,1,99);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T19' AS teste, 'Preço divergente da referência' AS caso, 1644 AS esperado, erro AS observado,
           'TARIFA_DIVERGENTE' AS regra, IF(erro = 1644 AND LOCATE('TARIFA_DIVERGENTE', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('TARIFA_DIVERGENTE', mensagem) > 0,'',mensagem) AS detalhe;

    -- T20 | Preço divergente da peça
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,1,1,99);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T20' AS teste, 'Preço divergente da peça' AS caso, 1644 AS esperado, erro AS observado,
           'PRECO_DIVERGENTE' AS regra, IF(erro = 1644 AND LOCATE('PRECO_DIVERGENTE', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('PRECO_DIVERGENTE', mensagem) > 0,'',mensagem) AS detalhe;

    -- T21 | Fração de unidade indivisível
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,2,0.5,40);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T21' AS teste, 'Fração de unidade indivisível' AS caso, 1644 AS esperado, erro AS observado,
           'UNIDADE_INDIVISIVEL' AS regra, IF(erro = 1644 AND LOCATE('UNIDADE_INDIVISIVEL', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('UNIDADE_INDIVISIVEL', mensagem) > 0,'',mensagem) AS detalhe;

    -- T22 | Estado inicial inexistente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,1,1,1,'2026-06-01','2026-06-03','2026-06-05','INDEFINIDA');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T22' AS teste, 'Estado inicial inexistente' AS caso, 1644 AS esperado, erro AS observado,
           'OS_ESTADO_INICIAL' AS regra, IF(erro = 1644 AND LOCATE('OS_ESTADO_INICIAL', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('OS_ESTADO_INICIAL', mensagem) > 0,'',mensagem) AS detalhe;

    -- T23 | Previsão anterior à emissão
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,1,1,1,'2026-06-01','2026-05-01','2026-06-05','EM_AVALIACAO');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T23' AS teste, 'Previsão anterior à emissão' AS caso, 3819 AS esperado, erro AS observado,
           'ck_ordem_servico_prazos' AS regra, IF(erro = 3819 AND LOCATE('ck_ordem_servico_prazos', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_ordem_servico_prazos', mensagem) > 0,'',mensagem) AS detalhe;

    -- T24 | Conclusão anterior à emissão
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET situacao='CONCLUIDA',concluido_em='2025-01-01' WHERE numero_os=35;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T24' AS teste, 'Conclusão anterior à emissão' AS caso, 3819 AS esperado, erro AS observado,
           'ck_ordem_servico_conclusao' AS regra, IF(erro = 3819 AND LOCATE('ck_ordem_servico_conclusao', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_ordem_servico_conclusao', mensagem) > 0,'',mensagem) AS detalhe;

    -- T25 | Entrega antes da conclusão
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET situacao='ENTREGUE',entregue_em=emitida_em WHERE numero_os=25;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T25' AS teste, 'Entrega antes da conclusão' AS caso, 3819 AS esperado, erro AS observado,
           'ck_ordem_servico_entrega' AS regra, IF(erro = 3819 AND LOCATE('ck_ordem_servico_entrega', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_ordem_servico_entrega', mensagem) > 0,'',mensagem) AS detalhe;

    -- T26 | Início sem autorização
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET situacao='EM_EXECUCAO',iniciado_em=emitida_em+INTERVAL 1 DAY WHERE numero_os=45;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T26' AS teste, 'Início sem autorização' AS caso, 1644 AS esperado, erro AS observado,
           'OS_TRANSICAO_INVALIDA' AS regra, IF(erro = 1644 AND LOCATE('OS_TRANSICAO_INVALIDA', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('OS_TRANSICAO_INVALIDA', mensagem) > 0,'',mensagem) AS detalhe;

    -- T27 | Autorização sem resposta
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET situacao='AUTORIZADA' WHERE numero_os=45;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T27' AS teste, 'Autorização sem resposta' AS caso, 3819 AS esperado, erro AS observado,
           'ck_ordem_servico_resposta' AS regra, IF(erro = 3819 AND LOCATE('ck_ordem_servico_resposta', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_ordem_servico_resposta', mensagem) > 0,'',mensagem) AS detalhe;

    -- T28 | Início simultâneo à autorização
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET situacao='EM_EXECUCAO',iniciado_em=decidido_em WHERE numero_os=39;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T28' AS teste, 'Início simultâneo à autorização' AS caso, 3819 AS esperado, erro AS observado,
           'ck_ordem_servico_inicio' AS regra, IF(erro = 3819 AND LOCATE('ck_ordem_servico_inicio', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 3819 AND LOCATE('ck_ordem_servico_inicio', mensagem) > 0,'',mensagem) AS detalhe;

    -- T29 | Decisor diferente do solicitante
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        CALL registrar_decisao(45,1,'AUTORIZADA','2026-06-01');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T29' AS teste, 'Decisor diferente do solicitante' AS caso, 1644 AS esperado, erro AS observado,
           'SOLICITANTE_OU_ETAPA_INVALIDA' AS regra, IF(erro = 1644 AND LOCATE('SOLICITANTE_OU_ETAPA_INVALIDA', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('SOLICITANTE_OU_ETAPA_INVALIDA', mensagem) > 0,'',mensagem) AS detalhe;

    -- T30 | Segunda decisão
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        CALL registrar_decisao(1,1,'RECUSADA','2026-06-01');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T30' AS teste, 'Segunda decisão' AS caso, 1644 AS esperado, erro AS observado,
           'SOLICITANTE_OU_ETAPA_INVALIDA' AS regra, IF(erro = 1644 AND LOCATE('SOLICITANTE_OU_ETAPA_INVALIDA', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('SOLICITANTE_OU_ETAPA_INVALIDA', mensagem) > 0,'',mensagem) AS detalhe;

    -- T31 | Alteração de equipe
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET id_equipe=2 WHERE numero_os=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T31' AS teste, 'Alteração de equipe' AS caso, 1644 AS esperado, erro AS observado,
           'OS_IDENTIDADE_FIXA' AS regra, IF(erro = 1644 AND LOCATE('OS_IDENTIDADE_FIXA', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('OS_IDENTIDADE_FIXA', mensagem) > 0,'',mensagem) AS detalhe;

    -- T32 | Mudança da resposta original
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE ordem_servico SET decisao='RECUSADA',situacao='CANCELADA' WHERE numero_os=39;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T32' AS teste, 'Mudança da resposta original' AS caso, 1644 AS esperado, erro AS observado,
           'OS_HISTORICO_FIXO' AS regra, IF(erro = 1644 AND LOCATE('OS_HISTORICO_FIXO', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('OS_HISTORICO_FIXO', mensagem) > 0,'',mensagem) AS detalhe;

    -- T33 | Orçamento encaminhado sem serviços
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,1,1,1,'2026-06-01','2026-06-03','2026-06-05','EM_AVALIACAO');
        UPDATE ordem_servico SET situacao='AGUARDANDO_AUTORIZACAO' WHERE numero_os=901;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T33' AS teste, 'Orçamento encaminhado sem serviços' AS caso, 1644 AS esperado, erro AS observado,
           'OS_SEM_SERVICO' AS regra, IF(erro = 1644 AND LOCATE('OS_SEM_SERVICO', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('OS_SEM_SERVICO', mensagem) > 0,'',mensagem) AS detalhe;

    -- T34 | Equipe sem profissionais
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO equipe VALUES (901,'Vazia');
        INSERT INTO ordem_servico
            (numero_os,id_cliente,id_veiculo,id_equipe,emitida_em,conclusao_prevista,entrega_prevista,situacao)
        VALUES (901,1,1,901,'2026-06-01','2026-06-03','2026-06-05','EM_AVALIACAO');
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T34' AS teste, 'Equipe sem profissionais' AS caso, 1644 AS esperado, erro AS observado,
           'EQUIPE_SEM_MEMBRO' AS regra, IF(erro = 1644 AND LOCATE('EQUIPE_SEM_MEMBRO', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('EQUIPE_SEM_MEMBRO', mensagem) > 0,'',mensagem) AS detalhe;

    -- T35 | Inclusão após envio ao cliente
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (45,1,1,80);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T35' AS teste, 'Inclusão após envio ao cliente' AS caso, 1644 AS esperado, erro AS observado,
           'ORCAMENTO_FECHADO' AS regra, IF(erro = 1644 AND LOCATE('ORCAMENTO_FECHADO', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('ORCAMENTO_FECHADO', mensagem) > 0,'',mensagem) AS detalhe;

    -- T36 | Alteração de quantidade após autorização
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE item_servico SET quantidade=3 WHERE numero_os=1 AND id_servico=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T36' AS teste, 'Alteração de quantidade após autorização' AS caso, 1644 AS esperado, erro AS observado,
           'ITEM_PROTEGIDO' AS regra, IF(erro = 1644 AND LOCATE('ITEM_PROTEGIDO', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('ITEM_PROTEGIDO', mensagem) > 0,'',mensagem) AS detalhe;

    -- T37 | Exclusão de atendimento
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        DELETE FROM ordem_servico WHERE numero_os=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T37' AS teste, 'Exclusão de atendimento' AS caso, 1644 AS esperado, erro AS observado,
           'OS_PROTEGIDA' AS regra, IF(erro = 1644 AND LOCATE('OS_PROTEGIDA', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('OS_PROTEGIDA', mensagem) > 0,'',mensagem) AS detalhe;

    -- T38 | Exclusão de material histórico
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        DELETE FROM item_peca WHERE numero_os=1 AND id_peca=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T38' AS teste, 'Exclusão de material histórico' AS caso, 1644 AS esperado, erro AS observado,
           'ITEM_PROTEGIDO' AS regra, IF(erro = 1644 AND LOCATE('ITEM_PROTEGIDO', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1644 AND LOCATE('ITEM_PROTEGIDO', mensagem) > 0,'',mensagem) AS detalhe;

    -- T39 | Remoção do solicitante referenciado
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        DELETE FROM cliente WHERE id_cliente=1;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T39' AS teste, 'Remoção do solicitante referenciado' AS caso, 1451 AS esperado, erro AS observado,
           'fk_ordem_servico_cliente' AS regra, IF(erro = 1451 AND LOCATE('fk_ordem_servico_cliente', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1451 AND LOCATE('fk_ordem_servico_cliente', mensagem) > 0,'',mensagem) AS detalhe;

    -- T40 | Serviço repetido na mesma OS
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,5,1,240);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T40' AS teste, 'Serviço repetido na mesma OS' AS caso, 1062 AS esperado, erro AS observado,
           'PRIMARY' AS regra, IF(erro = 1062 AND LOCATE('PRIMARY', mensagem) > 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 1062 AND LOCATE('PRIMARY', mensagem) > 0,'',mensagem) AS detalhe;

    -- T41 | Múltiplos serviços na avaliação
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_servico VALUES (48,1,1,150),(48,2,1,100);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T41' AS teste, 'Múltiplos serviços na avaliação' AS caso, 0 AS esperado, erro AS observado,
           'linhas' AS regra, IF(erro = 0 AND afetadas = 2,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0 AND afetadas = 2,'',mensagem) AS detalhe;

    -- T42 | Múltiplas peças na avaliação
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (48,1,1,80),(48,2,2,40);
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T42' AS teste, 'Múltiplas peças na avaliação' AS caso, 0 AS esperado, erro AS observado,
           'linhas' AS regra, IF(erro = 0 AND afetadas = 2,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0 AND afetadas = 2,'',mensagem) AS detalhe;

    -- T43 | Preço histórico após dois reajustes
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        UPDATE referencia_mao_obra SET valor=200 WHERE id_referencia=1;
        UPDATE peca SET preco=99 WHERE id_peca=1;
        IF NOT EXISTS (SELECT 1 FROM vw_valores_os WHERE numero_os=1 AND valor_total=450 AND valor_servicos=250 AND valor_pecas=200) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='PROVA_FALHOU';
        END IF;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T43' AS teste, 'Preço histórico após dois reajustes' AS caso, 0 AS esperado, erro AS observado,
           'prova' AS regra, IF(erro = 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0,'',mensagem) AS detalhe;

    -- T44 | Dois serviços e duas peças sem multiplicação
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        IF NOT EXISTS (SELECT 1 FROM vw_valores_os WHERE numero_os=1 AND valor_total=450
            AND (SELECT COUNT(*) FROM item_servico WHERE numero_os=1)=2
            AND (SELECT COUNT(*) FROM item_peca WHERE numero_os=1)=2) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='PROVA_FALHOU';
        END IF;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T44' AS teste, 'Dois serviços e duas peças sem multiplicação' AS caso, 0 AS esperado, erro AS observado,
           'prova' AS regra, IF(erro = 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0,'',mensagem) AS detalhe;

    -- T45 | OS sem materiais
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        IF NOT EXISTS (SELECT 1 FROM vw_valores_os WHERE numero_os=5 AND valor_pecas=0 AND valor_total=valor_servicos AND valor_total>0) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='PROVA_FALHOU';
        END IF;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T45' AS teste, 'OS sem materiais' AS caso, 0 AS esperado, erro AS observado,
           'prova' AS regra, IF(erro = 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0,'',mensagem) AS detalhe;

    -- T46 | Arredondamento de meio centavo
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        INSERT INTO item_peca VALUES (50,27,0.5,10.01);
        IF NOT EXISTS (SELECT 1 FROM vw_valores_os WHERE numero_os=50 AND valor_pecas=5.01) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='PROVA_FALHOU';
        END IF;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T46' AS teste, 'Arredondamento de meio centavo' AS caso, 0 AS esperado, erro AS observado,
           'prova' AS regra, IF(erro = 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0,'',mensagem) AS detalhe;

    -- T47 | Autorização pelo solicitante seguida de execução
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        CALL registrar_decisao(45,3,'AUTORIZADA','2026-05-18 10:00:00');
        UPDATE ordem_servico SET situacao='EM_EXECUCAO', iniciado_em='2026-05-18 11:00:00' WHERE numero_os=45;
        IF NOT EXISTS (SELECT 1 FROM ordem_servico WHERE numero_os=45 AND situacao='EM_EXECUCAO' AND iniciado_em>decidido_em) THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='PROVA_FALHOU';
        END IF;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T47' AS teste, 'Autorização pelo solicitante seguida de execução' AS caso, 0 AS esperado, erro AS observado,
           'prova' AS regra, IF(erro = 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0,'',mensagem) AS detalhe;

    -- T48 | Recusa cancela a ordem
    SET erro=0, mensagem='', afetadas=0;
    START TRANSACTION;
    BEGIN
        DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN
            GET DIAGNOSTICS n = NUMBER;
            GET DIAGNOSTICS CONDITION n erro = MYSQL_ERRNO, mensagem = MESSAGE_TEXT;
        END;
        CALL registrar_decisao(45,3,'RECUSADA','2026-05-18 10:00:00');
        IF NOT EXISTS (SELECT 1 FROM ordem_servico WHERE numero_os=45 AND situacao='CANCELADA' AND decisao='RECUSADA') THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='PROVA_FALHOU';
        END IF;
        SET afetadas=ROW_COUNT();
    END;
    ROLLBACK;
    SELECT 'T48' AS teste, 'Recusa cancela a ordem' AS caso, 0 AS esperado, erro AS observado,
           'prova' AS regra, IF(erro = 0,'APROVADO','REPROVADO') AS resultado,
           IF(erro = 0,'',mensagem) AS detalhe;
END$$
DELIMITER ;
CALL ensaiar_oficina_dio();
DROP PROCEDURE ensaiar_oficina_dio;
-- Diagnósticos sobre toda a massa. Cada bloco deve retornar zero desvios.
SELECT 'D01 Pais ausentes' AS controle, COUNT(*) AS desvios
FROM (
    SELECT o.numero_os FROM ordem_servico o
    LEFT JOIN cliente c ON c.id_cliente=o.id_cliente
    LEFT JOIN veiculo v ON v.id_veiculo=o.id_veiculo
    LEFT JOIN equipe e ON e.id_equipe=o.id_equipe
    WHERE c.id_cliente IS NULL OR v.id_veiculo IS NULL OR e.id_equipe IS NULL
    UNION ALL
    SELECT i.numero_os FROM item_servico i LEFT JOIN ordem_servico o ON o.numero_os=i.numero_os
    LEFT JOIN servico s ON i.id_servico=s.id_servico WHERE o.numero_os IS NULL OR s.id_servico IS NULL
    UNION ALL
    SELECT i.numero_os FROM item_peca i LEFT JOIN ordem_servico o ON o.numero_os=i.numero_os
    LEFT JOIN peca p ON p.id_peca=i.id_peca WHERE o.numero_os IS NULL OR p.id_peca IS NULL
    UNION ALL
    SELECT s.id_servico FROM servico s LEFT JOIN referencia_mao_obra r ON r.id_referencia=s.id_referencia
    WHERE r.id_referencia IS NULL
    UNION ALL
    SELECT a.id_equipe FROM equipe_mecanico a LEFT JOIN equipe e ON e.id_equipe=a.id_equipe
    LEFT JOIN mecanico m ON m.id_mecanico=a.id_mecanico WHERE e.id_equipe IS NULL OR m.id_mecanico IS NULL
) AS orfaos;

SELECT 'D02 Chaves repetidas', COUNT(*) FROM (
    SELECT 1 FROM veiculo GROUP BY placa HAVING COUNT(*)>1
    UNION ALL SELECT 1 FROM equipe GROUP BY nome HAVING COUNT(*)>1
    UNION ALL SELECT 1 FROM item_servico GROUP BY numero_os,id_servico HAVING COUNT(*)>1
    UNION ALL SELECT 1 FROM item_peca GROUP BY numero_os,id_peca HAVING COUNT(*)>1
    UNION ALL SELECT 1 FROM equipe_mecanico GROUP BY id_equipe,id_mecanico HAVING COUNT(*)>1
) AS repetidos;

SELECT 'D03 Precos negativos',
    (SELECT COUNT(*) FROM item_servico WHERE valor_unitario<0)
    + (SELECT COUNT(*) FROM item_peca WHERE valor_unitario<0)
    + (SELECT COUNT(*) FROM peca WHERE preco<0)
    + (SELECT COUNT(*) FROM referencia_mao_obra WHERE valor<0);

SELECT 'D04 Quantidade ou unidade invalida',
    (SELECT COUNT(*) FROM item_servico WHERE quantidade<=0)
    + (SELECT COUNT(*) FROM item_peca i JOIN peca p ON p.id_peca=i.id_peca
       WHERE i.quantidade<=0 OR (p.unidade<>'L' AND MOD(i.quantidade,1)<>0));

SELECT 'D05 Etapa e datas efetivas', COUNT(*) FROM ordem_servico
WHERE situacao NOT IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO','AUTORIZADA','EM_EXECUCAO','CONCLUIDA','ENTREGUE','CANCELADA')
   OR (situacao IN ('EM_EXECUCAO','CONCLUIDA','ENTREGUE')) <> (iniciado_em IS NOT NULL)
   OR (situacao IN ('CONCLUIDA','ENTREGUE')) <> (concluido_em IS NOT NULL)
   OR (situacao='ENTREGUE') <> (entregue_em IS NOT NULL);

SELECT 'D06 Cronologia', COUNT(*) FROM ordem_servico
WHERE emitida_em>conclusao_prevista OR conclusao_prevista>entrega_prevista
   OR decidido_em<emitida_em OR iniciado_em<=decidido_em
   OR concluido_em<iniciado_em OR entregue_em<concluido_em;

SELECT 'D07 Autorizacao', COUNT(*) FROM ordem_servico
WHERE (decisao IS NULL) <> (decidido_em IS NULL)
   OR (situacao IN ('AUTORIZADA','EM_EXECUCAO','CONCLUIDA','ENTREGUE') AND COALESCE(decisao,'')<>'AUTORIZADA')
   OR (decisao='RECUSADA' AND situacao<>'CANCELADA')
   OR (situacao IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO') AND decisao IS NOT NULL);

SELECT 'D08 Equipes vazias', COUNT(*) FROM equipe e
WHERE NOT EXISTS (SELECT 1 FROM equipe_mecanico a WHERE a.id_equipe=e.id_equipe);

SELECT 'D09 OS sem servico valido', COUNT(*) FROM ordem_servico o
WHERE NOT EXISTS (SELECT 1 FROM item_servico i WHERE i.numero_os=o.numero_os AND i.quantidade>0);

SELECT 'D10 Finalizadas sem servico valido', COUNT(*) FROM ordem_servico o
WHERE situacao IN ('CONCLUIDA','ENTREGUE')
  AND NOT EXISTS (SELECT 1 FROM item_servico i WHERE i.numero_os=o.numero_os AND i.quantidade>0);

-- Cálculo alternativo por consultas correlacionadas, sem compensar erros entre ordens.
SELECT 'D11 Composicao divergente', COUNT(*) FROM ordem_servico o
LEFT JOIN vw_valores_os v ON v.numero_os=o.numero_os
WHERE v.numero_os IS NULL OR v.valor_total<>v.valor_servicos+v.valor_pecas
   OR v.valor_servicos<>COALESCE((SELECT SUM(ROUND(i.quantidade*i.valor_unitario,2))
                                  FROM item_servico i WHERE i.numero_os=o.numero_os),0)
   OR v.valor_pecas<>COALESCE((SELECT SUM(ROUND(i.quantidade*i.valor_unitario,2))
                               FROM item_peca i WHERE i.numero_os=o.numero_os),0);

-- Uma única população de referência para a prova financeira.
WITH finalizadas AS (
    SELECT numero_os FROM ordem_servico WHERE situacao IN ('CONCLUIDA','ENTREGUE')
), linhas AS (
    SELECT numero_os, ROUND(quantidade*valor_unitario,2) AS servicos, 0.00 AS pecas FROM item_servico
    UNION ALL
    SELECT numero_os, 0.00, ROUND(quantidade*valor_unitario,2) FROM item_peca
), base AS (
    SELECT SUM(l.servicos) AS servicos, SUM(l.pecas) AS pecas
    FROM finalizadas f JOIN linhas l ON l.numero_os=f.numero_os
), apuracao AS (
    SELECT COUNT(*) AS ordens, SUM(v.valor_total) AS total
    FROM finalizadas f JOIN vw_valores_os v ON v.numero_os=f.numero_os
)
SELECT 'FIN', a.ordens, b.servicos, b.pecas, a.total,
       a.total-b.servicos-b.pecas AS divergencia
FROM apuracao a CROSS JOIN base b;

-- Contraprova com a OS 1. A junção bruta abaixo é intencionalmente incorreta.
SELECT 'EXEMPLO', v.numero_os, v.valor_servicos, v.valor_pecas, v.valor_total,
       (SELECT SUM(s.quantidade*s.valor_unitario + p.quantidade*p.valor_unitario)
        FROM item_servico s JOIN item_peca p ON p.numero_os=s.numero_os
        WHERE s.numero_os=v.numero_os) AS total_incorreto
FROM vw_valores_os v WHERE v.numero_os=1;
