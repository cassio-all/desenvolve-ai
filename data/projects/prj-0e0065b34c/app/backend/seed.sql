-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0e0065b34c
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-9413', 'Ana Usuario', 'pendente', 474.13, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'ana.usuario1@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-5114', 'Bruno Usuario', 'concluido', 61.14, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'bruno.usuario2@exemplo.local', 'gestor');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-2213', 'Carla Usuario', 'pendente', 62.13, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-1273', 'Diego Usuario', 'pendente', 362.73, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-4076', 'Elena Usuario', 'ativo', 440.76, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-2488', 'Fábio Usuario', 'ativo', 484.88, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'fábio.usuario6@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-7704', 'Gisele Usuario', 'ativo', 447.04, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-6676', 'Hugo Usuario', 'ativo', 296.76, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'hugo.usuario8@exemplo.local', 'admin');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-2440', 'Ana Item', 'ativo', 224.4, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-6884', 'Bruno Item', 'ativo', 208.84, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-8014', 'Carla Item', 'concluido', 370.14, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-3319', 'Diego Item', 'cancelado', 63.19, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-2040', 'Elena Item', 'ativo', 470.4, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-4232', 'Fábio Item', 'ativo', 72.32, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-4663', 'Gisele Item', 'cancelado', 156.63, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-0e0065b34c');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-6759', 'Hugo Item', 'cancelado', 237.59, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-0e0065b34c');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-7581', 'Ana Transacao', 'pendente', 65.81, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-55581', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-6898', 'Bruno Transacao', 'concluido', 58.98, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-54898', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-3569', 'Carla Transacao', 'pendente', 505.69, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-49569', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-9012', 'Diego Transacao', 'ativo', 90.12, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-58012', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-9267', 'Elena Transacao', 'cancelado', 362.67, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-35267', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-3446', 'Fábio Transacao', 'concluido', 434.46, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-92446', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-6222', 'Gisele Transacao', 'concluido', 342.22, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-83222', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-9900', 'Hugo Transacao', 'ativo', 139.0, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-0e0065b34c', 'REF-12900', 'alta');
