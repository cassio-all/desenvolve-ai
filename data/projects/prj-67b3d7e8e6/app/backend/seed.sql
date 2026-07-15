-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-67b3d7e8e6
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-2067', 'Ana Usuario', 'cancelado', 140.67, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-9712', 'Bruno Usuario', 'ativo', 67.12, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-6535', 'Carla Usuario', 'cancelado', 245.35, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-1398', 'Diego Usuario', 'concluido', 253.98, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'diego.usuario4@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-6366', 'Elena Usuario', 'concluido', 493.66, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'elena.usuario5@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-9053', 'Fábio Usuario', 'pendente', 210.53, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-6005', 'Gisele Usuario', 'pendente', 170.05, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'gisele.usuario7@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8128', 'Hugo Usuario', 'ativo', 501.28, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-8185', 'Ana Item', 'pendente', 61.85, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-5599', 'Bruno Item', 'cancelado', 345.99, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-1332', 'Carla Item', 'ativo', 213.32, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3671', 'Diego Item', 'cancelado', 356.71, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-9961', 'Elena Item', 'pendente', 369.61, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-6326', 'Fábio Item', 'concluido', 333.26, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-9114', 'Gisele Item', 'concluido', 321.14, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-9048', 'Hugo Item', 'ativo', 140.48, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-67b3d7e8e6');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-8455', 'Ana Transacao', 'cancelado', 464.55, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-95455', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-4264', 'Bruno Transacao', 'ativo', 182.64, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-67264', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-2765', 'Carla Transacao', 'pendente', 167.65, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-65765', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-8823', 'Diego Transacao', 'cancelado', 438.23, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-42823', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-2960', 'Elena Transacao', 'ativo', 59.6, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-04960', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-4186', 'Fábio Transacao', 'concluido', 221.86, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-21186', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-8967', 'Gisele Transacao', 'cancelado', 269.67, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-25967', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-1137', 'Hugo Transacao', 'pendente', 441.37, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-67b3d7e8e6', 'REF-93137', 'alta');
