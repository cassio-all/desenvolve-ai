-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a0790c2f14
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2679', 'Ana Nota', 'cancelado', 266.79, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5857', 'Bruno Nota', 'pendente', 88.57, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2442', 'Carla Nota', 'concluido', 504.42, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4169', 'Diego Nota', 'pendente', 301.69, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3768', 'Elena Nota', 'ativo', 77.68, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9085', 'Fábio Nota', 'pendente', 340.85, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9510', 'Gisele Nota', 'concluido', 295.1, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9486', 'Hugo Nota', 'concluido', 224.86, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a0790c2f14');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2855', 'Ana Colaborador', 'cancelado', 268.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3203', 'Bruno Colaborador', 'cancelado', 52.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7230', 'Carla Colaborador', 'concluido', 332.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8497', 'Diego Colaborador', 'pendente', 184.97, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3026', 'Elena Colaborador', 'concluido', 430.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1137', 'Fábio Colaborador', 'pendente', 411.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4472', 'Gisele Colaborador', 'ativo', 194.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1548', 'Hugo Colaborador', 'ativo', 25.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a0790c2f14', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7247', 'Ana Valor', 'cancelado', 442.47, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1715', 'Bruno Valor', 'cancelado', 37.15, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2430', 'Carla Valor', 'concluido', 234.3, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1557', 'Diego Valor', 'pendente', 375.57, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9799', 'Elena Valor', 'cancelado', 167.99, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9365', 'Fábio Valor', 'pendente', 333.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6303', 'Gisele Valor', 'cancelado', 323.03, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7644', 'Hugo Valor', 'ativo', 56.44, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a0790c2f14');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2835', 'Ana Centro', 'cancelado', 68.35, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3754', 'Bruno Centro', 'concluido', 437.54, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2971', 'Carla Centro', 'cancelado', 249.71, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1389', 'Diego Centro', 'pendente', 133.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1390', 'Elena Centro', 'concluido', 353.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7985', 'Fábio Centro', 'pendente', 19.85, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3325', 'Gisele Centro', 'pendente', 333.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a0790c2f14');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2843', 'Hugo Centro', 'cancelado', 88.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a0790c2f14');
