-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bc5368fa82
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4203', 'Ana Nota', 'cancelado', 502.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6556', 'Bruno Nota', 'ativo', 45.56, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9359', 'Carla Nota', 'cancelado', 133.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7966', 'Diego Nota', 'concluido', 449.66, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4130', 'Elena Nota', 'concluido', 71.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4538', 'Fábio Nota', 'concluido', 165.38, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7981', 'Gisele Nota', 'pendente', 39.81, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4495', 'Hugo Nota', 'cancelado', 94.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-bc5368fa82');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5460', 'Ana Colaborador', 'ativo', 474.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7394', 'Bruno Colaborador', 'concluido', 343.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2423', 'Carla Colaborador', 'cancelado', 444.23, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5309', 'Diego Colaborador', 'pendente', 223.09, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6311', 'Elena Colaborador', 'cancelado', 13.11, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7470', 'Fábio Colaborador', 'concluido', 114.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8551', 'Gisele Colaborador', 'cancelado', 145.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5695', 'Hugo Colaborador', 'cancelado', 496.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bc5368fa82', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6582', 'Ana Valor', 'concluido', 75.82, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6789', 'Bruno Valor', 'pendente', 437.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3620', 'Carla Valor', 'ativo', 206.2, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9809', 'Diego Valor', 'pendente', 398.09, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5492', 'Elena Valor', 'ativo', 124.92, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6473', 'Fábio Valor', 'pendente', 44.73, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4808', 'Gisele Valor', 'ativo', 408.08, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7788', 'Hugo Valor', 'ativo', 297.88, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-bc5368fa82');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3521', 'Ana Centro', 'pendente', 245.21, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2207', 'Bruno Centro', 'cancelado', 172.07, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8801', 'Carla Centro', 'pendente', 338.01, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5317', 'Diego Centro', 'pendente', 353.17, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8022', 'Elena Centro', 'concluido', 160.22, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8223', 'Fábio Centro', 'cancelado', 302.23, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4333', 'Gisele Centro', 'pendente', 463.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-bc5368fa82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5975', 'Hugo Centro', 'cancelado', 29.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-bc5368fa82');
