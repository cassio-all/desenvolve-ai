-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cf2bfe2c50
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7078', 'Ana Nota', 'concluido', 70.78, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7463', 'Bruno Nota', 'cancelado', 284.63, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5874', 'Carla Nota', 'concluido', 468.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7340', 'Diego Nota', 'ativo', 73.4, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2498', 'Elena Nota', 'concluido', 44.98, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2555', 'Fábio Nota', 'cancelado', 315.55, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5868', 'Gisele Nota', 'ativo', 358.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3591', 'Hugo Nota', 'cancelado', 165.91, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6564', 'Ana Colaborador', 'ativo', 275.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1709', 'Bruno Colaborador', 'pendente', 77.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6974', 'Carla Colaborador', 'concluido', 429.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4910', 'Diego Colaborador', 'concluido', 239.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5532', 'Elena Colaborador', 'ativo', 395.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4413', 'Fábio Colaborador', 'pendente', 194.13, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3966', 'Gisele Colaborador', 'concluido', 169.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1025', 'Hugo Colaborador', 'pendente', 490.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cf2bfe2c50', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7372', 'Ana Valor', 'ativo', 423.72, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3391', 'Bruno Valor', 'cancelado', 93.91, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2946', 'Carla Valor', 'concluido', 499.46, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1360', 'Diego Valor', 'ativo', 163.6, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1816', 'Elena Valor', 'ativo', 218.16, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6764', 'Fábio Valor', 'ativo', 67.64, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3415', 'Gisele Valor', 'cancelado', 454.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8982', 'Hugo Valor', 'concluido', 299.82, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1574', 'Ana Centro', 'concluido', 445.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5212', 'Bruno Centro', 'ativo', 92.12, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6357', 'Carla Centro', 'pendente', 183.57, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5249', 'Diego Centro', 'pendente', 232.49, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1088', 'Elena Centro', 'ativo', 20.88, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4158', 'Fábio Centro', 'concluido', 181.58, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2100', 'Gisele Centro', 'ativo', 371.0, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7222', 'Hugo Centro', 'concluido', 222.22, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-cf2bfe2c50');
