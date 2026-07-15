-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dae923522d
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-9221', 'Ana Usuario', 'pendente', 312.21, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-dae923522d', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-3987', 'Bruno Usuario', 'cancelado', 59.87, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-dae923522d', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-3851', 'Carla Usuario', 'cancelado', 28.51, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-dae923522d', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-2884', 'Diego Usuario', 'ativo', 88.84, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-dae923522d', 'diego.usuario4@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4630', 'Elena Usuario', 'concluido', 286.3, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-dae923522d', 'elena.usuario5@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-5619', 'Fábio Usuario', 'cancelado', 146.19, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-dae923522d', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-6010', 'Gisele Usuario', 'concluido', 490.1, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-dae923522d', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-6894', 'Hugo Usuario', 'concluido', 418.94, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-dae923522d', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-6709', 'Ana Item', 'pendente', 237.09, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-7546', 'Bruno Item', 'concluido', 355.46, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-1387', 'Carla Item', 'cancelado', 103.87, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-4977', 'Diego Item', 'pendente', 419.77, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-5976', 'Elena Item', 'ativo', 499.76, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5646', 'Fábio Item', 'concluido', 166.46, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-8205', 'Gisele Item', 'pendente', 422.05, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-dae923522d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-8303', 'Hugo Item', 'cancelado', 353.03, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-dae923522d');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-4841', 'Ana Transacao', 'pendente', 308.41, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-79841', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5067', 'Bruno Transacao', 'cancelado', 320.67, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-81067', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7116', 'Carla Transacao', 'ativo', 491.16, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-48116', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-4861', 'Diego Transacao', 'pendente', 428.61, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-41861', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-5287', 'Elena Transacao', 'cancelado', 372.87, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-86287', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-9715', 'Fábio Transacao', 'cancelado', 487.15, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-97715', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-8676', 'Gisele Transacao', 'ativo', 286.76, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-27676', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-5058', 'Hugo Transacao', 'concluido', 300.58, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-dae923522d', 'REF-79058', 'alta');
