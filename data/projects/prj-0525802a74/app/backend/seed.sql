-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0525802a74
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-5136', 'Ana Usuario', 'ativo', 391.36, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-0525802a74', 'ana.usuario1@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-2575', 'Bruno Usuario', 'cancelado', 85.75, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-0525802a74', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-4192', 'Carla Usuario', 'ativo', 101.92, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-0525802a74', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-3125', 'Diego Usuario', 'pendente', 341.25, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-0525802a74', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-9555', 'Elena Usuario', 'cancelado', 475.55, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-0525802a74', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-8665', 'Fábio Usuario', 'pendente', 146.65, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-0525802a74', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-3060', 'Gisele Usuario', 'ativo', 490.6, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-0525802a74', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-7862', 'Hugo Usuario', 'concluido', 128.62, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-0525802a74', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-9652', 'Ana Item', 'ativo', 496.52, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-3710', 'Bruno Item', 'concluido', 477.1, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-9321', 'Carla Item', 'pendente', 383.21, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-4874', 'Diego Item', 'concluido', 58.74, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-7004', 'Elena Item', 'ativo', 120.04, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5341', 'Fábio Item', 'pendente', 243.41, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-6281', 'Gisele Item', 'pendente', 152.81, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-0525802a74');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-7822', 'Hugo Item', 'concluido', 318.22, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-0525802a74');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-9284', 'Ana Transacao', 'ativo', 272.84, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-76284', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-7473', 'Bruno Transacao', 'pendente', 224.73, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-21473', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-6314', 'Carla Transacao', 'concluido', 273.14, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-76314', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-6778', 'Diego Transacao', 'concluido', 187.78, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-67778', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-5832', 'Elena Transacao', 'ativo', 168.32, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-65832', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-6794', 'Fábio Transacao', 'concluido', 117.94, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-10794', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4663', 'Gisele Transacao', 'cancelado', 166.63, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-65663', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-4674', 'Hugo Transacao', 'concluido', 106.74, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-0525802a74', 'REF-59674', 'alta');
