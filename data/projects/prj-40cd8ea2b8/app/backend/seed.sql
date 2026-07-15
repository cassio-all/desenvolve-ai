-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-40cd8ea2b8
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-5191', 'Ana Usuario', 'cancelado', 221.91, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-7356', 'Bruno Usuario', 'ativo', 503.56, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-5210', 'Carla Usuario', 'concluido', 102.1, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'carla.usuario3@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-7460', 'Diego Usuario', 'ativo', 204.6, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'diego.usuario4@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-6516', 'Elena Usuario', 'ativo', 255.16, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-8739', 'Fábio Usuario', 'cancelado', 37.39, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-6097', 'Gisele Usuario', 'pendente', 210.97, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'gisele.usuario7@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-1559', 'Hugo Usuario', 'cancelado', 485.59, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'hugo.usuario8@exemplo.local', 'usuario');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-2345', 'Ana Item', 'pendente', 133.45, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-8157', 'Bruno Item', 'pendente', 71.57, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-3061', 'Carla Item', 'pendente', 20.61, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-9723', 'Diego Item', 'cancelado', 367.23, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-9016', 'Elena Item', 'ativo', 370.16, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-9466', 'Fábio Item', 'concluido', 124.66, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-1765', 'Gisele Item', 'pendente', 57.65, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-3009', 'Hugo Item', 'pendente', 110.09, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-40cd8ea2b8');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-8350', 'Ana Transacao', 'concluido', 133.5, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-62350', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5613', 'Bruno Transacao', 'pendente', 206.13, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-19613', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-5863', 'Carla Transacao', 'cancelado', 498.63, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-98863', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-5863', 'Diego Transacao', 'cancelado', 368.63, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-85863', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-8077', 'Elena Transacao', 'pendente', 130.77, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-62077', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-3749', 'Fábio Transacao', 'pendente', 277.49, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-76749', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-2341', 'Gisele Transacao', 'pendente', 283.41, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-77341', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-1957', 'Hugo Transacao', 'pendente', 349.57, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-40cd8ea2b8', 'REF-33957', 'baixa');
