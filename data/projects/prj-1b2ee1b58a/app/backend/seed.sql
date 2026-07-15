-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1b2ee1b58a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2672', 'Ana Nota', 'ativo', 426.72, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3800', 'Bruno Nota', 'ativo', 38.0, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2220', 'Carla Nota', 'ativo', 32.2, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9692', 'Diego Nota', 'ativo', 226.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2556', 'Elena Nota', 'ativo', 15.56, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4525', 'Fábio Nota', 'pendente', 235.25, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1905', 'Gisele Nota', 'pendente', 499.05, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2380', 'Hugo Nota', 'ativo', 53.8, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2092', 'Ana Colaborador', 'ativo', 450.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9616', 'Bruno Colaborador', 'ativo', 356.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2469', 'Carla Colaborador', 'pendente', 114.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2264', 'Diego Colaborador', 'ativo', 472.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9390', 'Elena Colaborador', 'concluido', 83.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7643', 'Fábio Colaborador', 'cancelado', 76.43, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6061', 'Gisele Colaborador', 'pendente', 380.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1633', 'Hugo Colaborador', 'pendente', 236.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1b2ee1b58a', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8436', 'Ana Valor', 'ativo', 444.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3846', 'Bruno Valor', 'concluido', 68.46, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2541', 'Carla Valor', 'pendente', 175.41, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7436', 'Diego Valor', 'ativo', 504.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3770', 'Elena Valor', 'concluido', 277.7, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6824', 'Fábio Valor', 'ativo', 128.24, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6704', 'Gisele Valor', 'ativo', 507.04, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8436', 'Hugo Valor', 'ativo', 154.36, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5122', 'Ana Centro', 'concluido', 151.22, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9400', 'Bruno Centro', 'ativo', 304.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2078', 'Carla Centro', 'concluido', 410.78, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9211', 'Diego Centro', 'cancelado', 152.11, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9504', 'Elena Centro', 'ativo', 145.04, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6761', 'Fábio Centro', 'pendente', 467.61, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8049', 'Gisele Centro', 'pendente', 130.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7526', 'Hugo Centro', 'concluido', 35.26, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1b2ee1b58a');
