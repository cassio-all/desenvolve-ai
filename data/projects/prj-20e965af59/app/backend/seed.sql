-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-20e965af59
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8360', 'Ana Nota', 'ativo', 503.6, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9788', 'Bruno Nota', 'ativo', 317.88, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3025', 'Carla Nota', 'pendente', 90.25, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7187', 'Diego Nota', 'cancelado', 441.87, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4144', 'Elena Nota', 'ativo', 301.44, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1729', 'Fábio Nota', 'pendente', 117.29, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8663', 'Gisele Nota', 'cancelado', 146.63, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3522', 'Hugo Nota', 'concluido', 395.22, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-20e965af59');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3444', 'Ana Colaborador', 'ativo', 444.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-20e965af59', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9934', 'Bruno Colaborador', 'concluido', 59.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-20e965af59', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2877', 'Carla Colaborador', 'pendente', 448.77, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-20e965af59', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3500', 'Diego Colaborador', 'ativo', 395.0, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-20e965af59', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4901', 'Elena Colaborador', 'pendente', 319.01, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-20e965af59', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9751', 'Fábio Colaborador', 'cancelado', 277.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-20e965af59', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1179', 'Gisele Colaborador', 'cancelado', 171.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-20e965af59', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2956', 'Hugo Colaborador', 'ativo', 109.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-20e965af59', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2761', 'Ana Valor', 'pendente', 317.61, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9268', 'Bruno Valor', 'ativo', 432.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4036', 'Carla Valor', 'ativo', 40.36, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5162', 'Diego Valor', 'concluido', 251.62, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6506', 'Elena Valor', 'concluido', 205.06, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1063', 'Fábio Valor', 'cancelado', 410.63, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2715', 'Gisele Valor', 'cancelado', 397.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4417', 'Hugo Valor', 'pendente', 414.17, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-20e965af59');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8771', 'Ana Centro', 'cancelado', 17.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5965', 'Bruno Centro', 'pendente', 309.65, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9579', 'Carla Centro', 'cancelado', 175.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6053', 'Diego Centro', 'pendente', 340.53, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9028', 'Elena Centro', 'ativo', 380.28, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7054', 'Fábio Centro', 'concluido', 430.54, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5000', 'Gisele Centro', 'ativo', 40.0, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-20e965af59');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3070', 'Hugo Centro', 'concluido', 170.7, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-20e965af59');
