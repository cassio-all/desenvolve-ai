-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8b354cbf13
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8941', 'Ana Nota', 'pendente', 499.41, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1430', 'Bruno Nota', 'concluido', 144.3, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2839', 'Carla Nota', 'cancelado', 458.39, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4361', 'Diego Nota', 'pendente', 453.61, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4882', 'Elena Nota', 'concluido', 228.82, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7913', 'Fábio Nota', 'pendente', 269.13, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9164', 'Gisele Nota', 'ativo', 501.64, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1454', 'Hugo Nota', 'concluido', 434.54, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8b354cbf13');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5122', 'Ana Colaborador', 'concluido', 421.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8146', 'Bruno Colaborador', 'concluido', 141.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4708', 'Carla Colaborador', 'ativo', 477.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1928', 'Diego Colaborador', 'ativo', 479.28, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5929', 'Elena Colaborador', 'pendente', 429.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4261', 'Fábio Colaborador', 'pendente', 192.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8218', 'Gisele Colaborador', 'concluido', 382.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1686', 'Hugo Colaborador', 'concluido', 426.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8b354cbf13', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6471', 'Ana Valor', 'cancelado', 44.71, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9821', 'Bruno Valor', 'pendente', 408.21, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6746', 'Carla Valor', 'concluido', 247.46, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3647', 'Diego Valor', 'cancelado', 106.47, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5386', 'Elena Valor', 'concluido', 23.86, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1039', 'Fábio Valor', 'cancelado', 50.39, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7861', 'Gisele Valor', 'pendente', 238.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8878', 'Hugo Valor', 'concluido', 218.78, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8b354cbf13');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4880', 'Ana Centro', 'ativo', 488.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7221', 'Bruno Centro', 'pendente', 292.21, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8768', 'Carla Centro', 'ativo', 387.68, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7761', 'Diego Centro', 'pendente', 237.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9954', 'Elena Centro', 'concluido', 449.54, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4729', 'Fábio Centro', 'pendente', 337.29, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2448', 'Gisele Centro', 'ativo', 404.48, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8b354cbf13');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1746', 'Hugo Centro', 'concluido', 57.46, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8b354cbf13');
