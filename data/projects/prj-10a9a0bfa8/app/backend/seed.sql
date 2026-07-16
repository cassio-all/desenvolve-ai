-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-10a9a0bfa8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3102', 'Ana Nota', 'concluido', 241.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8954', 'Bruno Nota', 'concluido', 109.54, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1212', 'Carla Nota', 'ativo', 302.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7490', 'Diego Nota', 'concluido', 314.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2736', 'Elena Nota', 'ativo', 97.36, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4207', 'Fábio Nota', 'cancelado', 242.07, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2868', 'Gisele Nota', 'ativo', 168.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8303', 'Hugo Nota', 'cancelado', 113.03, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4203', 'Ana Colaborador', 'cancelado', 172.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8083', 'Bruno Colaborador', 'cancelado', 500.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2424', 'Carla Colaborador', 'ativo', 284.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4590', 'Diego Colaborador', 'concluido', 75.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2128', 'Elena Colaborador', 'ativo', 201.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9677', 'Fábio Colaborador', 'pendente', 196.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4804', 'Gisele Colaborador', 'ativo', 228.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8579', 'Hugo Colaborador', 'cancelado', 255.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-10a9a0bfa8', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7769', 'Ana Valor', 'pendente', 187.69, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2600', 'Bruno Valor', 'ativo', 146.0, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9430', 'Carla Valor', 'concluido', 424.3, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6197', 'Diego Valor', 'pendente', 111.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8617', 'Elena Valor', 'pendente', 506.17, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9474', 'Fábio Valor', 'concluido', 214.74, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9099', 'Gisele Valor', 'cancelado', 160.99, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7259', 'Hugo Valor', 'cancelado', 372.59, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1549', 'Ana Centro', 'pendente', 95.49, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6777', 'Bruno Centro', 'pendente', 367.77, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9583', 'Carla Centro', 'cancelado', 455.83, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6040', 'Diego Centro', 'ativo', 380.4, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5727', 'Elena Centro', 'cancelado', 67.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1736', 'Fábio Centro', 'ativo', 347.36, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7260', 'Gisele Centro', 'ativo', 502.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2831', 'Hugo Centro', 'cancelado', 358.31, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-10a9a0bfa8');
