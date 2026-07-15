-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1f6579d941
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-1047', 'Ana Usuario', 'cancelado', 340.47, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-1f6579d941', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-4798', 'Bruno Usuario', 'concluido', 377.98, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-1f6579d941', 'bruno.usuario2@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-4301', 'Carla Usuario', 'pendente', 13.01, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-1f6579d941', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-4032', 'Diego Usuario', 'ativo', 200.32, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-1f6579d941', 'diego.usuario4@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-3180', 'Elena Usuario', 'ativo', 71.8, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-1f6579d941', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-9547', 'Fábio Usuario', 'cancelado', 305.47, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-1f6579d941', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7382', 'Gisele Usuario', 'concluido', 203.82, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-1f6579d941', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8368', 'Hugo Usuario', 'ativo', 213.68, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-1f6579d941', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-7050', 'Ana Item', 'concluido', 320.5, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-1484', 'Bruno Item', 'ativo', 494.84, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-1869', 'Carla Item', 'pendente', 508.69, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-7986', 'Diego Item', 'concluido', 259.86, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-6041', 'Elena Item', 'pendente', 140.41, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-2118', 'Fábio Item', 'concluido', 251.18, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-8959', 'Gisele Item', 'cancelado', 109.59, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-1f6579d941');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-4914', 'Hugo Item', 'concluido', 489.14, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-1f6579d941');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-4391', 'Ana Transacao', 'cancelado', 483.91, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-47391', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-1444', 'Bruno Transacao', 'ativo', 204.44, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-69444', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-4797', 'Carla Transacao', 'pendente', 317.97, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-30797', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-8245', 'Diego Transacao', 'pendente', 332.45, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-32245', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-8897', 'Elena Transacao', 'pendente', 198.97, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-18897', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1045', 'Fábio Transacao', 'pendente', 380.45, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-87045', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-5529', 'Gisele Transacao', 'pendente', 415.29, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-40529', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-1470', 'Hugo Transacao', 'concluido', 24.7, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-1f6579d941', 'REF-51470', 'alta');
