-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-78d308a186
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3128', 'Ana Nota', 'ativo', 471.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2255', 'Bruno Nota', 'cancelado', 462.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5714', 'Carla Nota', 'concluido', 487.14, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9782', 'Diego Nota', 'concluido', 377.82, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9406', 'Elena Nota', 'concluido', 154.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2779', 'Fábio Nota', 'cancelado', 207.79, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4680', 'Gisele Nota', 'ativo', 266.8, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1532', 'Hugo Nota', 'ativo', 55.32, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-78d308a186');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8872', 'Ana Colaborador', 'ativo', 508.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-78d308a186', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2734', 'Bruno Colaborador', 'concluido', 397.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-78d308a186', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7439', 'Carla Colaborador', 'cancelado', 54.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-78d308a186', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6183', 'Diego Colaborador', 'cancelado', 471.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-78d308a186', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7112', 'Elena Colaborador', 'ativo', 41.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-78d308a186', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9957', 'Fábio Colaborador', 'pendente', 369.57, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-78d308a186', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2077', 'Gisele Colaborador', 'pendente', 350.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-78d308a186', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6450', 'Hugo Colaborador', 'concluido', 24.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-78d308a186', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5537', 'Ana Valor', 'pendente', 285.37, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9827', 'Bruno Valor', 'cancelado', 448.27, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4117', 'Carla Valor', 'pendente', 361.17, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3408', 'Diego Valor', 'ativo', 494.08, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1411', 'Elena Valor', 'cancelado', 244.11, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7717', 'Fábio Valor', 'pendente', 347.17, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3553', 'Gisele Valor', 'pendente', 475.53, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5092', 'Hugo Valor', 'ativo', 420.92, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-78d308a186');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4000', 'Ana Centro', 'ativo', 320.0, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4333', 'Bruno Centro', 'pendente', 383.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9248', 'Carla Centro', 'ativo', 462.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8639', 'Diego Centro', 'cancelado', 36.39, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8465', 'Elena Centro', 'pendente', 114.65, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1766', 'Fábio Centro', 'concluido', 127.66, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2191', 'Gisele Centro', 'cancelado', 421.91, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-78d308a186');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8107', 'Hugo Centro', 'cancelado', 271.07, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-78d308a186');
