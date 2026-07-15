-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-25e9d8fbca
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-6872', 'Ana Usuario', 'ativo', 68.72, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'ana.usuario1@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-5032', 'Bruno Usuario', 'ativo', 340.32, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-2731', 'Carla Usuario', 'cancelado', 347.31, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-9043', 'Diego Usuario', 'cancelado', 490.43, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'diego.usuario4@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-8104', 'Elena Usuario', 'ativo', 471.04, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-5137', 'Fábio Usuario', 'pendente', 31.37, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-8280', 'Gisele Usuario', 'ativo', 242.8, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8212', 'Hugo Usuario', 'ativo', 372.12, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-1880', 'Ana Item', 'ativo', 148.8, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-2185', 'Bruno Item', 'pendente', 121.85, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-2696', 'Carla Item', 'ativo', 456.96, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3939', 'Diego Item', 'cancelado', 429.39, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-3737', 'Elena Item', 'pendente', 57.37, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-4033', 'Fábio Item', 'pendente', 80.33, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-5186', 'Gisele Item', 'concluido', 201.86, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-25e9d8fbca');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-3121', 'Hugo Item', 'pendente', 371.21, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-25e9d8fbca');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-3855', 'Ana Transacao', 'cancelado', 388.55, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-87855', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-9764', 'Bruno Transacao', 'ativo', 247.64, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-23764', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7352', 'Carla Transacao', 'ativo', 213.52, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-20352', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-2350', 'Diego Transacao', 'concluido', 363.5, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-85350', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-7606', 'Elena Transacao', 'concluido', 116.06, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-60606', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-6939', 'Fábio Transacao', 'cancelado', 79.39, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-56939', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4013', 'Gisele Transacao', 'pendente', 220.13, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-71013', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-7998', 'Hugo Transacao', 'concluido', 459.98, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-25e9d8fbca', 'REF-44998', 'alta');
