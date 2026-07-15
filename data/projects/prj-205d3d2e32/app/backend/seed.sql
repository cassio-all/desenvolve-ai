-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-205d3d2e32
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5398', 'Ana Nota', 'concluido', 353.98, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2068', 'Bruno Nota', 'ativo', 320.68, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8403', 'Carla Nota', 'cancelado', 94.03, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7723', 'Diego Nota', 'cancelado', 127.23, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2558', 'Elena Nota', 'concluido', 25.58, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8092', 'Fábio Nota', 'ativo', 230.92, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5277', 'Gisele Nota', 'pendente', 52.77, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4972', 'Hugo Nota', 'ativo', 249.72, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-205d3d2e32');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2409', 'Ana Colaborador', 'pendente', 14.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6185', 'Bruno Colaborador', 'pendente', 301.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2972', 'Carla Colaborador', 'ativo', 429.72, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4876', 'Diego Colaborador', 'ativo', 88.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1427', 'Elena Colaborador', 'cancelado', 254.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3777', 'Fábio Colaborador', 'pendente', 377.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1303', 'Gisele Colaborador', 'cancelado', 13.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6165', 'Hugo Colaborador', 'pendente', 361.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-205d3d2e32', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3129', 'Ana Valor', 'pendente', 291.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1231', 'Bruno Valor', 'cancelado', 482.31, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2001', 'Carla Valor', 'pendente', 290.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9063', 'Diego Valor', 'cancelado', 100.63, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5507', 'Elena Valor', 'cancelado', 425.07, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6302', 'Fábio Valor', 'concluido', 23.02, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6894', 'Gisele Valor', 'concluido', 198.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3372', 'Hugo Valor', 'ativo', 53.72, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-205d3d2e32');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1481', 'Ana Centro', 'pendente', 104.81, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8150', 'Bruno Centro', 'concluido', 151.5, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6421', 'Carla Centro', 'pendente', 34.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3338', 'Diego Centro', 'concluido', 363.38, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5450', 'Elena Centro', 'concluido', 314.5, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3682', 'Fábio Centro', 'concluido', 306.82, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1393', 'Gisele Centro', 'pendente', 323.93, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-205d3d2e32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4571', 'Hugo Centro', 'cancelado', 255.71, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-205d3d2e32');
