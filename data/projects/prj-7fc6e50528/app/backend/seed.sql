-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7fc6e50528
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-2547', 'Ana Usuario', 'cancelado', 155.47, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-5287', 'Bruno Usuario', 'cancelado', 462.87, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-8486', 'Carla Usuario', 'concluido', 234.86, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'carla.usuario3@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-5967', 'Diego Usuario', 'cancelado', 509.67, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'diego.usuario4@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-1678', 'Elena Usuario', 'concluido', 316.78, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'elena.usuario5@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-5360', 'Fábio Usuario', 'ativo', 353.6, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-3360', 'Gisele Usuario', 'ativo', 343.6, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-5357', 'Hugo Usuario', 'pendente', 53.57, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'hugo.usuario8@exemplo.local', 'operador');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-4310', 'Ana Item', 'concluido', 353.1, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6717', 'Bruno Item', 'pendente', 87.17, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-3744', 'Carla Item', 'ativo', 47.44, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3253', 'Diego Item', 'pendente', 352.53, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-2606', 'Elena Item', 'concluido', 66.06, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-4310', 'Fábio Item', 'concluido', 313.1, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-7051', 'Gisele Item', 'cancelado', 420.51, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-7fc6e50528');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-2007', 'Hugo Item', 'cancelado', 460.07, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-7fc6e50528');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-1791', 'Ana Transacao', 'cancelado', 97.91, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-58791', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-1530', 'Bruno Transacao', 'concluido', 335.3, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-32530', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-4969', 'Carla Transacao', 'pendente', 179.69, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-16969', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-7396', 'Diego Transacao', 'ativo', 203.96, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-19396', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-9315', 'Elena Transacao', 'cancelado', 93.15, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-58315', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-7303', 'Fábio Transacao', 'cancelado', 123.03, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-11303', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-6778', 'Gisele Transacao', 'concluido', 337.78, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-82778', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-2044', 'Hugo Transacao', 'ativo', 130.44, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-7fc6e50528', 'REF-62044', 'baixa');
