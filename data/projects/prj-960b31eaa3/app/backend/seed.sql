-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-960b31eaa3
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3243', 'Ana Nota', 'cancelado', 332.43, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4397', 'Bruno Nota', 'pendente', 233.97, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5369', 'Carla Nota', 'pendente', 273.69, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2850', 'Diego Nota', 'concluido', 298.5, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6487', 'Elena Nota', 'cancelado', 374.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3000', 'Fábio Nota', 'ativo', 220.0, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2213', 'Gisele Nota', 'pendente', 222.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1106', 'Hugo Nota', 'concluido', 201.06, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-960b31eaa3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7999', 'Ana Colaborador', 'cancelado', 359.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4844', 'Bruno Colaborador', 'ativo', 118.44, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3049', 'Carla Colaborador', 'pendente', 360.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1605', 'Diego Colaborador', 'pendente', 456.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1335', 'Elena Colaborador', 'cancelado', 133.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5686', 'Fábio Colaborador', 'concluido', 166.86, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6949', 'Gisele Colaborador', 'pendente', 289.49, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3106', 'Hugo Colaborador', 'concluido', 291.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-960b31eaa3', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4366', 'Ana Valor', 'concluido', 113.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5860', 'Bruno Valor', 'ativo', 448.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9858', 'Carla Valor', 'concluido', 168.58, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7338', 'Diego Valor', 'concluido', 193.38, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1454', 'Elena Valor', 'concluido', 34.54, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8317', 'Fábio Valor', 'pendente', 223.17, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3464', 'Gisele Valor', 'ativo', 114.64, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3901', 'Hugo Valor', 'pendente', 269.01, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-960b31eaa3');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4401', 'Ana Centro', 'pendente', 494.01, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1274', 'Bruno Centro', 'concluido', 472.74, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9353', 'Carla Centro', 'pendente', 433.53, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2277', 'Diego Centro', 'pendente', 212.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7339', 'Elena Centro', 'cancelado', 453.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8447', 'Fábio Centro', 'cancelado', 234.47, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6274', 'Gisele Centro', 'concluido', 202.74, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-960b31eaa3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5853', 'Hugo Centro', 'pendente', 268.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-960b31eaa3');
