-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3dd20a3b09
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-8576', 'Ana Usuario', 'ativo', 335.76, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'ana.usuario1@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-7870', 'Bruno Usuario', 'concluido', 498.7, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'bruno.usuario2@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-2770', 'Carla Usuario', 'concluido', 137.7, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'carla.usuario3@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-1526', 'Diego Usuario', 'concluido', 505.26, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'diego.usuario4@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4272', 'Elena Usuario', 'ativo', 422.72, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-2728', 'Fábio Usuario', 'ativo', 487.28, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-4046', 'Gisele Usuario', 'concluido', 150.46, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-7001', 'Hugo Usuario', 'pendente', 250.01, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'hugo.usuario8@exemplo.local', 'operador');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-9294', 'Ana Item', 'concluido', 212.94, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-8616', 'Bruno Item', 'ativo', 466.16, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-3974', 'Carla Item', 'concluido', 459.74, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-7504', 'Diego Item', 'ativo', 415.04, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-7693', 'Elena Item', 'pendente', 266.93, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5750', 'Fábio Item', 'concluido', 427.5, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-9375', 'Gisele Item', 'cancelado', 343.75, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-3dd20a3b09');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-1145', 'Hugo Item', 'pendente', 291.45, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-3dd20a3b09');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-9134', 'Ana Transacao', 'concluido', 181.34, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-17134', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5482', 'Bruno Transacao', 'concluido', 374.82, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-36482', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7050', 'Carla Transacao', 'concluido', 470.5, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-96050', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-1424', 'Diego Transacao', 'ativo', 264.24, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-25424', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-6226', 'Elena Transacao', 'concluido', 42.26, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-53226', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1676', 'Fábio Transacao', 'ativo', 76.76, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-56676', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-1407', 'Gisele Transacao', 'cancelado', 244.07, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-23407', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-3287', 'Hugo Transacao', 'cancelado', 262.87, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-3dd20a3b09', 'REF-75287', 'media');
