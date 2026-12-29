USE oficina_mecanica;
SET NAMES utf8mb4;

-- Q01 | Quais clientes estão cadastrados?
-- Objetivo: Listar a base de atendimento.
-- Grão: cliente.
-- Técnica: Inclui contas sem visita.
SELECT id_cliente, nome
FROM cliente ORDER BY nome, id_cliente;

-- Q02 | Quais veículos cada cliente apresentou?
-- Objetivo: Distinguir o solicitante por visita.
-- Grão: par cliente e veículo.
-- Técnica: Agrupa visitas repetidas sem inferir propriedade.
SELECT c.id_cliente, c.nome, v.id_veiculo, v.placa, v.modelo, COUNT(*) AS visitas
FROM ordem_servico AS o
JOIN cliente AS c ON c.id_cliente = o.id_cliente
JOIN veiculo AS v ON v.id_veiculo = o.id_veiculo
GROUP BY c.id_cliente, c.nome, v.id_veiculo, v.placa, v.modelo
ORDER BY c.id_cliente, v.placa;

-- Q03 | Quem apresentou mais de um veículo?
-- Objetivo: Medir a diversidade de veículos atendidos.
-- Grão: cliente.
-- Técnica: HAVING filtra a contagem de veículos distintos.
SELECT c.id_cliente, c.nome, COUNT(DISTINCT o.id_veiculo) AS veiculos
FROM cliente AS c JOIN ordem_servico AS o ON o.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(DISTINCT o.id_veiculo) > 1
ORDER BY veiculos DESC, c.id_cliente;

-- Q04 | Quais veículos nunca receberam atendimento?
-- Objetivo: Encontrar veículos sem OS.
-- Grão: veículo.
-- Técnica: NOT EXISTS verifica inclusive a ausência de OS cancelada.
SELECT v.id_veiculo, v.placa, v.modelo FROM veiculo AS v
WHERE NOT EXISTS (SELECT 1 FROM ordem_servico AS o WHERE o.id_veiculo = v.id_veiculo)
ORDER BY v.placa;

-- Q05 | Quantas ordens foram abertas por cliente?
-- Objetivo: Medir demanda total.
-- Grão: cliente.
-- Técnica: LEFT JOIN preserva zero. A contagem inclui cancelamentos.
SELECT c.id_cliente, c.nome, COUNT(o.numero_os) AS ordens
FROM cliente AS c LEFT JOIN ordem_servico AS o ON o.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome ORDER BY ordens DESC, c.id_cliente;

-- Q06 | Qual é o histórico de cada veículo?
-- Objetivo: Ordenar visitas e identificar responsáveis.
-- Grão: OS.
-- Técnica: ROW_NUMBER numera a sequência por veículo, com desempate pelo número da OS.
SELECT v.placa, o.numero_os, o.emitida_em, c.nome, o.situacao,
       ROW_NUMBER() OVER (PARTITION BY v.id_veiculo ORDER BY o.emitida_em, o.numero_os) AS visita
FROM veiculo AS v JOIN ordem_servico AS o ON o.id_veiculo = v.id_veiculo
JOIN cliente AS c ON c.id_cliente = o.id_cliente
ORDER BY v.placa, visita;

-- Q07 | Quais ordens estão abertas em avaliação ou aguardando autorização?
-- Objetivo: Priorizar os orçamentos iniciais.
-- Grão: OS.
-- Técnica: Filtra as duas etapas anteriores à decisão.
SELECT numero_os, situacao, emitida_em, conclusao_prevista
FROM ordem_servico
WHERE situacao IN ('EM_AVALIACAO','AGUARDANDO_AUTORIZACAO')
ORDER BY conclusao_prevista, numero_os;

-- Q08 | Como as ordens se distribuem por situação?
-- Objetivo: Dimensionar cada etapa.
-- Grão: situação.
-- Técnica: Cada cabeçalho contribui uma vez.
SELECT situacao, COUNT(*) AS ordens FROM ordem_servico
GROUP BY situacao ORDER BY ordens DESC, situacao;

-- Q09 | Quais serviços foram mais executados?
-- Objetivo: Comparar quantidade e frequência de uso.
-- Grão: servico.
-- Técnica: DENSE_RANK mantém empates.
SELECT c.id_servico, c.descricao, SUM(i.quantidade) AS quantidade,
       COUNT(*) AS ordens,
       DENSE_RANK() OVER (ORDER BY SUM(i.quantidade) DESC) AS posicao
FROM item_servico AS i
JOIN servico AS c ON c.id_servico = i.id_servico
JOIN ordem_servico AS o ON o.numero_os = i.numero_os
WHERE o.situacao IN ('CONCLUIDA','ENTREGUE')
GROUP BY c.id_servico, c.descricao
ORDER BY posicao, c.id_servico;

-- Q10 | Quais serviços nunca foram executados em OS finalizadas?
-- Objetivo: Revisar o catálogo ocioso.
-- Grão: servico.
-- Técnica: Uma proposta sem conclusão não conta como execução.
SELECT c.id_servico, c.descricao FROM servico AS c
WHERE NOT EXISTS (
    SELECT 1 FROM item_servico AS i JOIN ordem_servico AS o ON o.numero_os = i.numero_os
    WHERE i.id_servico = c.id_servico AND o.situacao IN ('CONCLUIDA','ENTREGUE')
)
ORDER BY c.id_servico;

-- Q11 | Quais peças foram mais utilizadas?
-- Objetivo: Comparar quantidade e frequência de uso.
-- Grão: peca.
-- Técnica: DENSE_RANK mantém empates e compara somente unidades iguais.
SELECT c.id_peca, c.descricao, c.unidade, SUM(i.quantidade) AS quantidade,
       COUNT(*) AS ordens,
       DENSE_RANK() OVER (PARTITION BY c.unidade ORDER BY SUM(i.quantidade) DESC) AS posicao
FROM item_peca AS i
JOIN peca AS c ON c.id_peca = i.id_peca
JOIN ordem_servico AS o ON o.numero_os = i.numero_os
WHERE o.situacao IN ('CONCLUIDA','ENTREGUE')
GROUP BY c.id_peca, c.descricao, c.unidade
ORDER BY c.unidade, posicao, c.id_peca;

-- Q12 | Quais peças nunca foram utilizadas em OS finalizadas?
-- Objetivo: Revisar o catálogo ocioso.
-- Grão: peca.
-- Técnica: Uma proposta sem conclusão não conta como execução.
SELECT c.id_peca, c.descricao FROM peca AS c
WHERE NOT EXISTS (
    SELECT 1 FROM item_peca AS i JOIN ordem_servico AS o ON o.numero_os = i.numero_os
    WHERE i.id_peca = c.id_peca AND o.situacao IN ('CONCLUIDA','ENTREGUE')
)
ORDER BY c.id_peca;

-- Q13 | Quais serviços e peças compõem cada ordem?
-- Objetivo: Conferir o orçamento e identificar o que foi finalizado.
-- Grão: OS, classe e código do item.
-- Técnica: UNION ALL empilha as linhas, sem cruzar peças com serviços.
SELECT o.numero_os, o.situacao, 'SERVICO' AS classe, s.id_servico AS codigo, s.descricao,
       'EXEC' AS unidade, i.quantidade, i.valor_unitario, ROUND(i.quantidade * i.valor_unitario, 2) AS subtotal
FROM ordem_servico AS o JOIN item_servico AS i ON i.numero_os = o.numero_os
JOIN servico AS s ON s.id_servico = i.id_servico
UNION ALL
SELECT o.numero_os, o.situacao, 'PECA', p.id_peca, p.descricao,
       p.unidade, i.quantidade, i.valor_unitario, ROUND(i.quantidade * i.valor_unitario, 2)
FROM ordem_servico AS o JOIN item_peca AS i ON i.numero_os = o.numero_os
JOIN peca AS p ON p.id_peca = i.id_peca
ORDER BY numero_os, classe, codigo;

-- Q14 | Qual é o valor total de cada OS?
-- Objetivo: Conferir o valor inclusive de orçamentos cancelados.
-- Grão: OS.
-- Técnica: A view agrega cada classe antes da junção.
SELECT o.numero_os, o.situacao, v.valor_total
FROM ordem_servico AS o JOIN vw_valores_os AS v ON v.numero_os = o.numero_os
ORDER BY o.numero_os;

-- Q15 | Como se divide o valor da OS?
-- Objetivo: Detalhar trabalho e material.
-- Grão: OS.
-- Técnica: A ausência de peças corresponde a zero na view.
SELECT numero_os, valor_servicos, valor_pecas, valor_total
FROM vw_valores_os ORDER BY numero_os;

-- Q16 | Qual é o valor dos trabalhos concluídos por mês?
-- Objetivo: Acompanhar o valor operacional.
-- Grão: mês de conclusão.
-- Técnica: Agrupa pelo término técnico, sem presumir pagamento.
SELECT DATE_FORMAT(o.concluido_em, '%Y-%m') AS mes, COUNT(*) AS ordens,
       SUM(v.valor_total) AS valor
FROM ordem_servico AS o JOIN vw_valores_os AS v ON v.numero_os = o.numero_os
WHERE o.situacao IN ('CONCLUIDA','ENTREGUE')
GROUP BY DATE_FORMAT(o.concluido_em, '%Y-%m')
ORDER BY mes;

-- Q17 | Qual é o ticket médio concluído?
-- Objetivo: Comparar média e extremos.
-- Grão: toda a população finalizada.
-- Técnica: Cada OS possui o mesmo peso.
SELECT COUNT(*) AS ordens, ROUND(AVG(v.valor_total), 2) AS ticket_medio,
       MIN(v.valor_total) AS minimo, MAX(v.valor_total) AS maximo
FROM ordem_servico AS o JOIN vw_valores_os AS v ON v.numero_os = o.numero_os
WHERE o.situacao IN ('CONCLUIDA','ENTREGUE');

-- Q18 | Quem acumula maior valor em atendimentos concluídos?
-- Objetivo: Identificar concentração de valor.
-- Grão: solicitante.
-- Técnica: Atribui cada visita ao responsável registrado na época.
SELECT c.id_cliente, c.nome, COUNT(*) AS ordens, SUM(v.valor_total) AS acumulado
FROM cliente AS c JOIN ordem_servico AS o ON o.id_cliente = c.id_cliente
JOIN vw_valores_os AS v ON v.numero_os = o.numero_os
WHERE o.situacao IN ('CONCLUIDA','ENTREGUE')
GROUP BY c.id_cliente, c.nome ORDER BY acumulado DESC, c.id_cliente;

-- Q19 | Qual a participação de mão de obra e materiais nas conclusões?
-- Objetivo: Medir a composição do valor consolidado.
-- Grão: toda a população finalizada.
-- Técnica: A razão de somas usa o mesmo denominador, protegido contra zero.
SELECT ROUND(100 * SUM(v.valor_servicos) / NULLIF(SUM(v.valor_total), 0), 2) AS pct_servicos,
       ROUND(100 * SUM(v.valor_pecas) / NULLIF(SUM(v.valor_total), 0), 2) AS pct_pecas
FROM ordem_servico AS o JOIN vw_valores_os AS v ON v.numero_os = o.numero_os
WHERE o.situacao IN ('CONCLUIDA','ENTREGUE');

-- Q20 | Quantas ordens foram atribuídas e concluídas por equipe?
-- Objetivo: Distinguir atribuição de término.
-- Grão: equipe.
-- Técnica: Contagem condicional sem juntar a escala de mecânicos.
SELECT e.id_equipe, e.nome, COUNT(o.numero_os) AS atribuidas,
       SUM(CASE WHEN o.situacao IN ('CONCLUIDA','ENTREGUE') THEN 1 ELSE 0 END) AS finalizadas
FROM equipe AS e LEFT JOIN ordem_servico AS o ON o.id_equipe = e.id_equipe
GROUP BY e.id_equipe, e.nome ORDER BY atribuidas DESC, e.id_equipe;

-- Q21 | Quanto tempo leva a conclusão?
-- Objetivo: Distinguir tempo total de execução técnica.
-- Grão: conjunto de atendimentos finalizados.
-- Técnica: Converte segundos em horas após calcular a média.
SELECT ROUND(AVG(TIMESTAMPDIFF(SECOND, emitida_em, concluido_em)) / 3600, 2) AS horas_desde_emissao,
       ROUND(AVG(TIMESTAMPDIFF(SECOND, iniciado_em, concluido_em)) / 3600, 2) AS horas_desde_inicio
FROM ordem_servico WHERE situacao IN ('CONCLUIDA','ENTREGUE');

-- Q22 | Quais ordens foram concluídas com atraso?
-- Objetivo: Localizar violações do prazo técnico.
-- Grão: OS atrasada.
-- Técnica: Compara instantes completos e mede minutos.
SELECT numero_os, conclusao_prevista, concluido_em,
       TIMESTAMPDIFF(MINUTE, conclusao_prevista, concluido_em) AS minutos_atraso
FROM ordem_servico
WHERE situacao IN ('CONCLUIDA','ENTREGUE') AND concluido_em > conclusao_prevista
ORDER BY minutos_atraso DESC, numero_os;

-- Q23 | Qual percentual foi concluído no prazo?
-- Objetivo: Medir pontualidade.
-- Grão: conjunto de conclusões.
-- Técnica: Igualdade com o instante limite conta como pontual.
SELECT COUNT(*) AS concluidas, SUM(concluido_em <= conclusao_prevista) AS no_prazo,
       ROUND(100 * AVG(concluido_em <= conclusao_prevista), 2) AS percentual
FROM ordem_servico WHERE situacao IN ('CONCLUIDA','ENTREGUE');

-- Q24 | Qual equipe tem mais atendimentos finalizados?
-- Objetivo: Identificar a liderança por volume.
-- Grão: equipe líder.
-- Técnica: RANK retorna todas as equipes empatadas na primeira colocação.
WITH ranking AS (
    SELECT id_equipe, COUNT(*) AS ordens, RANK() OVER (ORDER BY COUNT(*) DESC) AS posicao
    FROM ordem_servico WHERE situacao IN ('CONCLUIDA','ENTREGUE')
    GROUP BY id_equipe
)
SELECT e.id_equipe, e.nome, r.ordens
FROM ranking AS r JOIN equipe AS e ON e.id_equipe = r.id_equipe
WHERE r.posicao = 1 ORDER BY e.id_equipe;

-- Q25 | Como evoluem quantidade e valor mensais?
-- Objetivo: Comparar períodos com conclusões.
-- Grão: mês de conclusão.
-- Técnica: LAG compara com o mês observado anterior. O primeiro não tem base.
WITH mensal AS (
    SELECT DATE_FORMAT(o.concluido_em, '%Y-%m') AS mes, COUNT(*) AS ordens,
           SUM(v.valor_total) AS valor
    FROM ordem_servico AS o JOIN vw_valores_os AS v ON v.numero_os = o.numero_os
    WHERE o.situacao IN ('CONCLUIDA','ENTREGUE')
    GROUP BY DATE_FORMAT(o.concluido_em, '%Y-%m')
)
SELECT mes, ordens, valor, ordens - LAG(ordens) OVER (ORDER BY mes) AS variacao_ordens,
       valor - LAG(valor) OVER (ORDER BY mes) AS variacao_valor
FROM mensal ORDER BY mes;
