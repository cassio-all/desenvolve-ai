-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a7884ba0fa
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-8534', 'Ana Usuario', 'concluido', 385.34, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-9940', 'Bruno Usuario', 'ativo', 379.4, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-6352', 'Carla Usuario', 'ativo', 243.52, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'carla.usuario3@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-3229', 'Diego Usuario', 'pendente', 252.29, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-2814', 'Elena Usuario', 'concluido', 288.14, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'elena.usuario5@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-4724', 'Fábio Usuario', 'ativo', 227.24, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-6839', 'Gisele Usuario', 'cancelado', 308.39, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'gisele.usuario7@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8670', 'Hugo Usuario', 'concluido', 466.7, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-7530', 'Ana Item', 'concluido', 445.3, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6240', 'Bruno Item', 'ativo', 362.4, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-8025', 'Carla Item', 'pendente', 420.25, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-2702', 'Diego Item', 'concluido', 277.02, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-5288', 'Elena Item', 'ativo', 272.88, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5380', 'Fábio Item', 'ativo', 113.8, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-3385', 'Gisele Item', 'pendente', 353.85, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-a7884ba0fa');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-6396', 'Hugo Item', 'ativo', 273.96, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-a7884ba0fa');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-5631', 'Ana Transacao', 'cancelado', 256.31, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-24631', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5796', 'Bruno Transacao', 'ativo', 497.96, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-98796', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7495', 'Carla Transacao', 'cancelado', 464.95, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-95495', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-1179', 'Diego Transacao', 'cancelado', 361.79, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-35179', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-7497', 'Elena Transacao', 'pendente', 354.97, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-34497', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-6456', 'Fábio Transacao', 'ativo', 154.56, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-64456', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-2694', 'Gisele Transacao', 'concluido', 286.94, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-77694', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-3584', 'Hugo Transacao', 'ativo', 265.84, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-a7884ba0fa', 'REF-25584', 'media');
