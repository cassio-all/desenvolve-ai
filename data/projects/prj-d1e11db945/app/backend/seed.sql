-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d1e11db945
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5652', 'Ana Nota', 'ativo', 166.52, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6641', 'Bruno Nota', 'pendente', 36.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7008', 'Carla Nota', 'ativo', 460.08, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3019', 'Diego Nota', 'cancelado', 400.19, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4740', 'Elena Nota', 'ativo', 187.4, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8639', 'Fábio Nota', 'cancelado', 286.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5264', 'Gisele Nota', 'ativo', 162.64, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4440', 'Hugo Nota', 'ativo', 34.4, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d1e11db945');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2779', 'Ana Colaborador', 'cancelado', 117.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d1e11db945', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3328', 'Bruno Colaborador', 'ativo', 153.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d1e11db945', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1805', 'Carla Colaborador', 'pendente', 88.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d1e11db945', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8006', 'Diego Colaborador', 'concluido', 390.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d1e11db945', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2350', 'Elena Colaborador', 'concluido', 303.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d1e11db945', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4965', 'Fábio Colaborador', 'pendente', 49.65, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d1e11db945', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5572', 'Gisele Colaborador', 'ativo', 175.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d1e11db945', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1291', 'Hugo Colaborador', 'cancelado', 12.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d1e11db945', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1697', 'Ana Valor', 'pendente', 246.97, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7464', 'Bruno Valor', 'ativo', 374.64, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9662', 'Carla Valor', 'concluido', 116.62, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4059', 'Diego Valor', 'cancelado', 330.59, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6005', 'Elena Valor', 'pendente', 470.05, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9545', 'Fábio Valor', 'pendente', 165.45, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8347', 'Gisele Valor', 'cancelado', 253.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2966', 'Hugo Valor', 'concluido', 119.66, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d1e11db945');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3283', 'Ana Centro', 'cancelado', 382.83, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9137', 'Bruno Centro', 'pendente', 411.37, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1107', 'Carla Centro', 'cancelado', 481.07, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6495', 'Diego Centro', 'cancelado', 194.95, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2564', 'Elena Centro', 'ativo', 15.64, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4322', 'Fábio Centro', 'concluido', 303.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8595', 'Gisele Centro', 'cancelado', 365.95, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d1e11db945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4149', 'Hugo Centro', 'pendente', 181.49, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d1e11db945');
