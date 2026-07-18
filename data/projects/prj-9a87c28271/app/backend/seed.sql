-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9a87c28271
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4216', 'Ana Nota', 'ativo', 82.16, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4740', 'Bruno Nota', 'ativo', 457.4, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3306', 'Carla Nota', 'concluido', 123.06, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5291', 'Diego Nota', 'cancelado', 182.91, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3276', 'Elena Nota', 'ativo', 312.76, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3391', 'Fábio Nota', 'cancelado', 233.91, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9821', 'Gisele Nota', 'pendente', 158.21, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7870', 'Hugo Nota', 'concluido', 318.7, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9a87c28271');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3444', 'Ana Colaborador', 'ativo', 214.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9a87c28271', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6484', 'Bruno Colaborador', 'ativo', 94.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9a87c28271', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3886', 'Carla Colaborador', 'concluido', 228.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9a87c28271', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7062', 'Diego Colaborador', 'concluido', 130.62, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9a87c28271', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3405', 'Elena Colaborador', 'pendente', 334.05, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9a87c28271', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5151', 'Fábio Colaborador', 'cancelado', 381.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9a87c28271', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4116', 'Gisele Colaborador', 'ativo', 451.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9a87c28271', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1299', 'Hugo Colaborador', 'cancelado', 282.99, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9a87c28271', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1648', 'Ana Valor', 'ativo', 326.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9341', 'Bruno Valor', 'pendente', 23.41, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4927', 'Carla Valor', 'cancelado', 179.27, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1191', 'Diego Valor', 'cancelado', 311.91, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7450', 'Elena Valor', 'concluido', 454.5, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2550', 'Fábio Valor', 'concluido', 85.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1013', 'Gisele Valor', 'pendente', 60.13, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9828', 'Hugo Valor', 'ativo', 288.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9a87c28271');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3821', 'Ana Centro', 'pendente', 198.21, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9736', 'Bruno Centro', 'ativo', 367.36, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6357', 'Carla Centro', 'pendente', 303.57, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1868', 'Diego Centro', 'ativo', 498.68, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3399', 'Elena Centro', 'cancelado', 473.99, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4514', 'Fábio Centro', 'concluido', 245.14, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6173', 'Gisele Centro', 'pendente', 481.73, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9a87c28271');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2753', 'Hugo Centro', 'pendente', 197.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9a87c28271');
