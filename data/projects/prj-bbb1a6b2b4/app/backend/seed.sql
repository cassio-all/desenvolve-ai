-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bbb1a6b2b4
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-1207', 'Ana Usuario', 'cancelado', 62.07, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-1472', 'Bruno Usuario', 'ativo', 134.72, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-4809', 'Carla Usuario', 'pendente', 388.09, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-8813', 'Diego Usuario', 'pendente', 88.13, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-2703', 'Elena Usuario', 'cancelado', 17.03, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-1332', 'Fábio Usuario', 'ativo', 123.32, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-8886', 'Gisele Usuario', 'concluido', 448.86, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-3882', 'Hugo Usuario', 'concluido', 88.82, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-7080', 'Ana Item', 'ativo', 110.8, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-3273', 'Bruno Item', 'pendente', 172.73, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-3113', 'Carla Item', 'pendente', 241.13, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-4437', 'Diego Item', 'pendente', 174.37, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-1290', 'Elena Item', 'concluido', 52.9, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-6413', 'Fábio Item', 'pendente', 374.13, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-1884', 'Gisele Item', 'ativo', 48.84, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-9356', 'Hugo Item', 'ativo', 313.56, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-6523', 'Ana Transacao', 'cancelado', 505.23, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-99523', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-3762', 'Bruno Transacao', 'concluido', 317.62, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-30762', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-1796', 'Carla Transacao', 'ativo', 127.96, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-61796', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-7588', 'Diego Transacao', 'ativo', 185.88, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-67588', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-4467', 'Elena Transacao', 'cancelado', 314.67, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-80467', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1944', 'Fábio Transacao', 'ativo', 419.44, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-40944', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-7522', 'Gisele Transacao', 'concluido', 175.22, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-66522', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-1257', 'Hugo Transacao', 'pendente', 142.57, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-bbb1a6b2b4', 'REF-13257', 'alta');
