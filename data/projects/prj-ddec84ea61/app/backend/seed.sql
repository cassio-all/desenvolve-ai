-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ddec84ea61
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9216', 'Ana Nota', 'ativo', 212.16, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2552', 'Bruno Nota', 'ativo', 75.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6676', 'Carla Nota', 'ativo', 496.76, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4454', 'Diego Nota', 'concluido', 374.54, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9287', 'Elena Nota', 'cancelado', 462.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3239', 'Fábio Nota', 'cancelado', 42.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6701', 'Gisele Nota', 'pendente', 157.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8141', 'Hugo Nota', 'pendente', 91.41, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ddec84ea61');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6826', 'Ana Colaborador', 'concluido', 488.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3981', 'Bruno Colaborador', 'pendente', 289.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3873', 'Carla Colaborador', 'pendente', 288.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9030', 'Diego Colaborador', 'concluido', 90.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1579', 'Elena Colaborador', 'cancelado', 435.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9830', 'Fábio Colaborador', 'concluido', 148.3, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1480', 'Gisele Colaborador', 'ativo', 274.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8999', 'Hugo Colaborador', 'cancelado', 239.99, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ddec84ea61', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4791', 'Ana Valor', 'cancelado', 217.91, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2843', 'Bruno Valor', 'cancelado', 28.43, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9499', 'Carla Valor', 'cancelado', 294.99, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1909', 'Diego Valor', 'pendente', 229.09, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6053', 'Elena Valor', 'pendente', 460.53, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8601', 'Fábio Valor', 'pendente', 326.01, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9876', 'Gisele Valor', 'ativo', 28.76, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4876', 'Hugo Valor', 'ativo', 208.76, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ddec84ea61');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2884', 'Ana Centro', 'ativo', 38.84, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9632', 'Bruno Centro', 'ativo', 216.32, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9541', 'Carla Centro', 'pendente', 195.41, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8341', 'Diego Centro', 'pendente', 503.41, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6191', 'Elena Centro', 'cancelado', 461.91, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1351', 'Fábio Centro', 'cancelado', 433.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5525', 'Gisele Centro', 'pendente', 415.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ddec84ea61');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4107', 'Hugo Centro', 'cancelado', 401.07, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ddec84ea61');
