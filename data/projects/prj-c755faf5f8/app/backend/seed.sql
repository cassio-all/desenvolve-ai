-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c755faf5f8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8190', 'Ana Nota', 'concluido', 231.9, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6807', 'Bruno Nota', 'cancelado', 128.07, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9087', 'Carla Nota', 'cancelado', 190.87, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7199', 'Diego Nota', 'cancelado', 451.99, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2882', 'Elena Nota', 'concluido', 38.82, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4069', 'Fábio Nota', 'pendente', 300.69, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7553', 'Gisele Nota', 'pendente', 125.53, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6909', 'Hugo Nota', 'pendente', 439.09, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c755faf5f8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4108', 'Ana Colaborador', 'ativo', 501.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2849', 'Bruno Colaborador', 'pendente', 88.49, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7829', 'Carla Colaborador', 'pendente', 328.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4395', 'Diego Colaborador', 'cancelado', 353.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7820', 'Elena Colaborador', 'ativo', 248.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8770', 'Fábio Colaborador', 'concluido', 337.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3919', 'Gisele Colaborador', 'cancelado', 309.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9869', 'Hugo Colaborador', 'pendente', 378.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c755faf5f8', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5366', 'Ana Valor', 'concluido', 113.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9111', 'Bruno Valor', 'cancelado', 461.11, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5349', 'Carla Valor', 'pendente', 463.49, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7950', 'Diego Valor', 'concluido', 399.5, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9837', 'Elena Valor', 'pendente', 358.37, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4636', 'Fábio Valor', 'ativo', 86.36, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9755', 'Gisele Valor', 'cancelado', 347.55, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2733', 'Hugo Valor', 'pendente', 77.33, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c755faf5f8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4978', 'Ana Centro', 'concluido', 459.78, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3736', 'Bruno Centro', 'ativo', 177.36, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3334', 'Carla Centro', 'concluido', 443.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9446', 'Diego Centro', 'concluido', 94.46, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4829', 'Elena Centro', 'pendente', 448.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1755', 'Fábio Centro', 'cancelado', 397.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6056', 'Gisele Centro', 'ativo', 150.56, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c755faf5f8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3553', 'Hugo Centro', 'pendente', 325.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c755faf5f8');
