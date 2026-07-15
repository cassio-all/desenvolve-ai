-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a61ca188a8
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-3054', 'Ana Usuario', 'concluido', 380.54, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-2876', 'Bruno Usuario', 'ativo', 38.76, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-9445', 'Carla Usuario', 'pendente', 454.45, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-1919', 'Diego Usuario', 'cancelado', 299.19, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'diego.usuario4@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-1178', 'Elena Usuario', 'concluido', 191.78, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'elena.usuario5@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-6155', 'Fábio Usuario', 'cancelado', 251.55, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-3177', 'Gisele Usuario', 'pendente', 171.77, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'gisele.usuario7@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-4668', 'Hugo Usuario', 'ativo', 426.68, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-3852', 'Ana Item', 'ativo', 178.52, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-3315', 'Bruno Item', 'cancelado', 193.15, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-6586', 'Carla Item', 'concluido', 125.86, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-4089', 'Diego Item', 'pendente', 360.89, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-2519', 'Elena Item', 'cancelado', 175.19, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-9652', 'Fábio Item', 'ativo', 206.52, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-8098', 'Gisele Item', 'concluido', 100.98, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-a61ca188a8');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-2558', 'Hugo Item', 'concluido', 165.58, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-a61ca188a8');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-1963', 'Ana Transacao', 'cancelado', 499.63, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-48963', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5002', 'Bruno Transacao', 'concluido', 130.02, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-62002', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-1601', 'Carla Transacao', 'pendente', 456.01, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-94601', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-1883', 'Diego Transacao', 'cancelado', 418.83, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-40883', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-6716', 'Elena Transacao', 'ativo', 487.16, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-97716', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-9867', 'Fábio Transacao', 'cancelado', 128.67, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-61867', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-7728', 'Gisele Transacao', 'ativo', 457.28, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-94728', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-1536', 'Hugo Transacao', 'ativo', 285.36, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-a61ca188a8', 'REF-27536', 'alta');
