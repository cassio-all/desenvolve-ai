-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6796a561e7
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-8690', 'Ana Usuario', 'concluido', 446.9, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-6796a561e7', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-5795', 'Bruno Usuario', 'cancelado', 77.95, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-6796a561e7', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-2584', 'Carla Usuario', 'ativo', 325.84, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-6796a561e7', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-5034', 'Diego Usuario', 'concluido', 40.34, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-6796a561e7', 'diego.usuario4@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-7076', 'Elena Usuario', 'ativo', 100.76, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-6796a561e7', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-7849', 'Fábio Usuario', 'pendente', 308.49, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-6796a561e7', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-5516', 'Gisele Usuario', 'ativo', 195.16, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-6796a561e7', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8836', 'Hugo Usuario', 'ativo', 208.36, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-6796a561e7', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-2591', 'Ana Item', 'cancelado', 445.91, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6981', 'Bruno Item', 'pendente', 179.81, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-8036', 'Carla Item', 'ativo', 110.36, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-4270', 'Diego Item', 'concluido', 292.7, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-7853', 'Elena Item', 'pendente', 58.53, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-8873', 'Fábio Item', 'pendente', 288.73, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-1583', 'Gisele Item', 'cancelado', 65.83, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-6796a561e7');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-9223', 'Hugo Item', 'cancelado', 492.23, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-6796a561e7');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-1351', 'Ana Transacao', 'cancelado', 363.51, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-35351', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-9229', 'Bruno Transacao', 'pendente', 182.29, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-67229', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-1104', 'Carla Transacao', 'ativo', 91.04, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-08104', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-5901', 'Diego Transacao', 'pendente', 399.01, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-88901', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-2529', 'Elena Transacao', 'pendente', 85.29, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-07529', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-6850', 'Fábio Transacao', 'concluido', 348.5, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-83850', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-8204', 'Gisele Transacao', 'ativo', 262.04, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-75204', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-4192', 'Hugo Transacao', 'ativo', 11.92, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-6796a561e7', 'REF-00192', 'baixa');
