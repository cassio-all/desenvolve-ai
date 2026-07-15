-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a264c16b1d
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-7627', 'Ana Usuario', 'cancelado', 396.27, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-1284', 'Bruno Usuario', 'ativo', 192.84, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-8215', 'Carla Usuario', 'cancelado', 202.15, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-7968', 'Diego Usuario', 'ativo', 109.68, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'diego.usuario4@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4572', 'Elena Usuario', 'ativo', 95.72, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-6448', 'Fábio Usuario', 'ativo', 104.48, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7314', 'Gisele Usuario', 'concluido', 63.14, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-9590', 'Hugo Usuario', 'concluido', 115.9, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-4637', 'Ana Item', 'pendente', 356.37, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-5477', 'Bruno Item', 'pendente', 454.77, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-9968', 'Carla Item', 'ativo', 429.68, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-1298', 'Diego Item', 'concluido', 242.98, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-5490', 'Elena Item', 'concluido', 504.9, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-8843', 'Fábio Item', 'cancelado', 378.43, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-1417', 'Gisele Item', 'pendente', 474.17, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-a264c16b1d');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-3899', 'Hugo Item', 'cancelado', 458.99, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-a264c16b1d');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-2642', 'Ana Transacao', 'concluido', 416.42, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-90642', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5438', 'Bruno Transacao', 'concluido', 24.38, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-51438', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-3463', 'Carla Transacao', 'cancelado', 494.63, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-98463', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-2364', 'Diego Transacao', 'ativo', 63.64, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-55364', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-2754', 'Elena Transacao', 'concluido', 177.54, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-66754', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-9932', 'Fábio Transacao', 'ativo', 339.32, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-32932', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-2943', 'Gisele Transacao', 'cancelado', 269.43, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-75943', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-8724', 'Hugo Transacao', 'ativo', 107.24, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-a264c16b1d', 'REF-59724', 'alta');
