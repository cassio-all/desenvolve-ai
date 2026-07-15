-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-916b4455cf
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-1643', 'Ana Usuario', 'cancelado', 126.43, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-916b4455cf', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-3343', 'Bruno Usuario', 'cancelado', 483.43, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-916b4455cf', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-1339', 'Carla Usuario', 'cancelado', 293.39, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-916b4455cf', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-4854', 'Diego Usuario', 'concluido', 428.54, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-916b4455cf', 'diego.usuario4@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-6369', 'Elena Usuario', 'pendente', 63.69, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-916b4455cf', 'elena.usuario5@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-8699', 'Fábio Usuario', 'cancelado', 396.99, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-916b4455cf', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-8815', 'Gisele Usuario', 'cancelado', 38.15, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-916b4455cf', 'gisele.usuario7@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-3758', 'Hugo Usuario', 'concluido', 387.58, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-916b4455cf', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-4881', 'Ana Item', 'pendente', 68.81, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-3945', 'Bruno Item', 'pendente', 289.45, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-8001', 'Carla Item', 'pendente', 490.01, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-9176', 'Diego Item', 'ativo', 401.76, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-8156', 'Elena Item', 'ativo', 481.56, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-9515', 'Fábio Item', 'cancelado', 135.15, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-4500', 'Gisele Item', 'ativo', 195.0, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-916b4455cf');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-2774', 'Hugo Item', 'concluido', 137.74, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-916b4455cf');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-6519', 'Ana Transacao', 'cancelado', 185.19, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-17519', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-2424', 'Bruno Transacao', 'ativo', 314.24, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-80424', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-4301', 'Carla Transacao', 'pendente', 53.01, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-54301', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-2810', 'Diego Transacao', 'concluido', 488.1, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-97810', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-6499', 'Elena Transacao', 'cancelado', 314.99, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-30499', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1254', 'Fábio Transacao', 'concluido', 242.54, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-73254', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-9796', 'Gisele Transacao', 'ativo', 507.96, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-49796', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-9214', 'Hugo Transacao', 'concluido', 292.14, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-916b4455cf', 'REF-78214', 'baixa');
