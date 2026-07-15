-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-633d944c70
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9048', 'Ana Nota', 'ativo', 340.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5648', 'Bruno Nota', 'ativo', 16.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1252', 'Carla Nota', 'ativo', 492.52, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9086', 'Diego Nota', 'concluido', 210.86, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6316', 'Elena Nota', 'ativo', 43.16, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7376', 'Fábio Nota', 'ativo', 353.76, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5315', 'Gisele Nota', 'cancelado', 433.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7511', 'Hugo Nota', 'cancelado', 505.11, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-633d944c70');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6837', 'Ana Colaborador', 'pendente', 498.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-633d944c70', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8367', 'Bruno Colaborador', 'cancelado', 323.67, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-633d944c70', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5326', 'Carla Colaborador', 'concluido', 393.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-633d944c70', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8157', 'Diego Colaborador', 'pendente', 481.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-633d944c70', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6377', 'Elena Colaborador', 'pendente', 223.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-633d944c70', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1221', 'Fábio Colaborador', 'pendente', 252.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-633d944c70', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3313', 'Gisele Colaborador', 'pendente', 63.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-633d944c70', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5123', 'Hugo Colaborador', 'cancelado', 141.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-633d944c70', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1891', 'Ana Valor', 'cancelado', 438.91, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6168', 'Bruno Valor', 'ativo', 131.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8490', 'Carla Valor', 'concluido', 214.9, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9512', 'Diego Valor', 'ativo', 25.12, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2211', 'Elena Valor', 'cancelado', 132.11, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9029', 'Fábio Valor', 'pendente', 250.29, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6987', 'Gisele Valor', 'cancelado', 369.87, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2486', 'Hugo Valor', 'concluido', 34.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-633d944c70');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6180', 'Ana Centro', 'ativo', 231.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3146', 'Bruno Centro', 'concluido', 361.46, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8082', 'Carla Centro', 'concluido', 210.82, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1180', 'Diego Centro', 'ativo', 71.8, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1824', 'Elena Centro', 'ativo', 498.24, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4260', 'Fábio Centro', 'ativo', 52.6, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6385', 'Gisele Centro', 'pendente', 153.85, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-633d944c70');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2151', 'Hugo Centro', 'cancelado', 381.51, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-633d944c70');
