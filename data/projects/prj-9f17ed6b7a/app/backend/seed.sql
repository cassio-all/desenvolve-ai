-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9f17ed6b7a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5991', 'Ana Nota', 'cancelado', 19.91, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7248', 'Bruno Nota', 'ativo', 192.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6732', 'Carla Nota', 'ativo', 177.32, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5871', 'Diego Nota', 'cancelado', 228.71, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1119', 'Elena Nota', 'cancelado', 211.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5630', 'Fábio Nota', 'concluido', 36.3, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5196', 'Gisele Nota', 'ativo', 41.96, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6094', 'Hugo Nota', 'concluido', 90.94, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1278', 'Ana Colaborador', 'concluido', 92.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5929', 'Bruno Colaborador', 'pendente', 239.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2460', 'Carla Colaborador', 'ativo', 284.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2103', 'Diego Colaborador', 'cancelado', 241.03, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5252', 'Elena Colaborador', 'ativo', 302.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2849', 'Fábio Colaborador', 'pendente', 308.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4925', 'Gisele Colaborador', 'pendente', 69.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7237', 'Hugo Colaborador', 'pendente', 482.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9f17ed6b7a', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7158', 'Ana Valor', 'concluido', 261.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9592', 'Bruno Valor', 'ativo', 335.92, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2169', 'Carla Valor', 'pendente', 441.69, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2910', 'Diego Valor', 'concluido', 389.1, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3065', 'Elena Valor', 'pendente', 60.65, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3409', 'Fábio Valor', 'pendente', 74.09, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7149', 'Gisele Valor', 'pendente', 271.49, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3498', 'Hugo Valor', 'concluido', 74.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6872', 'Ana Centro', 'ativo', 238.72, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5151', 'Bruno Centro', 'cancelado', 111.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3675', 'Carla Centro', 'cancelado', 116.75, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1277', 'Diego Centro', 'pendente', 172.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1996', 'Elena Centro', 'ativo', 259.96, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2655', 'Fábio Centro', 'cancelado', 286.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9507', 'Gisele Centro', 'cancelado', 445.07, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9812', 'Hugo Centro', 'ativo', 218.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9f17ed6b7a');
