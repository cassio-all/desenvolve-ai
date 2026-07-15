-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ad25db1ea7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3597', 'Ana Nota', 'pendente', 245.97, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5217', 'Bruno Nota', 'pendente', 172.17, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3549', 'Carla Nota', 'pendente', 335.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6787', 'Diego Nota', 'cancelado', 177.87, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2170', 'Elena Nota', 'concluido', 481.7, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4337', 'Fábio Nota', 'pendente', 503.37, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6888', 'Gisele Nota', 'ativo', 368.88, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2566', 'Hugo Nota', 'concluido', 125.66, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ad25db1ea7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2446', 'Ana Colaborador', 'concluido', 384.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8845', 'Bruno Colaborador', 'pendente', 218.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7954', 'Carla Colaborador', 'concluido', 49.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3073', 'Diego Colaborador', 'pendente', 380.73, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6472', 'Elena Colaborador', 'ativo', 374.72, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4326', 'Fábio Colaborador', 'concluido', 373.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1506', 'Gisele Colaborador', 'concluido', 145.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2961', 'Hugo Colaborador', 'pendente', 149.61, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ad25db1ea7', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5074', 'Ana Valor', 'concluido', 450.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6561', 'Bruno Valor', 'pendente', 95.61, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8772', 'Carla Valor', 'ativo', 357.72, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9935', 'Diego Valor', 'cancelado', 99.35, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6395', 'Elena Valor', 'cancelado', 263.95, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4664', 'Fábio Valor', 'ativo', 246.64, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2962', 'Gisele Valor', 'concluido', 299.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2787', 'Hugo Valor', 'cancelado', 407.87, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ad25db1ea7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9871', 'Ana Centro', 'cancelado', 198.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7804', 'Bruno Centro', 'ativo', 118.04, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5414', 'Carla Centro', 'concluido', 144.14, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3075', 'Diego Centro', 'cancelado', 180.75, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8245', 'Elena Centro', 'pendente', 272.45, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2626', 'Fábio Centro', 'concluido', 226.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9243', 'Gisele Centro', 'cancelado', 212.43, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5683', 'Hugo Centro', 'cancelado', 16.83, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ad25db1ea7');
