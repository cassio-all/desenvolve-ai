-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7592229bb7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8333', 'Ana Nota', 'pendente', 403.33, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6068', 'Bruno Nota', 'ativo', 120.68, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5858', 'Carla Nota', 'concluido', 378.58, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7730', 'Diego Nota', 'concluido', 87.3, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7930', 'Elena Nota', 'concluido', 179.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4973', 'Fábio Nota', 'pendente', 79.73, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9047', 'Gisele Nota', 'cancelado', 470.47, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9691', 'Hugo Nota', 'cancelado', 286.91, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7592229bb7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8106', 'Ana Colaborador', 'concluido', 41.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7592229bb7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3020', 'Bruno Colaborador', 'ativo', 170.2, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7592229bb7', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5475', 'Carla Colaborador', 'cancelado', 94.75, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7592229bb7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3296', 'Diego Colaborador', 'ativo', 32.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7592229bb7', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5629', 'Elena Colaborador', 'pendente', 126.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7592229bb7', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4989', 'Fábio Colaborador', 'pendente', 159.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7592229bb7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1478', 'Gisele Colaborador', 'concluido', 94.78, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7592229bb7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8020', 'Hugo Colaborador', 'ativo', 380.2, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7592229bb7', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2784', 'Ana Valor', 'ativo', 37.84, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9996', 'Bruno Valor', 'ativo', 109.96, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3352', 'Carla Valor', 'ativo', 393.52, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7820', 'Diego Valor', 'ativo', 308.2, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7918', 'Elena Valor', 'concluido', 429.18, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6107', 'Fábio Valor', 'cancelado', 301.07, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6623', 'Gisele Valor', 'cancelado', 336.23, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1751', 'Hugo Valor', 'cancelado', 137.51, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7592229bb7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2857', 'Ana Centro', 'pendente', 358.57, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8455', 'Bruno Centro', 'cancelado', 404.55, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4796', 'Carla Centro', 'ativo', 407.96, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4321', 'Diego Centro', 'pendente', 473.21, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2782', 'Elena Centro', 'concluido', 347.82, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3917', 'Fábio Centro', 'pendente', 129.17, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9087', 'Gisele Centro', 'cancelado', 250.87, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7592229bb7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2246', 'Hugo Centro', 'concluido', 392.46, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7592229bb7');
