-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-974718f476
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-7210', 'Ana Usuario', 'concluido', 92.1, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-974718f476', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-7280', 'Bruno Usuario', 'ativo', 312.8, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-974718f476', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-4112', 'Carla Usuario', 'ativo', 151.12, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-974718f476', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-2817', 'Diego Usuario', 'pendente', 58.17, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-974718f476', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-2163', 'Elena Usuario', 'cancelado', 131.63, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-974718f476', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-1785', 'Fábio Usuario', 'pendente', 77.85, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-974718f476', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-4964', 'Gisele Usuario', 'ativo', 139.64, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-974718f476', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-1648', 'Hugo Usuario', 'ativo', 436.48, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-974718f476', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-3954', 'Ana Item', 'concluido', 419.54, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-4901', 'Bruno Item', 'pendente', 409.01, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-3676', 'Carla Item', 'ativo', 396.76, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-1081', 'Diego Item', 'pendente', 260.81, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-1504', 'Elena Item', 'ativo', 25.04, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-2581', 'Fábio Item', 'pendente', 335.81, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-7881', 'Gisele Item', 'pendente', 328.81, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-974718f476');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-4893', 'Hugo Item', 'pendente', 168.93, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-974718f476');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-2670', 'Ana Transacao', 'concluido', 66.7, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-05670', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-8128', 'Bruno Transacao', 'ativo', 211.28, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-20128', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7401', 'Carla Transacao', 'pendente', 394.01, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-38401', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-7443', 'Diego Transacao', 'cancelado', 354.43, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-34443', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-7927', 'Elena Transacao', 'cancelado', 209.27, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-19927', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1184', 'Fábio Transacao', 'ativo', 291.84, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-28184', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-6659', 'Gisele Transacao', 'cancelado', 176.59, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-66659', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-3222', 'Hugo Transacao', 'concluido', 422.22, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-974718f476', 'REF-41222', 'alta');
