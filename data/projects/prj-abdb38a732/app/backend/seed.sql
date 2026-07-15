-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-abdb38a732
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3980', 'Ana Nota', 'ativo', 239.8, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2107', 'Bruno Nota', 'cancelado', 141.07, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1523', 'Carla Nota', 'cancelado', 185.23, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9054', 'Diego Nota', 'concluido', 480.54, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4939', 'Elena Nota', 'cancelado', 49.39, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2232', 'Fábio Nota', 'ativo', 502.32, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4203', 'Gisele Nota', 'cancelado', 62.03, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4000', 'Hugo Nota', 'ativo', 370.0, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-abdb38a732');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1473', 'Ana Colaborador', 'pendente', 224.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-abdb38a732', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1273', 'Bruno Colaborador', 'pendente', 492.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-abdb38a732', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3120', 'Carla Colaborador', 'ativo', 171.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-abdb38a732', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2194', 'Diego Colaborador', 'concluido', 431.94, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-abdb38a732', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1491', 'Elena Colaborador', 'cancelado', 304.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-abdb38a732', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3760', 'Fábio Colaborador', 'ativo', 447.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-abdb38a732', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4835', 'Gisele Colaborador', 'cancelado', 198.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-abdb38a732', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6429', 'Hugo Colaborador', 'pendente', 114.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-abdb38a732', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1799', 'Ana Valor', 'cancelado', 347.99, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3798', 'Bruno Valor', 'concluido', 57.98, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5660', 'Carla Valor', 'ativo', 16.6, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7347', 'Diego Valor', 'cancelado', 493.47, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2335', 'Elena Valor', 'cancelado', 73.35, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1242', 'Fábio Valor', 'concluido', 102.42, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3334', 'Gisele Valor', 'concluido', 313.34, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9466', 'Hugo Valor', 'concluido', 54.66, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-abdb38a732');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8081', 'Ana Centro', 'pendente', 370.81, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4414', 'Bruno Centro', 'concluido', 74.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5221', 'Carla Centro', 'pendente', 112.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8231', 'Diego Centro', 'cancelado', 442.31, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7206', 'Elena Centro', 'concluido', 402.06, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1912', 'Fábio Centro', 'ativo', 289.12, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3689', 'Gisele Centro', 'pendente', 486.89, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-abdb38a732');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2844', 'Hugo Centro', 'ativo', 158.44, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-abdb38a732');
