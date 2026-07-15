-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c2e32a577f
-- synthetic=true

-- seed sintético: usuario
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'USU-9995', 'Ana Usuario', 'cancelado', 229.95, 'Registro sintético de usuario #1 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'ana.usuario1@exemplo.local', 'usuario');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'USU-2825', 'Bruno Usuario', 'pendente', 98.25, 'Registro sintético de usuario #2 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'bruno.usuario2@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'USU-9869', 'Carla Usuario', 'pendente', 238.69, 'Registro sintético de usuario #3 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'carla.usuario3@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'USU-7949', 'Diego Usuario', 'pendente', 349.49, 'Registro sintético de usuario #4 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'diego.usuario4@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'USU-5824', 'Elena Usuario', 'ativo', 108.24, 'Registro sintético de usuario #5 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'elena.usuario5@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'USU-8117', 'Fábio Usuario', 'pendente', 341.17, 'Registro sintético de usuario #6 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'fábio.usuario6@exemplo.local', 'operador');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'USU-8312', 'Gisele Usuario', 'ativo', 163.12, 'Registro sintético de usuario #7 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'gisele.usuario7@exemplo.local', 'admin');
INSERT INTO usuario (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'USU-5990', 'Hugo Usuario', 'concluido', 199.9, 'Registro sintético de usuario #8 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'hugo.usuario8@exemplo.local', 'gestor');

-- seed sintético: item
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ITE-4337', 'Ana Item', 'pendente', 123.37, 'Registro sintético de item #1 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ITE-9877', 'Bruno Item', 'pendente', 188.77, 'Registro sintético de item #2 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ITE-7721', 'Carla Item', 'pendente', 177.21, 'Registro sintético de item #3 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ITE-8716', 'Diego Item', 'ativo', 157.16, 'Registro sintético de item #4 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ITE-2672', 'Elena Item', 'ativo', 316.72, 'Registro sintético de item #5 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ITE-6290', 'Fábio Item', 'concluido', 502.9, 'Registro sintético de item #6 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ITE-2743', 'Gisele Item', 'cancelado', 507.43, 'Registro sintético de item #7 (fábrica)', 'synthetic', 'prj-c2e32a577f');
INSERT INTO item (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ITE-4139', 'Hugo Item', 'cancelado', 191.39, 'Registro sintético de item #8 (fábrica)', 'synthetic', 'prj-c2e32a577f');

-- seed sintético: transacao
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'TRA-7484', 'Ana Transacao', 'ativo', 164.84, 'Registro sintético de transacao #1 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-65484', 'media');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'TRA-2544', 'Bruno Transacao', 'ativo', 115.44, 'Registro sintético de transacao #2 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-60544', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'TRA-7453', 'Carla Transacao', 'pendente', 224.53, 'Registro sintético de transacao #3 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-71453', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'TRA-9733', 'Diego Transacao', 'pendente', 267.33, 'Registro sintético de transacao #4 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-25733', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'TRA-1021', 'Elena Transacao', 'pendente', 250.21, 'Registro sintético de transacao #5 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-74021', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'TRA-5913', 'Fábio Transacao', 'pendente', 509.13, 'Registro sintético de transacao #6 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-99913', 'alta');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'TRA-3661', 'Gisele Transacao', 'pendente', 506.61, 'Registro sintético de transacao #7 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-99661', 'baixa');
INSERT INTO transacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'TRA-2280', 'Hugo Transacao', 'ativo', 152.8, 'Registro sintético de transacao #8 (fábrica)', 'synthetic', 'prj-c2e32a577f', 'REF-64280', 'alta');
