-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-351725c8d8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7912', 'Ana Nota', 'ativo', 329.12, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5746', 'Bruno Nota', 'concluido', 427.46, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2017', 'Carla Nota', 'pendente', 410.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4645', 'Diego Nota', 'pendente', 196.45, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8744', 'Elena Nota', 'ativo', 317.44, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3188', 'Fábio Nota', 'ativo', 51.88, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8157', 'Gisele Nota', 'pendente', 61.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6428', 'Hugo Nota', 'ativo', 54.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-351725c8d8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4251', 'Ana Colaborador', 'cancelado', 172.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-351725c8d8', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7759', 'Bruno Colaborador', 'cancelado', 247.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-351725c8d8', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5306', 'Carla Colaborador', 'concluido', 263.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-351725c8d8', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7086', 'Diego Colaborador', 'concluido', 120.86, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-351725c8d8', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9579', 'Elena Colaborador', 'cancelado', 205.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-351725c8d8', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2120', 'Fábio Colaborador', 'ativo', 321.2, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-351725c8d8', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4113', 'Gisele Colaborador', 'pendente', 371.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-351725c8d8', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2631', 'Hugo Colaborador', 'cancelado', 296.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-351725c8d8', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3217', 'Ana Valor', 'pendente', 372.17, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9674', 'Bruno Valor', 'concluido', 136.74, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9037', 'Carla Valor', 'pendente', 440.37, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7680', 'Diego Valor', 'ativo', 286.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6351', 'Elena Valor', 'cancelado', 73.51, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2031', 'Fábio Valor', 'cancelado', 240.31, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9598', 'Gisele Valor', 'concluido', 305.98, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2363', 'Hugo Valor', 'cancelado', 203.63, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-351725c8d8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9483', 'Ana Centro', 'cancelado', 404.83, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3168', 'Bruno Centro', 'ativo', 491.68, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3159', 'Carla Centro', 'cancelado', 391.59, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4702', 'Diego Centro', 'concluido', 487.02, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8587', 'Elena Centro', 'cancelado', 155.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7174', 'Fábio Centro', 'concluido', 341.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9312', 'Gisele Centro', 'ativo', 143.12, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-351725c8d8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8559', 'Hugo Centro', 'cancelado', 305.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-351725c8d8');
