-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6a12a079d8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6882', 'Ana Nota', 'concluido', 198.82, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2088', 'Bruno Nota', 'ativo', 270.88, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2594', 'Carla Nota', 'concluido', 425.94, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3576', 'Diego Nota', 'ativo', 365.76, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3928', 'Elena Nota', 'ativo', 449.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6880', 'Fábio Nota', 'ativo', 258.8, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5114', 'Gisele Nota', 'concluido', 121.14, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6801', 'Hugo Nota', 'pendente', 18.01, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6a12a079d8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1713', 'Ana Colaborador', 'pendente', 447.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1752', 'Bruno Colaborador', 'ativo', 497.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8203', 'Carla Colaborador', 'cancelado', 292.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9549', 'Diego Colaborador', 'pendente', 435.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2886', 'Elena Colaborador', 'concluido', 338.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8996', 'Fábio Colaborador', 'ativo', 99.96, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2077', 'Gisele Colaborador', 'pendente', 440.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6536', 'Hugo Colaborador', 'ativo', 475.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6a12a079d8', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4736', 'Ana Valor', 'ativo', 367.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1096', 'Bruno Valor', 'ativo', 460.96, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1069', 'Carla Valor', 'pendente', 470.69, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5179', 'Diego Valor', 'cancelado', 131.79, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7956', 'Elena Valor', 'ativo', 49.56, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9653', 'Fábio Valor', 'pendente', 366.53, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3289', 'Gisele Valor', 'pendente', 442.89, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9015', 'Hugo Valor', 'cancelado', 20.15, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6a12a079d8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1384', 'Ana Centro', 'ativo', 13.84, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8503', 'Bruno Centro', 'cancelado', 115.03, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1873', 'Carla Centro', 'pendente', 498.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7261', 'Diego Centro', 'pendente', 52.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3801', 'Elena Centro', 'pendente', 228.01, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9302', 'Fábio Centro', 'concluido', 133.02, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3646', 'Gisele Centro', 'concluido', 196.46, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6a12a079d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1127', 'Hugo Centro', 'cancelado', 421.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6a12a079d8');
