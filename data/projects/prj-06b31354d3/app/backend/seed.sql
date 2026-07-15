-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-06b31354d3
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5740', 'Ana Nota', 'ativo', 177.4, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1891', 'Bruno Nota', 'cancelado', 388.91, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2758', 'Carla Nota', 'concluido', 37.58, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6478', 'Diego Nota', 'concluido', 384.78, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2596', 'Elena Nota', 'ativo', 335.96, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2154', 'Fábio Nota', 'concluido', 281.54, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1236', 'Gisele Nota', 'ativo', 292.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1784', 'Hugo Nota', 'ativo', 487.84, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-06b31354d3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7010', 'Ana Colaborador', 'concluido', 30.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-06b31354d3', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1776', 'Bruno Colaborador', 'ativo', 37.76, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-06b31354d3', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1350', 'Carla Colaborador', 'concluido', 63.5, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-06b31354d3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2095', 'Diego Colaborador', 'cancelado', 370.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-06b31354d3', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7369', 'Elena Colaborador', 'pendente', 33.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-06b31354d3', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4613', 'Fábio Colaborador', 'pendente', 256.13, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-06b31354d3', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3693', 'Gisele Colaborador', 'pendente', 336.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-06b31354d3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9968', 'Hugo Colaborador', 'ativo', 369.68, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-06b31354d3', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7662', 'Ana Valor', 'concluido', 16.62, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8259', 'Bruno Valor', 'cancelado', 132.59, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5798', 'Carla Valor', 'concluido', 477.98, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9011', 'Diego Valor', 'cancelado', 30.11, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2495', 'Elena Valor', 'cancelado', 244.95, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4969', 'Fábio Valor', 'pendente', 189.69, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5843', 'Gisele Valor', 'cancelado', 398.43, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3137', 'Hugo Valor', 'pendente', 241.37, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-06b31354d3');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2995', 'Ana Centro', 'cancelado', 29.95, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4184', 'Bruno Centro', 'ativo', 251.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2871', 'Carla Centro', 'cancelado', 28.71, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3485', 'Diego Centro', 'pendente', 404.85, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9677', 'Elena Centro', 'pendente', 366.77, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5527', 'Fábio Centro', 'cancelado', 125.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6202', 'Gisele Centro', 'concluido', 502.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-06b31354d3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3991', 'Hugo Centro', 'cancelado', 229.91, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-06b31354d3');
