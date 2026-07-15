-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b1fc612f4e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3362', 'Ana Nota', 'concluido', 103.62, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2143', 'Bruno Nota', 'cancelado', 271.43, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3450', 'Carla Nota', 'concluido', 424.5, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7004', 'Diego Nota', 'ativo', 370.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2362', 'Elena Nota', 'concluido', 413.62, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2775', 'Fábio Nota', 'cancelado', 297.75, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3318', 'Gisele Nota', 'concluido', 393.18, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3073', 'Hugo Nota', 'pendente', 440.73, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b1fc612f4e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3239', 'Ana Colaborador', 'cancelado', 112.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5853', 'Bruno Colaborador', 'pendente', 158.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5959', 'Carla Colaborador', 'cancelado', 99.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7769', 'Diego Colaborador', 'pendente', 317.69, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7173', 'Elena Colaborador', 'pendente', 161.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9227', 'Fábio Colaborador', 'cancelado', 222.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4113', 'Gisele Colaborador', 'pendente', 291.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1488', 'Hugo Colaborador', 'ativo', 354.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b1fc612f4e', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1551', 'Ana Valor', 'cancelado', 195.51, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8255', 'Bruno Valor', 'cancelado', 462.55, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6180', 'Carla Valor', 'ativo', 251.8, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1577', 'Diego Valor', 'pendente', 225.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7122', 'Elena Valor', 'concluido', 341.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5710', 'Fábio Valor', 'concluido', 117.1, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6053', 'Gisele Valor', 'pendente', 420.53, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6318', 'Hugo Valor', 'concluido', 403.18, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b1fc612f4e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5126', 'Ana Centro', 'concluido', 391.26, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7206', 'Bruno Centro', 'concluido', 462.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9204', 'Carla Centro', 'ativo', 332.04, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1789', 'Diego Centro', 'pendente', 207.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3077', 'Elena Centro', 'pendente', 140.77, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6807', 'Fábio Centro', 'cancelado', 478.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6601', 'Gisele Centro', 'pendente', 56.01, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1315', 'Hugo Centro', 'cancelado', 253.15, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b1fc612f4e');
