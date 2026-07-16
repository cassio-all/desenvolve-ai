-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7d4eab9f4f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1977', 'Ana Nota', 'pendente', 149.77, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1772', 'Bruno Nota', 'ativo', 127.72, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4998', 'Carla Nota', 'concluido', 39.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8458', 'Diego Nota', 'concluido', 454.58, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5658', 'Elena Nota', 'concluido', 426.58, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7616', 'Fábio Nota', 'ativo', 346.16, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8471', 'Gisele Nota', 'cancelado', 174.71, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4641', 'Hugo Nota', 'pendente', 496.41, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7830', 'Ana Colaborador', 'concluido', 218.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4288', 'Bruno Colaborador', 'ativo', 412.88, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4179', 'Carla Colaborador', 'cancelado', 151.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4512', 'Diego Colaborador', 'ativo', 55.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8881', 'Elena Colaborador', 'pendente', 348.81, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2951', 'Fábio Colaborador', 'cancelado', 429.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9521', 'Gisele Colaborador', 'pendente', 395.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7841', 'Hugo Colaborador', 'pendente', 168.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7d4eab9f4f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7560', 'Ana Valor', 'ativo', 235.6, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2969', 'Bruno Valor', 'pendente', 29.69, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5833', 'Carla Valor', 'pendente', 328.33, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1130', 'Diego Valor', 'concluido', 211.3, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3566', 'Elena Valor', 'concluido', 375.66, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9014', 'Fábio Valor', 'concluido', 390.14, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8621', 'Gisele Valor', 'pendente', 236.21, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7989', 'Hugo Valor', 'pendente', 149.89, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2407', 'Ana Centro', 'cancelado', 404.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2799', 'Bruno Centro', 'cancelado', 247.99, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1615', 'Carla Centro', 'cancelado', 96.15, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6576', 'Diego Centro', 'ativo', 315.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3457', 'Elena Centro', 'pendente', 164.57, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9737', 'Fábio Centro', 'pendente', 67.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7962', 'Gisele Centro', 'concluido', 89.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5406', 'Hugo Centro', 'concluido', 114.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7d4eab9f4f');
