-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-91a5636c50
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-9387', 'Ana Usuario', 'cancelado', 393.87, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-91a5636c50', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-4051', 'Bruno Usuario', 'cancelado', 130.51, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-91a5636c50', 'bruno.usuario2@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-3289', 'Carla Usuario', 'pendente', 452.89, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-91a5636c50', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-6673', 'Diego Usuario', 'pendente', 386.73, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-91a5636c50', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-6400', 'Elena Usuario', 'ativo', 474.0, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-91a5636c50', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-1674', 'Fábio Usuario', 'concluido', 206.74, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-91a5636c50', 'fábio.usuario6@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-4684', 'Gisele Usuario', 'ativo', 466.84, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-91a5636c50', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-4782', 'Hugo Usuario', 'concluido', 407.82, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-91a5636c50', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-1435', 'Ana Item', 'cancelado', 314.35, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-1977', 'Bruno Item', 'pendente', 69.77, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-9676', 'Carla Item', 'ativo', 226.76, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3322', 'Diego Item', 'concluido', 373.22, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-1974', 'Elena Item', 'concluido', 219.74, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-9125', 'Fábio Item', 'pendente', 11.25, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-8654', 'Gisele Item', 'concluido', 366.54, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-91a5636c50');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-4852', 'Hugo Item', 'ativo', 278.52, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-91a5636c50');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-7691', 'Ana Transacao', 'cancelado', 56.91, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-04691', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-8860', 'Bruno Transacao', 'ativo', 168.6, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-15860', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-5958', 'Carla Transacao', 'concluido', 289.58, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-77958', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-1267', 'Diego Transacao', 'cancelado', 72.67, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-56267', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-9243', 'Elena Transacao', 'cancelado', 322.43, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-31243', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-6183', 'Fábio Transacao', 'cancelado', 211.83, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-70183', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-4638', 'Gisele Transacao', 'concluido', 166.38, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-15638', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-6936', 'Hugo Transacao', 'ativo', 199.36, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-91a5636c50', 'REF-68936', 'alta');
