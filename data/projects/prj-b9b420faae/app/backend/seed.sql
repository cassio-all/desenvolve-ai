-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b9b420faae
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4448', 'Ana Nota', 'ativo', 74.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5155', 'Bruno Nota', 'cancelado', 171.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4059', 'Carla Nota', 'cancelado', 140.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5505', 'Diego Nota', 'pendente', 385.05, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2084', 'Elena Nota', 'ativo', 120.84, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8925', 'Fábio Nota', 'pendente', 99.25, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5883', 'Gisele Nota', 'cancelado', 318.83, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4602', 'Hugo Nota', 'concluido', 146.02, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b9b420faae');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6597', 'Ana Colaborador', 'pendente', 125.97, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b9b420faae', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7718', 'Bruno Colaborador', 'concluido', 67.18, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b9b420faae', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8659', 'Carla Colaborador', 'cancelado', 346.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b9b420faae', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5607', 'Diego Colaborador', 'cancelado', 246.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b9b420faae', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4067', 'Elena Colaborador', 'cancelado', 350.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b9b420faae', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6232', 'Fábio Colaborador', 'ativo', 432.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b9b420faae', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8189', 'Gisele Colaborador', 'pendente', 311.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b9b420faae', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8004', 'Hugo Colaborador', 'ativo', 480.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b9b420faae', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1660', 'Ana Valor', 'ativo', 276.6, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9245', 'Bruno Valor', 'pendente', 232.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1386', 'Carla Valor', 'concluido', 353.86, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2993', 'Diego Valor', 'pendente', 489.93, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6958', 'Elena Valor', 'concluido', 109.58, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3760', 'Fábio Valor', 'ativo', 467.6, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3267', 'Gisele Valor', 'cancelado', 32.67, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9616', 'Hugo Valor', 'ativo', 26.16, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b9b420faae');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9241', 'Ana Centro', 'pendente', 122.41, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8383', 'Bruno Centro', 'cancelado', 363.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1907', 'Carla Centro', 'cancelado', 229.07, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3125', 'Diego Centro', 'pendente', 31.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8538', 'Elena Centro', 'concluido', 505.38, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2152', 'Fábio Centro', 'ativo', 471.52, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7130', 'Gisele Centro', 'concluido', 501.3, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b9b420faae');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4741', 'Hugo Centro', 'pendente', 37.41, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b9b420faae');
