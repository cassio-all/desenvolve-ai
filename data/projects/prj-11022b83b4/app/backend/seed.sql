-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-11022b83b4
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-6853', 'Ana Usuario', 'pendente', 498.53, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-11022b83b4', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-4299', 'Bruno Usuario', 'cancelado', 322.99, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-11022b83b4', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-6773', 'Carla Usuario', 'pendente', 327.73, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-11022b83b4', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-1975', 'Diego Usuario', 'cancelado', 219.75, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-11022b83b4', 'diego.usuario4@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-8535', 'Elena Usuario', 'cancelado', 435.35, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-11022b83b4', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-4076', 'Fábio Usuario', 'ativo', 200.76, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-11022b83b4', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-2900', 'Gisele Usuario', 'ativo', 189.0, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-11022b83b4', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-6452', 'Hugo Usuario', 'ativo', 364.52, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-11022b83b4', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-1645', 'Ana Item', 'pendente', 156.45, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6187', 'Bruno Item', 'cancelado', 281.87, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-6573', 'Carla Item', 'pendente', 295.73, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-8524', 'Diego Item', 'ativo', 95.24, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-7256', 'Elena Item', 'ativo', 262.56, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5082', 'Fábio Item', 'concluido', 210.82, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-3470', 'Gisele Item', 'concluido', 484.7, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-11022b83b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-3418', 'Hugo Item', 'concluido', 74.18, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-11022b83b4');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-4929', 'Ana Transacao', 'pendente', 349.29, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-33929', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-6812', 'Bruno Transacao', 'ativo', 398.12, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-38812', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7725', 'Carla Transacao', 'pendente', 387.25, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-37725', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-1578', 'Diego Transacao', 'concluido', 395.78, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-88578', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-7149', 'Elena Transacao', 'pendente', 361.49, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-85149', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1911', 'Fábio Transacao', 'cancelado', 429.11, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-41911', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4567', 'Gisele Transacao', 'cancelado', 385.67, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-37567', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-8196', 'Hugo Transacao', 'ativo', 161.96, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-11022b83b4', 'REF-15196', 'alta');
