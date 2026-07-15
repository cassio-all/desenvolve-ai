-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b22b6ad2a0
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-8042', 'Ana Usuario', 'concluido', 50.42, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'ana.usuario1@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-2489', 'Bruno Usuario', 'pendente', 204.89, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'bruno.usuario2@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-5905', 'Carla Usuario', 'pendente', 499.05, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-6425', 'Diego Usuario', 'pendente', 364.25, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-3576', 'Elena Usuario', 'ativo', 65.76, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-6130', 'Fábio Usuario', 'concluido', 311.3, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'fábio.usuario6@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-3832', 'Gisele Usuario', 'ativo', 28.32, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8960', 'Hugo Usuario', 'ativo', 259.6, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-1120', 'Ana Item', 'ativo', 11.2, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6646', 'Bruno Item', 'concluido', 286.46, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-9069', 'Carla Item', 'pendente', 220.69, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-2801', 'Diego Item', 'pendente', 368.01, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-9646', 'Elena Item', 'concluido', 106.46, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-5920', 'Fábio Item', 'ativo', 329.2, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-1508', 'Gisele Item', 'ativo', 465.08, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-4286', 'Hugo Item', 'concluido', 212.86, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-b22b6ad2a0');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-8270', 'Ana Transacao', 'concluido', 312.7, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-30270', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-5805', 'Bruno Transacao', 'pendente', 118.05, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-60805', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-8886', 'Carla Transacao', 'concluido', 468.86, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-45886', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-1974', 'Diego Transacao', 'concluido', 249.74, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-23974', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-8155', 'Elena Transacao', 'cancelado', 371.55, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-86155', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1543', 'Fábio Transacao', 'cancelado', 205.43, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-19543', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-3387', 'Gisele Transacao', 'cancelado', 483.87, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-47387', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-7383', 'Hugo Transacao', 'cancelado', 493.83, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-b22b6ad2a0', 'REF-98383', 'alta');
