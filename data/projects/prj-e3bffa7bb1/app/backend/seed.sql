-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e3bffa7bb1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6802', 'Ana Nota', 'concluido', 328.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1185', 'Bruno Nota', 'pendente', 311.85, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1460', 'Carla Nota', 'ativo', 324.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3721', 'Diego Nota', 'pendente', 327.21, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5523', 'Elena Nota', 'cancelado', 285.23, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6630', 'Fábio Nota', 'concluido', 136.3, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9992', 'Gisele Nota', 'ativo', 169.92, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6278', 'Hugo Nota', 'concluido', 152.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2491', 'Ana Colaborador', 'cancelado', 144.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9985', 'Bruno Colaborador', 'pendente', 369.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9518', 'Carla Colaborador', 'concluido', 255.18, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8687', 'Diego Colaborador', 'cancelado', 376.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7417', 'Elena Colaborador', 'pendente', 24.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8274', 'Fábio Colaborador', 'concluido', 142.74, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3645', 'Gisele Colaborador', 'pendente', 446.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7898', 'Hugo Colaborador', 'concluido', 478.98, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e3bffa7bb1', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4749', 'Ana Valor', 'pendente', 287.49, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1171', 'Bruno Valor', 'cancelado', 481.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9524', 'Carla Valor', 'ativo', 145.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4412', 'Diego Valor', 'ativo', 274.12, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2328', 'Elena Valor', 'ativo', 453.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6064', 'Fábio Valor', 'ativo', 450.64, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5699', 'Gisele Valor', 'cancelado', 156.99, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2198', 'Hugo Valor', 'concluido', 121.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1968', 'Ana Centro', 'ativo', 299.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1476', 'Bruno Centro', 'ativo', 154.76, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4194', 'Carla Centro', 'concluido', 21.94, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9957', 'Diego Centro', 'pendente', 199.57, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8829', 'Elena Centro', 'pendente', 288.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2708', 'Fábio Centro', 'ativo', 227.08, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9245', 'Gisele Centro', 'pendente', 172.45, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9106', 'Hugo Centro', 'concluido', 501.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e3bffa7bb1');
