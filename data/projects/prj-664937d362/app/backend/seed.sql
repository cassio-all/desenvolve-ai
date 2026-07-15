-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-664937d362
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-5133', 'Ana Usuario', 'pendente', 321.33, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-664937d362', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-5572', 'Bruno Usuario', 'ativo', 445.72, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-664937d362', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-8155', 'Carla Usuario', 'cancelado', 231.55, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-664937d362', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-4293', 'Diego Usuario', 'pendente', 262.93, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-664937d362', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-2161', 'Elena Usuario', 'pendente', 381.61, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-664937d362', 'elena.usuario5@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-1607', 'Fábio Usuario', 'cancelado', 266.07, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-664937d362', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7790', 'Gisele Usuario', 'concluido', 307.9, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-664937d362', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-7602', 'Hugo Usuario', 'concluido', 146.02, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-664937d362', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-5855', 'Ana Item', 'cancelado', 178.55, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-2556', 'Bruno Item', 'ativo', 325.56, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-1715', 'Carla Item', 'cancelado', 47.15, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3630', 'Diego Item', 'concluido', 346.3, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-2992', 'Elena Item', 'ativo', 429.92, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-1741', 'Fábio Item', 'pendente', 137.41, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-9346', 'Gisele Item', 'concluido', 123.46, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-664937d362');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-9214', 'Hugo Item', 'concluido', 232.14, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-664937d362');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-7946', 'Ana Transacao', 'concluido', 419.46, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-40946', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-4321', 'Bruno Transacao', 'pendente', 103.21, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-59321', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-6243', 'Carla Transacao', 'cancelado', 132.43, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-12243', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-9694', 'Diego Transacao', 'concluido', 346.94, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-33694', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-5431', 'Elena Transacao', 'cancelado', 94.31, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-08431', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-9533', 'Fábio Transacao', 'pendente', 295.33, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-28533', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-6083', 'Gisele Transacao', 'cancelado', 30.83, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-52083', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-4170', 'Hugo Transacao', 'concluido', 201.7, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-664937d362', 'REF-19170', 'alta');
