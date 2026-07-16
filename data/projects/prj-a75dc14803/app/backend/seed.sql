-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a75dc14803
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8934', 'Ana Nota', 'concluido', 499.34, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9493', 'Bruno Nota', 'pendente', 394.93, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4892', 'Carla Nota', 'ativo', 128.92, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8635', 'Diego Nota', 'cancelado', 336.35, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1907', 'Elena Nota', 'cancelado', 189.07, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7620', 'Fábio Nota', 'ativo', 326.2, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1020', 'Gisele Nota', 'ativo', 320.2, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9786', 'Hugo Nota', 'concluido', 497.86, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a75dc14803');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5091', 'Ana Colaborador', 'cancelado', 160.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a75dc14803', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5728', 'Bruno Colaborador', 'ativo', 117.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a75dc14803', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3658', 'Carla Colaborador', 'concluido', 296.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a75dc14803', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4050', 'Diego Colaborador', 'concluido', 130.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a75dc14803', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2531', 'Elena Colaborador', 'cancelado', 255.31, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a75dc14803', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5251', 'Fábio Colaborador', 'cancelado', 362.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a75dc14803', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7909', 'Gisele Colaborador', 'pendente', 129.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a75dc14803', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3826', 'Hugo Colaborador', 'concluido', 78.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a75dc14803', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3490', 'Ana Valor', 'concluido', 474.9, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5112', 'Bruno Valor', 'ativo', 461.12, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6894', 'Carla Valor', 'concluido', 308.94, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7786', 'Diego Valor', 'concluido', 67.86, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7601', 'Elena Valor', 'pendente', 156.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7430', 'Fábio Valor', 'concluido', 94.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8934', 'Gisele Valor', 'concluido', 459.34, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8957', 'Hugo Valor', 'pendente', 489.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a75dc14803');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3679', 'Ana Centro', 'cancelado', 366.79, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6359', 'Bruno Centro', 'cancelado', 103.59, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4279', 'Carla Centro', 'cancelado', 492.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9235', 'Diego Centro', 'cancelado', 182.35, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8982', 'Elena Centro', 'concluido', 509.82, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5020', 'Fábio Centro', 'ativo', 370.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5179', 'Gisele Centro', 'cancelado', 231.79, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a75dc14803');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1430', 'Hugo Centro', 'concluido', 34.3, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a75dc14803');
