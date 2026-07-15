-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-11e4015da9
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-5014', 'Ana Usuario', 'concluido', 120.14, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-11e4015da9', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-8527', 'Bruno Usuario', 'cancelado', 415.27, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-11e4015da9', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-6220', 'Carla Usuario', 'ativo', 352.2, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-11e4015da9', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-5874', 'Diego Usuario', 'concluido', 338.74, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-11e4015da9', 'diego.usuario4@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4547', 'Elena Usuario', 'cancelado', 165.47, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-11e4015da9', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-5974', 'Fábio Usuario', 'concluido', 109.74, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-11e4015da9', 'fábio.usuario6@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7178', 'Gisele Usuario', 'concluido', 131.78, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-11e4015da9', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-9064', 'Hugo Usuario', 'ativo', 40.64, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-11e4015da9', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-8072', 'Ana Item', 'ativo', 150.72, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-8275', 'Bruno Item', 'cancelado', 282.75, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-6565', 'Carla Item', 'pendente', 245.65, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-5025', 'Diego Item', 'pendente', 150.25, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-2475', 'Elena Item', 'cancelado', 14.75, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-1779', 'Fábio Item', 'cancelado', 167.79, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-5843', 'Gisele Item', 'cancelado', 338.43, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-11e4015da9');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-1480', 'Hugo Item', 'ativo', 104.8, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-11e4015da9');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-3222', 'Ana Transacao', 'concluido', 452.22, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-44222', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-8660', 'Bruno Transacao', 'ativo', 136.6, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-62660', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-2809', 'Carla Transacao', 'pendente', 238.09, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-22809', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-6563', 'Diego Transacao', 'cancelado', 55.63, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-54563', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-3581', 'Elena Transacao', 'pendente', 135.81, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-12581', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-3603', 'Fábio Transacao', 'cancelado', 106.03, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-09603', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4392', 'Gisele Transacao', 'ativo', 153.92, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-14392', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-6119', 'Hugo Transacao', 'cancelado', 501.19, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-11e4015da9', 'REF-99119', 'media');
