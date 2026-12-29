-- Carga determinística para tabelas vazias. Interromper no primeiro erro.
USE oficina_mecanica;
SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO cliente (id_cliente, nome) VALUES
    (1, 'Cliente Oficina 01'),
    (2, 'Cliente Oficina 02'),
    (3, 'Cliente Oficina 03'),
    (4, 'Cliente Oficina 04'),
    (5, 'Cliente Oficina 05'),
    (6, 'Cliente Oficina 06'),
    (7, 'Cliente Oficina 07'),
    (8, 'Cliente Oficina 08'),
    (9, 'Cliente Oficina 09'),
    (10, 'Cliente Oficina 10'),
    (11, 'Cliente Oficina 11'),
    (12, 'Cliente Oficina 12'),
    (13, 'Cliente Oficina 13'),
    (14, 'Cliente Oficina 14'),
    (15, 'Cliente Oficina 15'),
    (16, 'Cliente Oficina 16'),
    (17, 'Cliente Oficina 17'),
    (18, 'Cliente Oficina 18'),
    (19, 'Cliente Oficina 19'),
    (20, 'Cliente Oficina 20');

INSERT INTO veiculo (id_veiculo, placa, modelo) VALUES
    (1, 'ZZZ0001', 'Modelo Demo 2'),
    (2, 'ZZZ0002', 'Modelo Demo 3'),
    (3, 'ZZZ0003', 'Modelo Demo 4'),
    (4, 'ZZZ0004', 'Modelo Demo 5'),
    (5, 'ZZZ0005', 'Modelo Demo 6'),
    (6, 'ZZZ0006', 'Modelo Demo 1'),
    (7, 'ZZZ0007', 'Modelo Demo 2'),
    (8, 'ZZZ0008', 'Modelo Demo 3'),
    (9, 'ZZZ0009', 'Modelo Demo 4'),
    (10, 'ZZZ0010', 'Modelo Demo 5'),
    (11, 'ZZZ0011', 'Modelo Demo 6'),
    (12, 'ZZZ0012', 'Modelo Demo 1'),
    (13, 'ZZZ0013', 'Modelo Demo 2'),
    (14, 'ZZZ0014', 'Modelo Demo 3'),
    (15, 'ZZZ0015', 'Modelo Demo 4'),
    (16, 'ZZZ0016', 'Modelo Demo 5'),
    (17, 'ZZZ0017', 'Modelo Demo 6'),
    (18, 'ZZZ0018', 'Modelo Demo 1'),
    (19, 'ZZZ0019', 'Modelo Demo 2'),
    (20, 'ZZZ0020', 'Modelo Demo 3'),
    (21, 'ZZZ0021', 'Modelo Demo 4'),
    (22, 'ZZZ0022', 'Modelo Demo 5'),
    (23, 'ZZZ0023', 'Modelo Demo 6'),
    (24, 'ZZZ0024', 'Modelo Demo 1'),
    (25, 'ZZZ0025', 'Modelo Demo 2'),
    (26, 'ZZZ0026', 'Modelo Demo 3'),
    (27, 'ZZZ0027', 'Modelo Demo 4'),
    (28, 'ZZZ0028', 'Modelo Demo 5'),
    (29, 'ZZZ0029', 'Modelo Demo 6'),
    (30, 'ZZZ0030', 'Modelo Demo 1');

INSERT INTO mecanico (id_mecanico, nome, endereco, especialidade) VALUES
    (1, 'Profissional 01', 'Via Fictícia 1', 'Elétrica'),
    (2, 'Profissional 02', 'Via Fictícia 2', 'Suspensão'),
    (3, 'Profissional 03', 'Via Fictícia 3', 'Freios'),
    (4, 'Profissional 04', 'Via Fictícia 4', 'Motor'),
    (5, 'Profissional 05', 'Via Fictícia 5', 'Mecânica geral'),
    (6, 'Profissional 06', 'Via Fictícia 6', 'Elétrica'),
    (7, 'Profissional 07', 'Via Fictícia 7', 'Suspensão'),
    (8, 'Profissional 08', 'Via Fictícia 8', 'Freios'),
    (9, 'Profissional 09', 'Via Fictícia 9', 'Motor'),
    (10, 'Profissional 10', 'Via Fictícia 10', 'Mecânica geral');

INSERT INTO equipe (id_equipe, nome) VALUES
    (1, 'Âmbar'),
    (2, 'Brisa'),
    (3, 'Cobalto'),
    (4, 'Duna');

INSERT INTO equipe_mecanico (id_equipe, id_mecanico) VALUES
    (1, 1),
    (1, 2),
    (1, 3),
    (2, 3),
    (2, 4),
    (2, 5),
    (3, 5),
    (3, 6),
    (3, 7),
    (4, 7),
    (4, 8),
    (4, 9),
    (4, 10);

INSERT INTO referencia_mao_obra (id_referencia, valor) VALUES
    (1, 150),
    (2, 100),
    (3, 120),
    (4, 85),
    (5, 240),
    (6, 165),
    (7, 315),
    (8, 175),
    (9, 90),
    (10, 55);

INSERT INTO servico (id_servico, descricao, tipo, id_referencia) VALUES
    (1, 'Troca de óleo', 'CONSERTO', 1),
    (2, 'Revisão de lubrificação', 'REVISAO', 2),
    (3, 'Troca de filtros', 'CONSERTO', 3),
    (4, 'Revisão de admissão', 'REVISAO', 4),
    (5, 'Substituição de pastilhas', 'CONSERTO', 5),
    (6, 'Revisão de freios', 'REVISAO', 6),
    (7, 'Troca de correia', 'CONSERTO', 7),
    (8, 'Revisão de distribuição', 'REVISAO', 8),
    (9, 'Troca de bateria', 'CONSERTO', 9),
    (10, 'Diagnóstico elétrico', 'REVISAO', 10),
    (11, 'Troca de velas', 'CONSERTO', 1),
    (12, 'Revisão de ignição', 'REVISAO', 2),
    (13, 'Manutenção de arrefecimento', 'CONSERTO', 3),
    (14, 'Revisão de radiador', 'REVISAO', 4),
    (15, 'Troca de amortecedor', 'CONSERTO', 5),
    (16, 'Revisão de suspensão', 'REVISAO', 6),
    (17, 'Troca de palhetas', 'CONSERTO', 7),
    (18, 'Revisão de visibilidade', 'REVISAO', 8),
    (19, 'Alinhamento', 'CONSERTO', 9),
    (20, 'Balanceamento', 'REVISAO', 10);

INSERT INTO peca (id_peca, descricao, unidade, preco) VALUES
    (1, 'Óleo de motor', 'L', 80),
    (2, 'Filtro de óleo', 'UN', 40),
    (3, 'Anel de vedação', 'UN', 5),
    (4, 'Filtro de ar', 'UN', 36),
    (5, 'Filtro de cabine', 'UN', 29),
    (6, 'Presilha', 'UN', 4),
    (7, 'Pastilhas de freio', 'KIT', 190),
    (8, 'Fluido de freio', 'L', 55),
    (9, 'Kit de fixação', 'KIT', 18),
    (10, 'Correia dentada', 'UN', 120),
    (11, 'Tensor', 'UN', 95),
    (12, 'Polia', 'UN', 130),
    (13, 'Bateria', 'UN', 510),
    (14, 'Terminal', 'UN', 20),
    (15, 'Fusível', 'UN', 8),
    (16, 'Vela de ignição', 'UN', 39),
    (17, 'Cabo de vela', 'UN', 75),
    (18, 'Bobina', 'UN', 110),
    (19, 'Aditivo', 'L', 31),
    (20, 'Mangueira', 'UN', 48),
    (21, 'Abraçadeira', 'UN', 6),
    (22, 'Amortecedor', 'UN', 270),
    (23, 'Coxim', 'UN', 80),
    (24, 'Batente', 'UN', 55),
    (25, 'Palheta dianteira', 'UN', 60),
    (26, 'Palheta traseira', 'UN', 45),
    (27, 'Limpador de vidro', 'L', 10.01),
    (28, 'Bujão', 'UN', 9),
    (29, 'Lâmpada', 'UN', 22),
    (30, 'Retrovisor', 'UN', 210);

INSERT INTO ordem_servico (numero_os, id_cliente, id_veiculo, id_equipe, emitida_em, conclusao_prevista, entrega_prevista, situacao, decisao, decidido_em, iniciado_em, concluido_em, entregue_em) VALUES
    (1, 1, 1, 1, '2026-01-03 08:00:00', '2026-01-05 08:00:00', '2026-01-07 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (2, 2, 2, 2, '2026-01-06 08:00:00', '2026-01-08 08:00:00', '2026-01-10 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (3, 3, 3, 3, '2026-01-09 08:00:00', '2026-01-11 08:00:00', '2026-01-13 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (4, 4, 4, 1, '2026-01-12 08:00:00', '2026-01-14 08:00:00', '2026-01-16 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (5, 5, 5, 2, '2026-01-15 08:00:00', '2026-01-17 08:00:00', '2026-01-19 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (6, 6, 6, 4, '2026-01-18 08:00:00', '2026-01-20 08:00:00', '2026-01-22 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (7, 7, 7, 1, '2026-01-21 08:00:00', '2026-01-23 08:00:00', '2026-01-25 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (8, 8, 8, 3, '2026-01-24 08:00:00', '2026-01-26 08:00:00', '2026-01-28 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (9, 9, 9, 1, '2026-01-27 08:00:00', '2026-01-29 08:00:00', '2026-01-31 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (10, 10, 10, 2, '2026-01-30 08:00:00', '2026-02-01 08:00:00', '2026-02-03 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (11, 11, 11, 1, '2026-02-02 08:00:00', '2026-02-04 08:00:00', '2026-02-06 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (12, 12, 12, 2, '2026-02-05 08:00:00', '2026-02-07 08:00:00', '2026-02-09 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (13, 13, 13, 3, '2026-02-08 08:00:00', '2026-02-10 08:00:00', '2026-02-12 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (14, 14, 14, 1, '2026-02-11 08:00:00', '2026-02-13 08:00:00', '2026-02-15 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (15, 15, 15, 2, '2026-02-14 08:00:00', '2026-02-16 08:00:00', '2026-02-18 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (16, 16, 16, 4, '2026-02-17 08:00:00', '2026-02-19 08:00:00', '2026-02-21 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (17, 17, 17, 1, '2026-02-20 08:00:00', '2026-02-22 08:00:00', '2026-02-24 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (18, 18, 18, 3, '2026-02-23 08:00:00', '2026-02-25 08:00:00', '2026-02-27 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (19, 1, 19, 1, '2026-02-26 08:00:00', '2026-02-28 08:00:00', '2026-03-02 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (20, 2, 20, 2, '2026-03-01 08:00:00', '2026-03-03 08:00:00', '2026-03-05 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (21, 3, 21, 1, '2026-03-04 08:00:00', '2026-03-06 08:00:00', '2026-03-08 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (22, 4, 22, 2, '2026-03-07 08:00:00', '2026-03-09 08:00:00', '2026-03-11 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (23, 5, 23, 3, '2026-03-10 08:00:00', '2026-03-12 08:00:00', '2026-03-14 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (24, 6, 24, 1, '2026-03-13 08:00:00', '2026-03-15 08:00:00', '2026-03-17 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (25, 7, 25, 2, '2026-03-16 08:00:00', '2026-03-18 08:00:00', '2026-03-20 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (26, 8, 26, 4, '2026-03-19 08:00:00', '2026-03-21 08:00:00', '2026-03-23 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (27, 9, 27, 1, '2026-03-22 08:00:00', '2026-03-24 08:00:00', '2026-03-26 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (28, 10, 28, 3, '2026-03-25 08:00:00', '2026-03-27 08:00:00', '2026-03-29 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (29, 5, 1, 1, '2026-03-28 08:00:00', '2026-03-30 08:00:00', '2026-04-01 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (30, 6, 2, 2, '2026-03-31 08:00:00', '2026-04-02 08:00:00', '2026-04-04 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (31, 7, 3, 1, '2026-04-03 08:00:00', '2026-04-05 08:00:00', '2026-04-07 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (32, 8, 4, 2, '2026-04-06 08:00:00', '2026-04-08 08:00:00', '2026-04-10 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (33, 9, 5, 3, '2026-04-09 08:00:00', '2026-04-11 08:00:00', '2026-04-13 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (34, 10, 6, 1, '2026-04-12 08:00:00', '2026-04-14 08:00:00', '2026-04-16 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (35, 11, 7, 2, '2026-04-15 08:00:00', '2026-04-17 08:00:00', '2026-04-19 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (36, 12, 8, 4, '2026-04-18 08:00:00', '2026-04-20 08:00:00', '2026-04-22 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (37, 13, 9, 1, '2026-04-21 08:00:00', '2026-04-23 08:00:00', '2026-04-25 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (38, 14, 10, 3, '2026-04-24 08:00:00', '2026-04-26 08:00:00', '2026-04-28 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (39, 15, 11, 1, '2026-04-27 08:00:00', '2026-04-29 08:00:00', '2026-05-01 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (40, 16, 12, 2, '2026-04-30 08:00:00', '2026-05-02 08:00:00', '2026-05-04 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (41, 17, 13, 1, '2026-05-03 08:00:00', '2026-05-05 08:00:00', '2026-05-07 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (42, 18, 14, 2, '2026-05-06 08:00:00', '2026-05-08 08:00:00', '2026-05-10 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (43, 1, 15, 3, '2026-05-09 08:00:00', '2026-05-11 08:00:00', '2026-05-13 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (44, 2, 16, 1, '2026-05-12 08:00:00', '2026-05-14 08:00:00', '2026-05-16 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (45, 3, 17, 2, '2026-05-15 08:00:00', '2026-05-17 08:00:00', '2026-05-19 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (46, 4, 18, 4, '2026-05-18 08:00:00', '2026-05-20 08:00:00', '2026-05-22 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (47, 5, 19, 1, '2026-05-21 08:00:00', '2026-05-23 08:00:00', '2026-05-25 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (48, 6, 20, 3, '2026-05-24 08:00:00', '2026-05-26 08:00:00', '2026-05-28 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (49, 7, 21, 1, '2026-05-27 08:00:00', '2026-05-29 08:00:00', '2026-05-31 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL),
    (50, 8, 22, 2, '2026-05-30 08:00:00', '2026-06-01 08:00:00', '2026-06-03 08:00:00', 'EM_AVALIACAO', NULL, NULL, NULL, NULL, NULL);

INSERT INTO item_servico (numero_os, id_servico, quantidade, valor_unitario) VALUES
    (1, 1, 1, 150),
    (1, 2, 1, 100),
    (2, 3, 1, 120),
    (2, 4, 1, 85),
    (3, 5, 1, 240),
    (3, 6, 1, 165),
    (4, 7, 1, 315),
    (4, 8, 1, 175),
    (5, 9, 1, 90),
    (5, 10, 1, 55),
    (6, 11, 1, 150),
    (6, 12, 1, 100),
    (7, 13, 1, 120),
    (7, 14, 1, 85),
    (8, 15, 2, 240),
    (8, 16, 1, 165),
    (9, 17, 1, 315),
    (9, 18, 1, 175),
    (10, 1, 1, 150),
    (10, 2, 1, 100),
    (11, 3, 1, 120),
    (11, 4, 1, 85),
    (12, 5, 1, 240),
    (12, 6, 1, 165),
    (13, 7, 1, 315),
    (13, 8, 1, 175),
    (14, 9, 1, 90),
    (14, 10, 1, 55),
    (15, 11, 1, 150),
    (15, 12, 1, 100),
    (16, 13, 1, 120),
    (16, 14, 1, 85),
    (17, 15, 2, 240),
    (17, 16, 1, 165),
    (18, 17, 1, 315),
    (18, 18, 1, 175),
    (19, 1, 1, 150),
    (19, 2, 1, 100),
    (20, 3, 1, 120),
    (20, 4, 1, 85),
    (21, 5, 1, 240),
    (21, 6, 1, 165),
    (22, 7, 1, 315),
    (22, 8, 1, 175),
    (23, 9, 1, 90),
    (23, 10, 1, 55),
    (24, 11, 1, 150),
    (24, 12, 1, 100),
    (25, 13, 1, 120),
    (25, 14, 1, 85),
    (26, 15, 2, 240),
    (26, 16, 1, 165),
    (27, 17, 1, 315),
    (27, 18, 1, 175),
    (28, 1, 1, 150),
    (28, 2, 1, 100),
    (29, 3, 1, 120),
    (29, 4, 1, 85),
    (30, 5, 1, 240),
    (30, 6, 1, 165),
    (31, 7, 1, 315),
    (31, 8, 1, 175),
    (32, 9, 1, 90),
    (32, 10, 1, 55),
    (33, 11, 1, 150),
    (33, 12, 1, 100),
    (34, 13, 1, 120),
    (34, 14, 1, 85),
    (35, 15, 2, 240),
    (35, 16, 1, 165),
    (36, 17, 1, 315),
    (36, 18, 1, 175),
    (37, 1, 1, 150),
    (37, 2, 1, 100),
    (38, 3, 1, 120),
    (38, 4, 1, 85),
    (39, 5, 1, 240),
    (39, 6, 1, 165),
    (40, 7, 1, 315),
    (40, 8, 1, 175),
    (41, 9, 1, 90),
    (41, 10, 1, 55),
    (42, 11, 1, 150),
    (42, 12, 1, 100),
    (43, 13, 1, 120),
    (43, 14, 1, 85),
    (44, 15, 2, 240),
    (44, 16, 1, 165),
    (45, 17, 1, 315),
    (45, 18, 1, 175),
    (46, 1, 1, 150),
    (46, 2, 1, 100),
    (47, 3, 1, 120),
    (47, 4, 1, 85),
    (48, 5, 1, 240),
    (48, 6, 1, 165),
    (49, 7, 1, 315),
    (49, 8, 1, 175),
    (50, 9, 1, 90),
    (50, 10, 1, 55);

INSERT INTO item_peca (numero_os, id_peca, quantidade, valor_unitario) VALUES
    (1, 1, 2, 80),
    (1, 2, 1, 40),
    (2, 4, 1, 36),
    (2, 5, 1, 29),
    (2, 6, 1, 4),
    (2, 28, 1, 9),
    (3, 7, 1, 190),
    (3, 8, 0.75, 55),
    (3, 9, 1, 18),
    (4, 10, 1, 120),
    (4, 11, 1, 95),
    (4, 12, 1, 130),
    (6, 16, 4, 39),
    (6, 17, 1, 75),
    (6, 18, 1, 110),
    (7, 19, 1.5, 31),
    (7, 20, 1, 48),
    (7, 21, 1, 6),
    (8, 22, 2, 270),
    (8, 23, 1, 80),
    (8, 24, 1, 55),
    (9, 25, 1, 60),
    (9, 26, 1, 45),
    (9, 27, 0.5, 10.01),
    (11, 4, 1, 36),
    (11, 5, 1, 29),
    (11, 6, 1, 4),
    (12, 7, 1, 190),
    (12, 8, 0.75, 55),
    (12, 9, 1, 18),
    (13, 10, 1, 120),
    (13, 11, 1, 95),
    (13, 12, 1, 130),
    (14, 13, 1, 510),
    (14, 14, 1, 20),
    (14, 15, 1, 8),
    (16, 19, 1.5, 31),
    (16, 20, 1, 48),
    (16, 21, 1, 6),
    (17, 22, 2, 270),
    (17, 23, 1, 80),
    (17, 24, 1, 55),
    (18, 25, 1, 60),
    (18, 26, 1, 45),
    (18, 27, 0.5, 10.01),
    (19, 1, 2, 80),
    (19, 2, 1, 40),
    (19, 3, 1, 5),
    (21, 7, 1, 190),
    (21, 8, 0.75, 55),
    (21, 9, 1, 18),
    (22, 10, 1, 120),
    (22, 11, 1, 95),
    (22, 12, 1, 130),
    (23, 13, 1, 510),
    (23, 14, 1, 20),
    (23, 15, 1, 8),
    (24, 16, 4, 39),
    (24, 17, 1, 75),
    (24, 18, 1, 110),
    (26, 22, 2, 270),
    (26, 23, 1, 80),
    (26, 24, 1, 55),
    (27, 25, 1, 60),
    (27, 26, 1, 45),
    (27, 27, 0.5, 10.01),
    (28, 1, 2, 80),
    (28, 2, 1, 40),
    (28, 3, 1, 5),
    (29, 4, 1, 36),
    (29, 5, 1, 29),
    (29, 6, 1, 4),
    (31, 10, 1, 120),
    (31, 11, 1, 95),
    (31, 12, 1, 130),
    (32, 13, 1, 510),
    (32, 14, 1, 20),
    (32, 15, 1, 8),
    (33, 16, 4, 39),
    (33, 17, 1, 75),
    (33, 18, 1, 110),
    (34, 19, 1.5, 31),
    (34, 20, 1, 48),
    (34, 21, 1, 6),
    (36, 25, 1, 60),
    (36, 26, 1, 45),
    (36, 27, 0.5, 10.01),
    (37, 1, 2, 80),
    (37, 2, 1, 40),
    (37, 3, 1, 5),
    (38, 4, 1, 36),
    (38, 5, 1, 29),
    (38, 6, 1, 4),
    (39, 7, 1, 190),
    (39, 8, 0.75, 55),
    (39, 9, 1, 18),
    (41, 13, 1, 510),
    (41, 14, 1, 20),
    (41, 15, 1, 8),
    (42, 16, 4, 39),
    (42, 17, 1, 75),
    (42, 18, 1, 110),
    (43, 19, 1.5, 31),
    (43, 20, 1, 48),
    (43, 21, 1, 6),
    (44, 22, 2, 270),
    (44, 23, 1, 80),
    (44, 24, 1, 55),
    (46, 1, 2, 80),
    (46, 2, 1, 40),
    (46, 3, 1, 5),
    (47, 4, 1, 36),
    (47, 5, 1, 29),
    (47, 6, 1, 4),
    (48, 7, 1, 190),
    (48, 8, 0.75, 55),
    (48, 9, 1, 18),
    (49, 10, 1, 120),
    (49, 11, 1, 95),
    (49, 12, 1, 130);

-- Encaminhamento do orçamento. As OS 48 a 50 ficam em avaliação.
UPDATE ordem_servico SET situacao = 'AGUARDANDO_AUTORIZACAO' WHERE numero_os BETWEEN 1 AND 47;

-- O solicitante decide. As OS 45 a 47 continuam aguardando resposta.
CALL registrar_decisao(1, 1, 'AUTORIZADA', '2026-01-03 10:00:00');
CALL registrar_decisao(2, 2, 'AUTORIZADA', '2026-01-06 10:00:00');
CALL registrar_decisao(3, 3, 'AUTORIZADA', '2026-01-09 10:00:00');
CALL registrar_decisao(4, 4, 'AUTORIZADA', '2026-01-12 10:00:00');
CALL registrar_decisao(5, 5, 'AUTORIZADA', '2026-01-15 10:00:00');
CALL registrar_decisao(6, 6, 'AUTORIZADA', '2026-01-18 10:00:00');
CALL registrar_decisao(7, 7, 'AUTORIZADA', '2026-01-21 10:00:00');
CALL registrar_decisao(8, 8, 'AUTORIZADA', '2026-01-24 10:00:00');
CALL registrar_decisao(9, 9, 'AUTORIZADA', '2026-01-27 10:00:00');
CALL registrar_decisao(10, 10, 'AUTORIZADA', '2026-01-30 10:00:00');
CALL registrar_decisao(11, 11, 'AUTORIZADA', '2026-02-02 10:00:00');
CALL registrar_decisao(12, 12, 'AUTORIZADA', '2026-02-05 10:00:00');
CALL registrar_decisao(13, 13, 'AUTORIZADA', '2026-02-08 10:00:00');
CALL registrar_decisao(14, 14, 'AUTORIZADA', '2026-02-11 10:00:00');
CALL registrar_decisao(15, 15, 'AUTORIZADA', '2026-02-14 10:00:00');
CALL registrar_decisao(16, 16, 'AUTORIZADA', '2026-02-17 10:00:00');
CALL registrar_decisao(17, 17, 'AUTORIZADA', '2026-02-20 10:00:00');
CALL registrar_decisao(18, 18, 'AUTORIZADA', '2026-02-23 10:00:00');
CALL registrar_decisao(19, 1, 'AUTORIZADA', '2026-02-26 10:00:00');
CALL registrar_decisao(20, 2, 'AUTORIZADA', '2026-03-01 10:00:00');
CALL registrar_decisao(21, 3, 'AUTORIZADA', '2026-03-04 10:00:00');
CALL registrar_decisao(22, 4, 'AUTORIZADA', '2026-03-07 10:00:00');
CALL registrar_decisao(23, 5, 'AUTORIZADA', '2026-03-10 10:00:00');
CALL registrar_decisao(24, 6, 'AUTORIZADA', '2026-03-13 10:00:00');
CALL registrar_decisao(25, 7, 'AUTORIZADA', '2026-03-16 10:00:00');
CALL registrar_decisao(26, 8, 'AUTORIZADA', '2026-03-19 10:00:00');
CALL registrar_decisao(27, 9, 'AUTORIZADA', '2026-03-22 10:00:00');
CALL registrar_decisao(28, 10, 'AUTORIZADA', '2026-03-25 10:00:00');
CALL registrar_decisao(29, 5, 'AUTORIZADA', '2026-03-28 10:00:00');
CALL registrar_decisao(30, 6, 'AUTORIZADA', '2026-03-31 10:00:00');
CALL registrar_decisao(31, 7, 'AUTORIZADA', '2026-04-03 10:00:00');
CALL registrar_decisao(32, 8, 'AUTORIZADA', '2026-04-06 10:00:00');
CALL registrar_decisao(33, 9, 'AUTORIZADA', '2026-04-09 10:00:00');
CALL registrar_decisao(34, 10, 'AUTORIZADA', '2026-04-12 10:00:00');
CALL registrar_decisao(35, 11, 'AUTORIZADA', '2026-04-15 10:00:00');
CALL registrar_decisao(36, 12, 'AUTORIZADA', '2026-04-18 10:00:00');
CALL registrar_decisao(37, 13, 'AUTORIZADA', '2026-04-21 10:00:00');
CALL registrar_decisao(38, 14, 'AUTORIZADA', '2026-04-24 10:00:00');
CALL registrar_decisao(39, 15, 'AUTORIZADA', '2026-04-27 10:00:00');
CALL registrar_decisao(40, 16, 'AUTORIZADA', '2026-04-30 10:00:00');
CALL registrar_decisao(41, 17, 'AUTORIZADA', '2026-05-03 10:00:00');
CALL registrar_decisao(42, 18, 'RECUSADA', '2026-05-06 10:00:00');
CALL registrar_decisao(43, 1, 'RECUSADA', '2026-05-09 10:00:00');
CALL registrar_decisao(44, 2, 'RECUSADA', '2026-05-12 10:00:00');

-- OS 39 a 41 estão autorizadas e 35 a 38 seguem em execução.
UPDATE ordem_servico
SET situacao = 'EM_EXECUCAO', iniciado_em = emitida_em + INTERVAL 3 HOUR
WHERE numero_os BETWEEN 1 AND 38;

UPDATE ordem_servico
SET situacao = 'CONCLUIDA',
    concluido_em = TIMESTAMPADD(HOUR, IF(MOD(numero_os, 4) = 0, 55, 24), emitida_em)
WHERE numero_os BETWEEN 1 AND 34;

UPDATE ordem_servico
SET situacao = 'ENTREGUE', entregue_em = concluido_em + INTERVAL 4 HOUR
WHERE numero_os BETWEEN 1 AND 24;
COMMIT;
