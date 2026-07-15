-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-290acc4ff4
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-5005', 'Ana Usuario', 'pendente', 310.05, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-8872', 'Bruno Usuario', 'ativo', 38.72, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-1819', 'Carla Usuario', 'cancelado', 508.19, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-2452', 'Diego Usuario', 'ativo', 154.52, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'diego.usuario4@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-7926', 'Elena Usuario', 'concluido', 299.26, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'elena.usuario5@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-7113', 'Fábio Usuario', 'pendente', 301.13, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-2351', 'Gisele Usuario', 'cancelado', 293.51, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'gisele.usuario7@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-7069', 'Hugo Usuario', 'pendente', 370.69, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'hugo.usuario8@exemplo.local', 'operador');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-2519', 'Ana Item', 'cancelado', 405.19, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6957', 'Bruno Item', 'pendente', 169.57, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-8950', 'Carla Item', 'concluido', 399.5, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-4229', 'Diego Item', 'pendente', 42.29, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-1965', 'Elena Item', 'pendente', 289.65, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-3861', 'Fábio Item', 'pendente', 228.61, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-1951', 'Gisele Item', 'cancelado', 189.51, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-290acc4ff4');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-4224', 'Hugo Item', 'ativo', 182.24, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-290acc4ff4');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-8228', 'Ana Transacao', 'ativo', 362.28, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-35228', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-2034', 'Bruno Transacao', 'concluido', 380.34, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-87034', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-9564', 'Carla Transacao', 'ativo', 285.64, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-27564', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-3190', 'Diego Transacao', 'concluido', 71.9, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-56190', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-5628', 'Elena Transacao', 'ativo', 136.28, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-12628', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-2861', 'Fábio Transacao', 'pendente', 478.61, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-96861', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-7748', 'Gisele Transacao', 'ativo', 407.48, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-39748', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-9467', 'Hugo Transacao', 'cancelado', 144.67, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-290acc4ff4', 'REF-63467', 'media');
