-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-931cff31ee
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-8385', 'Ana Usuario', 'pendente', 383.85, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-931cff31ee', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-6014', 'Bruno Usuario', 'concluido', 60.14, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-931cff31ee', 'bruno.usuario2@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-1483', 'Carla Usuario', 'cancelado', 194.83, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-931cff31ee', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-1549', 'Diego Usuario', 'pendente', 25.49, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-931cff31ee', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4457', 'Elena Usuario', 'pendente', 44.57, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-931cff31ee', 'elena.usuario5@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-6907', 'Fábio Usuario', 'cancelado', 59.07, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-931cff31ee', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-4259', 'Gisele Usuario', 'cancelado', 142.59, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-931cff31ee', 'gisele.usuario7@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-1398', 'Hugo Usuario', 'concluido', 193.98, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-931cff31ee', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-6276', 'Ana Item', 'ativo', 362.76, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-1275', 'Bruno Item', 'cancelado', 122.75, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-2999', 'Carla Item', 'cancelado', 289.99, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-7985', 'Diego Item', 'pendente', 59.85, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-3819', 'Elena Item', 'cancelado', 148.19, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-7582', 'Fábio Item', 'concluido', 475.82, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-7564', 'Gisele Item', 'ativo', 165.64, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-931cff31ee');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-9824', 'Hugo Item', 'ativo', 158.24, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-931cff31ee');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-5466', 'Ana Transacao', 'concluido', 364.66, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-85466', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-8585', 'Bruno Transacao', 'pendente', 305.85, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-79585', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-8446', 'Carla Transacao', 'concluido', 324.46, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-81446', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-5823', 'Diego Transacao', 'cancelado', 338.23, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-32823', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-4564', 'Elena Transacao', 'ativo', 55.64, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-04564', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-5625', 'Fábio Transacao', 'pendente', 496.25, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-98625', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4986', 'Gisele Transacao', 'concluido', 329.86, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-31986', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-6893', 'Hugo Transacao', 'pendente', 238.93, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-931cff31ee', 'REF-22893', 'media');
