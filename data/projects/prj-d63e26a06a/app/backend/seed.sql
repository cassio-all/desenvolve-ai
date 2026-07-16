-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d63e26a06a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3901', 'Ana Nota', 'pendente', 109.01, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8906', 'Bruno Nota', 'concluido', 219.06, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5574', 'Carla Nota', 'concluido', 455.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8747', 'Diego Nota', 'cancelado', 317.47, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6898', 'Elena Nota', 'concluido', 458.98, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7101', 'Fábio Nota', 'pendente', 391.01, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7848', 'Gisele Nota', 'ativo', 328.48, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3377', 'Hugo Nota', 'pendente', 443.77, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d63e26a06a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2269', 'Ana Colaborador', 'pendente', 222.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8604', 'Bruno Colaborador', 'ativo', 86.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2202', 'Carla Colaborador', 'concluido', 232.02, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8369', 'Diego Colaborador', 'pendente', 133.69, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2046', 'Elena Colaborador', 'concluido', 100.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8421', 'Fábio Colaborador', 'pendente', 314.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3312', 'Gisele Colaborador', 'ativo', 163.12, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8050', 'Hugo Colaborador', 'concluido', 490.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d63e26a06a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9840', 'Ana Valor', 'ativo', 398.4, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3094', 'Bruno Valor', 'concluido', 300.94, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3943', 'Carla Valor', 'cancelado', 149.43, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1348', 'Diego Valor', 'ativo', 413.48, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8426', 'Elena Valor', 'concluido', 214.26, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5650', 'Fábio Valor', 'concluido', 306.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6124', 'Gisele Valor', 'ativo', 151.24, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6614', 'Hugo Valor', 'concluido', 236.14, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d63e26a06a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5946', 'Ana Centro', 'concluido', 309.46, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6942', 'Bruno Centro', 'concluido', 29.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1782', 'Carla Centro', 'concluido', 117.82, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6087', 'Diego Centro', 'cancelado', 110.87, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8315', 'Elena Centro', 'cancelado', 243.15, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9344', 'Fábio Centro', 'ativo', 283.44, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5941', 'Gisele Centro', 'pendente', 179.41, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d63e26a06a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6980', 'Hugo Centro', 'ativo', 109.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d63e26a06a');
