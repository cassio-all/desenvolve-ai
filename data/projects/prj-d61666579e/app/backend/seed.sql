-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d61666579e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1092', 'Ana Nota', 'ativo', 490.92, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8186', 'Bruno Nota', 'concluido', 251.86, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1022', 'Carla Nota', 'concluido', 140.22, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3365', 'Diego Nota', 'pendente', 113.65, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6065', 'Elena Nota', 'pendente', 310.65, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4361', 'Fábio Nota', 'pendente', 163.61, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4597', 'Gisele Nota', 'pendente', 305.97, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6724', 'Hugo Nota', 'ativo', 137.24, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d61666579e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2537', 'Ana Colaborador', 'pendente', 405.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d61666579e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6743', 'Bruno Colaborador', 'cancelado', 137.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d61666579e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8576', 'Carla Colaborador', 'ativo', 475.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d61666579e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9849', 'Diego Colaborador', 'pendente', 448.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d61666579e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2838', 'Elena Colaborador', 'concluido', 138.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d61666579e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7532', 'Fábio Colaborador', 'ativo', 465.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d61666579e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7621', 'Gisele Colaborador', 'pendente', 456.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d61666579e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3826', 'Hugo Colaborador', 'concluido', 478.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d61666579e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1463', 'Ana Valor', 'cancelado', 24.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3595', 'Bruno Valor', 'cancelado', 195.95, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4254', 'Carla Valor', 'concluido', 52.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3343', 'Diego Valor', 'cancelado', 83.43, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4237', 'Elena Valor', 'pendente', 152.37, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7713', 'Fábio Valor', 'pendente', 117.13, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6886', 'Gisele Valor', 'concluido', 348.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9540', 'Hugo Valor', 'ativo', 35.4, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d61666579e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1313', 'Ana Centro', 'pendente', 63.13, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8438', 'Bruno Centro', 'concluido', 354.38, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4252', 'Carla Centro', 'ativo', 402.52, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6014', 'Diego Centro', 'concluido', 500.14, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9239', 'Elena Centro', 'cancelado', 82.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8645', 'Fábio Centro', 'pendente', 316.45, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6299', 'Gisele Centro', 'cancelado', 242.99, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d61666579e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8836', 'Hugo Centro', 'ativo', 28.36, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d61666579e');
