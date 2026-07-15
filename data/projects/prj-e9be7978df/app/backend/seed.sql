-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e9be7978df
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3283', 'Ana Nota', 'cancelado', 282.83, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2483', 'Bruno Nota', 'cancelado', 304.83, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2404', 'Carla Nota', 'ativo', 334.04, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1478', 'Diego Nota', 'concluido', 44.78, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2833', 'Elena Nota', 'pendente', 358.33, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4767', 'Fábio Nota', 'cancelado', 437.67, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4548', 'Gisele Nota', 'ativo', 415.48, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4389', 'Hugo Nota', 'pendente', 233.89, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e9be7978df');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5533', 'Ana Colaborador', 'pendente', 345.33, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e9be7978df', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4406', 'Bruno Colaborador', 'concluido', 444.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e9be7978df', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1704', 'Carla Colaborador', 'ativo', 217.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e9be7978df', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1041', 'Diego Colaborador', 'pendente', 100.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e9be7978df', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2680', 'Elena Colaborador', 'ativo', 376.8, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e9be7978df', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5651', 'Fábio Colaborador', 'cancelado', 236.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e9be7978df', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2898', 'Gisele Colaborador', 'concluido', 498.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e9be7978df', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8994', 'Hugo Colaborador', 'concluido', 309.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e9be7978df', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4410', 'Ana Valor', 'concluido', 64.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3871', 'Bruno Valor', 'cancelado', 168.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4450', 'Carla Valor', 'concluido', 284.5, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5513', 'Diego Valor', 'pendente', 325.13, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7621', 'Elena Valor', 'pendente', 356.21, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6532', 'Fábio Valor', 'ativo', 65.32, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7095', 'Gisele Valor', 'cancelado', 330.95, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9450', 'Hugo Valor', 'concluido', 244.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e9be7978df');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4606', 'Ana Centro', 'concluido', 506.06, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8253', 'Bruno Centro', 'pendente', 112.53, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1047', 'Carla Centro', 'cancelado', 200.47, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6808', 'Diego Centro', 'ativo', 188.08, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2601', 'Elena Centro', 'pendente', 146.01, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2555', 'Fábio Centro', 'cancelado', 125.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3789', 'Gisele Centro', 'pendente', 337.89, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e9be7978df');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9749', 'Hugo Centro', 'pendente', 507.49, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e9be7978df');
