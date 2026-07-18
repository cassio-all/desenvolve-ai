-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c730d89eed
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1565', 'Ana Nota', 'pendente', 255.65, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2230', 'Bruno Nota', 'concluido', 362.3, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8570', 'Carla Nota', 'concluido', 485.7, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2577', 'Diego Nota', 'pendente', 105.77, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4634', 'Elena Nota', 'concluido', 176.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6071', 'Fábio Nota', 'cancelado', 140.71, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6034', 'Gisele Nota', 'concluido', 110.34, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7577', 'Hugo Nota', 'pendente', 305.77, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c730d89eed');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7817', 'Ana Colaborador', 'pendente', 108.17, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c730d89eed', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5350', 'Bruno Colaborador', 'concluido', 43.5, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c730d89eed', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6790', 'Carla Colaborador', 'concluido', 67.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c730d89eed', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7839', 'Diego Colaborador', 'cancelado', 138.39, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c730d89eed', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2665', 'Elena Colaborador', 'pendente', 66.65, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c730d89eed', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9765', 'Fábio Colaborador', 'pendente', 27.65, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c730d89eed', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3677', 'Gisele Colaborador', 'pendente', 506.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c730d89eed', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2592', 'Hugo Colaborador', 'ativo', 485.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c730d89eed', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7210', 'Ana Valor', 'concluido', 22.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1558', 'Bruno Valor', 'concluido', 405.58, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2710', 'Carla Valor', 'concluido', 337.1, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7202', 'Diego Valor', 'concluido', 52.02, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3929', 'Elena Valor', 'pendente', 499.29, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5824', 'Fábio Valor', 'ativo', 128.24, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7122', 'Gisele Valor', 'concluido', 481.22, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8638', 'Hugo Valor', 'concluido', 126.38, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c730d89eed');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6369', 'Ana Centro', 'pendente', 33.69, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1278', 'Bruno Centro', 'concluido', 42.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5641', 'Carla Centro', 'pendente', 106.41, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1718', 'Diego Centro', 'concluido', 357.18, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8546', 'Elena Centro', 'concluido', 105.46, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6881', 'Fábio Centro', 'pendente', 38.81, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5174', 'Gisele Centro', 'concluido', 471.74, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c730d89eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8021', 'Hugo Centro', 'pendente', 170.21, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c730d89eed');
