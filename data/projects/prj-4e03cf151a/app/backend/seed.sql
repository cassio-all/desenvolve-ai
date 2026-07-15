-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4e03cf151a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6855', 'Ana Nota', 'cancelado', 178.55, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1676', 'Bruno Nota', 'ativo', 466.76, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3837', 'Carla Nota', 'pendente', 108.37, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1604', 'Diego Nota', 'ativo', 286.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9023', 'Elena Nota', 'cancelado', 360.23, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4240', 'Fábio Nota', 'ativo', 442.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8568', 'Gisele Nota', 'ativo', 25.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9201', 'Hugo Nota', 'pendente', 102.01, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4e03cf151a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9374', 'Ana Colaborador', 'concluido', 253.74, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1548', 'Bruno Colaborador', 'ativo', 465.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8786', 'Carla Colaborador', 'concluido', 207.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5633', 'Diego Colaborador', 'pendente', 16.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8378', 'Elena Colaborador', 'concluido', 303.78, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3322', 'Fábio Colaborador', 'concluido', 243.22, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3374', 'Gisele Colaborador', 'concluido', 273.74, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7084', 'Hugo Colaborador', 'ativo', 70.84, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4e03cf151a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2683', 'Ana Valor', 'cancelado', 176.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6968', 'Bruno Valor', 'ativo', 489.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4335', 'Carla Valor', 'cancelado', 53.35, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5652', 'Diego Valor', 'ativo', 376.52, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5364', 'Elena Valor', 'ativo', 373.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1930', 'Fábio Valor', 'concluido', 89.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8444', 'Gisele Valor', 'ativo', 444.44, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6163', 'Hugo Valor', 'cancelado', 421.63, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4e03cf151a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1439', 'Ana Centro', 'cancelado', 114.39, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8512', 'Bruno Centro', 'ativo', 95.12, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1944', 'Carla Centro', 'ativo', 339.44, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3861', 'Diego Centro', 'pendente', 488.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2420', 'Elena Centro', 'ativo', 74.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5598', 'Fábio Centro', 'concluido', 425.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7745', 'Gisele Centro', 'pendente', 17.45, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4e03cf151a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6143', 'Hugo Centro', 'cancelado', 301.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4e03cf151a');
