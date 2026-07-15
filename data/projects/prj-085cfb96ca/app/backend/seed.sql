-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-085cfb96ca
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2707', 'Ana Nota', 'cancelado', 197.07, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7743', 'Bruno Nota', 'cancelado', 177.43, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9044', 'Carla Nota', 'ativo', 400.44, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7710', 'Diego Nota', 'concluido', 467.1, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7183', 'Elena Nota', 'cancelado', 201.83, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9467', 'Fábio Nota', 'cancelado', 84.67, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6705', 'Gisele Nota', 'pendente', 497.05, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6206', 'Hugo Nota', 'concluido', 92.06, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-085cfb96ca');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5792', 'Ana Colaborador', 'ativo', 467.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2438', 'Bruno Colaborador', 'concluido', 474.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5599', 'Carla Colaborador', 'cancelado', 135.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2417', 'Diego Colaborador', 'pendente', 444.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5234', 'Elena Colaborador', 'concluido', 112.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8973', 'Fábio Colaborador', 'pendente', 289.73, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2656', 'Gisele Colaborador', 'ativo', 396.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5958', 'Hugo Colaborador', 'concluido', 449.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-085cfb96ca', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3304', 'Ana Valor', 'ativo', 233.04, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5465', 'Bruno Valor', 'pendente', 234.65, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7354', 'Carla Valor', 'concluido', 423.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3780', 'Diego Valor', 'ativo', 207.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3174', 'Elena Valor', 'concluido', 31.74, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2648', 'Fábio Valor', 'ativo', 126.48, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3761', 'Gisele Valor', 'pendente', 117.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5258', 'Hugo Valor', 'concluido', 102.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-085cfb96ca');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2909', 'Ana Centro', 'pendente', 39.09, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1042', 'Bruno Centro', 'concluido', 100.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5707', 'Carla Centro', 'cancelado', 97.07, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2401', 'Diego Centro', 'pendente', 354.01, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4527', 'Elena Centro', 'cancelado', 15.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6020', 'Fábio Centro', 'ativo', 480.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7488', 'Gisele Centro', 'ativo', 114.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-085cfb96ca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4872', 'Hugo Centro', 'ativo', 368.72, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-085cfb96ca');
