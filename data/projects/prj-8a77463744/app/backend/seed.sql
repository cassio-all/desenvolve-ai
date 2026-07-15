-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8a77463744
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-3276', 'Ana Usuario', 'ativo', 142.76, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-8a77463744', 'ana.usuario1@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-1773', 'Bruno Usuario', 'pendente', 137.73, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-8a77463744', 'bruno.usuario2@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-4108', 'Carla Usuario', 'ativo', 101.08, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-8a77463744', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-7267', 'Diego Usuario', 'cancelado', 282.67, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-8a77463744', 'diego.usuario4@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4679', 'Elena Usuario', 'cancelado', 96.79, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-8a77463744', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-3176', 'Fábio Usuario', 'ativo', 391.76, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-8a77463744', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-6502', 'Gisele Usuario', 'concluido', 195.02, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-8a77463744', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-2542', 'Hugo Usuario', 'concluido', 465.42, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-8a77463744', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-6733', 'Ana Item', 'pendente', 277.33, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-2295', 'Bruno Item', 'cancelado', 442.95, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-9787', 'Carla Item', 'cancelado', 337.87, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-2137', 'Diego Item', 'pendente', 431.37, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-7395', 'Elena Item', 'cancelado', 153.95, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-9407', 'Fábio Item', 'cancelado', 24.07, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-7605', 'Gisele Item', 'pendente', 346.05, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-8a77463744');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-9778', 'Hugo Item', 'concluido', 197.78, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-8a77463744');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-4288', 'Ana Transacao', 'ativo', 242.88, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-73288', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-8966', 'Bruno Transacao', 'concluido', 329.66, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-81966', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-4293', 'Carla Transacao', 'pendente', 342.93, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-33293', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-3561', 'Diego Transacao', 'pendente', 475.61, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-96561', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-6080', 'Elena Transacao', 'ativo', 220.8, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-21080', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-8958', 'Fábio Transacao', 'concluido', 139.58, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-62958', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-9250', 'Gisele Transacao', 'concluido', 42.5, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-53250', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-5234', 'Hugo Transacao', 'concluido', 282.34, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-8a77463744', 'REF-27234', 'media');
