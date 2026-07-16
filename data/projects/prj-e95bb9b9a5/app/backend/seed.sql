-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e95bb9b9a5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4735', 'Ana Nota', 'cancelado', 87.35, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9603', 'Bruno Nota', 'cancelado', 416.03, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6556', 'Carla Nota', 'ativo', 205.56, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9329', 'Diego Nota', 'pendente', 263.29, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4769', 'Elena Nota', 'pendente', 437.69, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2898', 'Fábio Nota', 'concluido', 318.98, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8632', 'Gisele Nota', 'ativo', 426.32, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8234', 'Hugo Nota', 'concluido', 112.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2543', 'Ana Colaborador', 'cancelado', 195.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1638', 'Bruno Colaborador', 'concluido', 396.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9840', 'Carla Colaborador', 'ativo', 308.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3760', 'Diego Colaborador', 'ativo', 177.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2734', 'Elena Colaborador', 'concluido', 57.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8659', 'Fábio Colaborador', 'cancelado', 36.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6960', 'Gisele Colaborador', 'ativo', 409.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8798', 'Hugo Colaborador', 'concluido', 177.98, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e95bb9b9a5', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4846', 'Ana Valor', 'concluido', 508.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4204', 'Bruno Valor', 'ativo', 362.04, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9981', 'Carla Valor', 'pendente', 249.81, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6952', 'Diego Valor', 'ativo', 499.52, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4223', 'Elena Valor', 'cancelado', 242.23, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4679', 'Fábio Valor', 'cancelado', 276.79, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5046', 'Gisele Valor', 'concluido', 200.46, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6131', 'Hugo Valor', 'cancelado', 411.31, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4944', 'Ana Centro', 'ativo', 439.44, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2407', 'Bruno Centro', 'cancelado', 414.07, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7456', 'Carla Centro', 'ativo', 434.56, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8821', 'Diego Centro', 'pendente', 18.21, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1220', 'Elena Centro', 'ativo', 482.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9814', 'Fábio Centro', 'concluido', 438.14, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4655', 'Gisele Centro', 'cancelado', 76.55, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1055', 'Hugo Centro', 'cancelado', 340.55, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e95bb9b9a5');
