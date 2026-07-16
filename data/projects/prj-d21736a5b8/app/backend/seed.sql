-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d21736a5b8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6167', 'Ana Nota', 'cancelado', 271.67, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2544', 'Bruno Nota', 'ativo', 95.44, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1708', 'Carla Nota', 'ativo', 277.08, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9831', 'Diego Nota', 'cancelado', 268.31, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3278', 'Elena Nota', 'concluido', 192.78, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9122', 'Fábio Nota', 'concluido', 241.22, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1074', 'Gisele Nota', 'concluido', 490.74, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5030', 'Hugo Nota', 'concluido', 320.3, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d21736a5b8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4379', 'Ana Colaborador', 'cancelado', 353.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3080', 'Bruno Colaborador', 'ativo', 240.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2107', 'Carla Colaborador', 'cancelado', 81.07, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3854', 'Diego Colaborador', 'concluido', 418.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4633', 'Elena Colaborador', 'pendente', 256.33, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8090', 'Fábio Colaborador', 'concluido', 50.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5660', 'Gisele Colaborador', 'ativo', 276.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5906', 'Hugo Colaborador', 'concluido', 199.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d21736a5b8', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3844', 'Ana Valor', 'ativo', 178.44, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1819', 'Bruno Valor', 'cancelado', 258.19, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8878', 'Carla Valor', 'concluido', 478.78, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5596', 'Diego Valor', 'ativo', 55.96, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4716', 'Elena Valor', 'ativo', 237.16, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2461', 'Fábio Valor', 'pendente', 124.61, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1271', 'Gisele Valor', 'cancelado', 342.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7829', 'Hugo Valor', 'pendente', 368.29, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d21736a5b8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1309', 'Ana Centro', 'pendente', 233.09, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2299', 'Bruno Centro', 'cancelado', 322.99, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1589', 'Carla Centro', 'pendente', 115.89, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5467', 'Diego Centro', 'cancelado', 64.67, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2638', 'Elena Centro', 'concluido', 496.38, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2857', 'Fábio Centro', 'pendente', 288.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8640', 'Gisele Centro', 'ativo', 96.4, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d21736a5b8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4372', 'Hugo Centro', 'ativo', 263.72, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d21736a5b8');
