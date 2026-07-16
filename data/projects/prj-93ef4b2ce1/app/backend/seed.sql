-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-93ef4b2ce1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2943', 'Ana Nota', 'cancelado', 229.43, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1941', 'Bruno Nota', 'pendente', 389.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8140', 'Carla Nota', 'ativo', 181.4, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6504', 'Diego Nota', 'ativo', 25.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2334', 'Elena Nota', 'concluido', 493.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5818', 'Fábio Nota', 'concluido', 128.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1356', 'Gisele Nota', 'ativo', 143.56, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1161', 'Hugo Nota', 'pendente', 261.61, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3955', 'Ana Colaborador', 'cancelado', 319.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3699', 'Bruno Colaborador', 'cancelado', 326.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7871', 'Carla Colaborador', 'cancelado', 408.71, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3793', 'Diego Colaborador', 'pendente', 77.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3676', 'Elena Colaborador', 'ativo', 46.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3221', 'Fábio Colaborador', 'pendente', 332.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5221', 'Gisele Colaborador', 'pendente', 122.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2951', 'Hugo Colaborador', 'cancelado', 329.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-93ef4b2ce1', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3945', 'Ana Valor', 'pendente', 139.45, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2486', 'Bruno Valor', 'concluido', 24.86, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5923', 'Carla Valor', 'cancelado', 399.23, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8278', 'Diego Valor', 'concluido', 272.78, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9307', 'Elena Valor', 'cancelado', 83.07, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5267', 'Fábio Valor', 'cancelado', 242.67, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7488', 'Gisele Valor', 'ativo', 324.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8620', 'Hugo Valor', 'ativo', 36.2, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4587', 'Ana Centro', 'cancelado', 255.87, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5513', 'Bruno Centro', 'pendente', 55.13, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3839', 'Carla Centro', 'cancelado', 108.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3497', 'Diego Centro', 'pendente', 374.97, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2277', 'Elena Centro', 'pendente', 12.77, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2722', 'Fábio Centro', 'concluido', 507.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8618', 'Gisele Centro', 'concluido', 106.18, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2508', 'Hugo Centro', 'ativo', 425.08, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-93ef4b2ce1');
