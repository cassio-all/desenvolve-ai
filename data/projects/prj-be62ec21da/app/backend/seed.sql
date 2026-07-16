-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-be62ec21da
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2900', 'Ana Nota', 'ativo', 489.0, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8450', 'Bruno Nota', 'concluido', 164.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8951', 'Carla Nota', 'cancelado', 109.51, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5174', 'Diego Nota', 'concluido', 261.74, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3771', 'Elena Nota', 'cancelado', 107.71, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9291', 'Fábio Nota', 'cancelado', 362.91, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2521', 'Gisele Nota', 'pendente', 215.21, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3000', 'Hugo Nota', 'ativo', 90.0, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-be62ec21da');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8809', 'Ana Colaborador', 'pendente', 288.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-be62ec21da', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8061', 'Bruno Colaborador', 'pendente', 370.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-be62ec21da', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4421', 'Carla Colaborador', 'pendente', 14.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-be62ec21da', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6595', 'Diego Colaborador', 'cancelado', 375.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-be62ec21da', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8542', 'Elena Colaborador', 'concluido', 235.42, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-be62ec21da', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6988', 'Fábio Colaborador', 'ativo', 449.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-be62ec21da', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4718', 'Gisele Colaborador', 'concluido', 97.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-be62ec21da', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1318', 'Hugo Colaborador', 'concluido', 173.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-be62ec21da', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3083', 'Ana Valor', 'cancelado', 140.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6860', 'Bruno Valor', 'ativo', 148.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9278', 'Carla Valor', 'concluido', 42.78, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4001', 'Diego Valor', 'pendente', 230.01, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5976', 'Elena Valor', 'ativo', 369.76, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6249', 'Fábio Valor', 'pendente', 282.49, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9872', 'Gisele Valor', 'ativo', 268.72, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4678', 'Hugo Valor', 'concluido', 206.78, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-be62ec21da');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8340', 'Ana Centro', 'ativo', 213.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5680', 'Bruno Centro', 'ativo', 366.8, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7566', 'Carla Centro', 'concluido', 55.66, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8858', 'Diego Centro', 'concluido', 98.58, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5790', 'Elena Centro', 'concluido', 87.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5214', 'Fábio Centro', 'concluido', 282.14, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2045', 'Gisele Centro', 'pendente', 190.45, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-be62ec21da');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5565', 'Hugo Centro', 'pendente', 465.65, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-be62ec21da');
