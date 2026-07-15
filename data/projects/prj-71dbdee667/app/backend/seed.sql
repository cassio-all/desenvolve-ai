-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-71dbdee667
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-5781', 'Ana Usuario', 'pendente', 157.81, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-71dbdee667', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-2040', 'Bruno Usuario', 'ativo', 90.4, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-71dbdee667', 'bruno.usuario2@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-1743', 'Carla Usuario', 'cancelado', 277.43, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-71dbdee667', 'carla.usuario3@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-3663', 'Diego Usuario', 'cancelado', 426.63, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-71dbdee667', 'diego.usuario4@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-5823', 'Elena Usuario', 'cancelado', 348.23, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-71dbdee667', 'elena.usuario5@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-6791', 'Fábio Usuario', 'cancelado', 187.91, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-71dbdee667', 'fábio.usuario6@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-1946', 'Gisele Usuario', 'concluido', 149.46, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-71dbdee667', 'gisele.usuario7@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-8654', 'Hugo Usuario', 'concluido', 326.54, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-71dbdee667', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-1436', 'Ana Item', 'ativo', 354.36, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-5387', 'Bruno Item', 'cancelado', 343.87, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-3954', 'Carla Item', 'concluido', 469.54, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3295', 'Diego Item', 'cancelado', 492.95, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-9133', 'Elena Item', 'pendente', 241.33, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-6217', 'Fábio Item', 'pendente', 392.17, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-3482', 'Gisele Item', 'concluido', 484.82, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-71dbdee667');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-6868', 'Hugo Item', 'ativo', 18.68, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-71dbdee667');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-9662', 'Ana Transacao', 'concluido', 96.62, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-08662', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-4657', 'Bruno Transacao', 'pendente', 296.57, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-78657', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-3241', 'Carla Transacao', 'pendente', 202.41, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-19241', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-4914', 'Diego Transacao', 'concluido', 379.14, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-86914', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-3832', 'Elena Transacao', 'ativo', 358.32, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-34832', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-1786', 'Fábio Transacao', 'concluido', 47.86, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-53786', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-9009', 'Gisele Transacao', 'pendente', 200.09, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-69009', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-8125', 'Hugo Transacao', 'pendente', 421.25, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-71dbdee667', 'REF-41125', 'baixa');
