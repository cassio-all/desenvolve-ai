-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e940b1da9d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9375', 'Ana Nota', 'cancelado', 263.75, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8480', 'Bruno Nota', 'ativo', 434.8, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8446', 'Carla Nota', 'concluido', 444.46, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5342', 'Diego Nota', 'concluido', 223.42, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7428', 'Elena Nota', 'ativo', 384.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6498', 'Fábio Nota', 'concluido', 194.98, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6244', 'Gisele Nota', 'ativo', 42.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1570', 'Hugo Nota', 'concluido', 145.7, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e940b1da9d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2576', 'Ana Colaborador', 'ativo', 345.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3072', 'Bruno Colaborador', 'ativo', 220.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7944', 'Carla Colaborador', 'ativo', 219.44, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2629', 'Diego Colaborador', 'pendente', 96.29, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9155', 'Elena Colaborador', 'cancelado', 121.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9375', 'Fábio Colaborador', 'cancelado', 23.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5177', 'Gisele Colaborador', 'pendente', 441.77, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7333', 'Hugo Colaborador', 'pendente', 233.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e940b1da9d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8647', 'Ana Valor', 'cancelado', 86.47, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4397', 'Bruno Valor', 'pendente', 263.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9312', 'Carla Valor', 'ativo', 303.12, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6480', 'Diego Valor', 'ativo', 154.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2287', 'Elena Valor', 'cancelado', 352.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3057', 'Fábio Valor', 'pendente', 150.57, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9362', 'Gisele Valor', 'concluido', 123.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4676', 'Hugo Valor', 'ativo', 426.76, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e940b1da9d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1607', 'Ana Centro', 'cancelado', 206.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2451', 'Bruno Centro', 'cancelado', 144.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2146', 'Carla Centro', 'concluido', 461.46, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5202', 'Diego Centro', 'concluido', 162.02, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2419', 'Elena Centro', 'cancelado', 254.19, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7193', 'Fábio Centro', 'pendente', 71.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7108', 'Gisele Centro', 'ativo', 81.08, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e940b1da9d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2943', 'Hugo Centro', 'cancelado', 449.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e940b1da9d');
