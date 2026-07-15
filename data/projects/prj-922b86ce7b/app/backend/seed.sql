-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-922b86ce7b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5681', 'Ana Nota', 'pendente', 106.81, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4740', 'Bruno Nota', 'ativo', 227.4, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3499', 'Carla Nota', 'cancelado', 454.99, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6971', 'Diego Nota', 'cancelado', 449.71, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6933', 'Elena Nota', 'pendente', 219.33, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5006', 'Fábio Nota', 'concluido', 430.06, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4300', 'Gisele Nota', 'ativo', 63.0, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9331', 'Hugo Nota', 'cancelado', 203.31, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-922b86ce7b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6423', 'Ana Colaborador', 'cancelado', 14.23, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3938', 'Bruno Colaborador', 'concluido', 169.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8053', 'Carla Colaborador', 'pendente', 370.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3117', 'Diego Colaborador', 'pendente', 251.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5500', 'Elena Colaborador', 'ativo', 455.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2292', 'Fábio Colaborador', 'ativo', 122.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4558', 'Gisele Colaborador', 'concluido', 375.58, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3262', 'Hugo Colaborador', 'concluido', 362.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-922b86ce7b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1180', 'Ana Valor', 'ativo', 441.8, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7272', 'Bruno Valor', 'ativo', 352.72, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2335', 'Carla Valor', 'cancelado', 63.35, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6153', 'Diego Valor', 'pendente', 491.53, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8747', 'Elena Valor', 'cancelado', 347.47, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5056', 'Fábio Valor', 'ativo', 500.56, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7256', 'Gisele Valor', 'ativo', 502.56, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1443', 'Hugo Valor', 'cancelado', 104.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-922b86ce7b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3458', 'Ana Centro', 'concluido', 34.58, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1016', 'Bruno Centro', 'ativo', 240.16, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2724', 'Carla Centro', 'ativo', 477.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2877', 'Diego Centro', 'pendente', 78.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7113', 'Elena Centro', 'pendente', 241.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7203', 'Fábio Centro', 'cancelado', 352.03, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4277', 'Gisele Centro', 'pendente', 442.77, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-922b86ce7b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3701', 'Hugo Centro', 'pendente', 77.01, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-922b86ce7b');
