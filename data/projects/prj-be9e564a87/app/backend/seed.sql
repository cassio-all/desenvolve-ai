-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-be9e564a87
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8147', 'Ana Nota', 'cancelado', 251.47, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8202', 'Bruno Nota', 'concluido', 362.02, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8849', 'Carla Nota', 'pendente', 58.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8205', 'Diego Nota', 'pendente', 462.05, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2905', 'Elena Nota', 'pendente', 329.05, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9887', 'Fábio Nota', 'cancelado', 28.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4963', 'Gisele Nota', 'cancelado', 429.63, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9950', 'Hugo Nota', 'concluido', 239.5, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-be9e564a87');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6013', 'Ana Colaborador', 'pendente', 340.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-be9e564a87', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4116', 'Bruno Colaborador', 'ativo', 261.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-be9e564a87', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9134', 'Carla Colaborador', 'concluido', 501.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-be9e564a87', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2133', 'Diego Colaborador', 'pendente', 221.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-be9e564a87', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5046', 'Elena Colaborador', 'concluido', 180.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-be9e564a87', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8997', 'Fábio Colaborador', 'pendente', 19.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-be9e564a87', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9843', 'Gisele Colaborador', 'cancelado', 148.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-be9e564a87', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3224', 'Hugo Colaborador', 'ativo', 132.24, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-be9e564a87', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9743', 'Ana Valor', 'cancelado', 117.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2162', 'Bruno Valor', 'concluido', 441.62, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3724', 'Carla Valor', 'ativo', 157.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9925', 'Diego Valor', 'pendente', 299.25, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3459', 'Elena Valor', 'cancelado', 204.59, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9965', 'Fábio Valor', 'pendente', 379.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3081', 'Gisele Valor', 'pendente', 230.81, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2510', 'Hugo Valor', 'concluido', 265.1, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-be9e564a87');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2682', 'Ana Centro', 'concluido', 456.82, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7395', 'Bruno Centro', 'cancelado', 53.95, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9195', 'Carla Centro', 'cancelado', 111.95, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8244', 'Diego Centro', 'ativo', 272.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4572', 'Elena Centro', 'ativo', 455.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2998', 'Fábio Centro', 'concluido', 459.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6499', 'Gisele Centro', 'cancelado', 124.99, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-be9e564a87');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4086', 'Hugo Centro', 'concluido', 250.86, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-be9e564a87');
