-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-947c9acbb5
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-9074', 'Ana Usuario', 'concluido', 310.74, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-1930', 'Bruno Usuario', 'concluido', 219.3, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'bruno.usuario2@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-4552', 'Carla Usuario', 'ativo', 375.52, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-8150', 'Diego Usuario', 'concluido', 491.5, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'diego.usuario4@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-7084', 'Elena Usuario', 'ativo', 390.84, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-4541', 'Fábio Usuario', 'pendente', 325.41, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7239', 'Gisele Usuario', 'cancelado', 12.39, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'gisele.usuario7@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-5174', 'Hugo Usuario', 'concluido', 161.74, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-8093', 'Ana Item', 'pendente', 320.93, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-9749', 'Bruno Item', 'pendente', 327.49, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-7296', 'Carla Item', 'ativo', 292.96, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-9883', 'Diego Item', 'cancelado', 238.83, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-5864', 'Elena Item', 'ativo', 368.64, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5525', 'Fábio Item', 'pendente', 235.25, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-2166', 'Gisele Item', 'concluido', 161.66, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-947c9acbb5');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-7593', 'Hugo Item', 'pendente', 415.93, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-947c9acbb5');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-4040', 'Ana Transacao', 'ativo', 50.4, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-04040', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-3578', 'Bruno Transacao', 'concluido', 425.78, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-91578', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-5229', 'Carla Transacao', 'pendente', 472.29, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-96229', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-7877', 'Diego Transacao', 'pendente', 438.77, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-42877', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-9840', 'Elena Transacao', 'ativo', 298.4, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-78840', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-8661', 'Fábio Transacao', 'pendente', 436.61, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-92661', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4711', 'Gisele Transacao', 'cancelado', 267.11, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-25711', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-4536', 'Hugo Transacao', 'ativo', 85.36, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-947c9acbb5', 'REF-57536', 'alta');
