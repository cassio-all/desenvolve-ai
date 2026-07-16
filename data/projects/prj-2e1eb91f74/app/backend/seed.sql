-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2e1eb91f74
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2244', 'Ana Nota', 'ativo', 52.44, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6835', 'Bruno Nota', 'cancelado', 438.35, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3560', 'Carla Nota', 'ativo', 255.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7224', 'Diego Nota', 'ativo', 32.24, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3806', 'Elena Nota', 'concluido', 228.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7074', 'Fábio Nota', 'concluido', 100.74, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9191', 'Gisele Nota', 'cancelado', 101.91, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2421', 'Hugo Nota', 'pendente', 394.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2e1eb91f74');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9432', 'Ana Colaborador', 'ativo', 504.32, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9989', 'Bruno Colaborador', 'pendente', 149.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3841', 'Carla Colaborador', 'pendente', 198.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1234', 'Diego Colaborador', 'concluido', 492.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3955', 'Elena Colaborador', 'cancelado', 379.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9175', 'Fábio Colaborador', 'cancelado', 371.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5056', 'Gisele Colaborador', 'ativo', 260.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1691', 'Hugo Colaborador', 'cancelado', 486.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2e1eb91f74', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4799', 'Ana Valor', 'cancelado', 37.99, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3401', 'Bruno Valor', 'pendente', 134.01, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3730', 'Carla Valor', 'concluido', 177.3, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5167', 'Diego Valor', 'cancelado', 261.67, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7628', 'Elena Valor', 'ativo', 56.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4783', 'Fábio Valor', 'cancelado', 397.83, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6439', 'Gisele Valor', 'cancelado', 214.39, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6465', 'Hugo Valor', 'pendente', 264.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2e1eb91f74');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7887', 'Ana Centro', 'cancelado', 408.87, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3941', 'Bruno Centro', 'pendente', 419.41, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2251', 'Carla Centro', 'cancelado', 442.51, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6535', 'Diego Centro', 'cancelado', 255.35, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1858', 'Elena Centro', 'concluido', 318.58, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8839', 'Fábio Centro', 'cancelado', 438.39, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4486', 'Gisele Centro', 'concluido', 144.86, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4606', 'Hugo Centro', 'concluido', 96.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2e1eb91f74');
