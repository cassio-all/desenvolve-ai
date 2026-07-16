-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0aba5bed5e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9028', 'Ana Nota', 'ativo', 200.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2585', 'Bruno Nota', 'pendente', 335.85, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5576', 'Carla Nota', 'ativo', 195.76, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8068', 'Diego Nota', 'ativo', 490.68, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3565', 'Elena Nota', 'pendente', 385.65, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3079', 'Fábio Nota', 'cancelado', 450.79, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1102', 'Gisele Nota', 'concluido', 481.02, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4889', 'Hugo Nota', 'pendente', 338.89, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0aba5bed5e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6072', 'Ana Colaborador', 'ativo', 350.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7502', 'Bruno Colaborador', 'concluido', 175.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5882', 'Carla Colaborador', 'concluido', 38.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3006', 'Diego Colaborador', 'concluido', 180.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7485', 'Elena Colaborador', 'pendente', 214.85, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2393', 'Fábio Colaborador', 'pendente', 23.93, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8818', 'Gisele Colaborador', 'concluido', 498.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8909', 'Hugo Colaborador', 'pendente', 199.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0aba5bed5e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6733', 'Ana Valor', 'pendente', 27.33, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5062', 'Bruno Valor', 'concluido', 400.62, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5290', 'Carla Valor', 'concluido', 142.9, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3582', 'Diego Valor', 'concluido', 155.82, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5736', 'Elena Valor', 'ativo', 337.36, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2425', 'Fábio Valor', 'pendente', 74.25, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2354', 'Gisele Valor', 'concluido', 373.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8420', 'Hugo Valor', 'ativo', 144.2, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0aba5bed5e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2665', 'Ana Centro', 'pendente', 436.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2989', 'Bruno Centro', 'pendente', 369.89, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8061', 'Carla Centro', 'pendente', 120.61, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6946', 'Diego Centro', 'concluido', 259.46, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1737', 'Elena Centro', 'pendente', 67.37, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2937', 'Fábio Centro', 'pendente', 509.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2305', 'Gisele Centro', 'pendente', 303.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5309', 'Hugo Centro', 'pendente', 413.09, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0aba5bed5e');
