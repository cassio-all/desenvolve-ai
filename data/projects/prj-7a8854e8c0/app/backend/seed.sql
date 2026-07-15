-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7a8854e8c0
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7036', 'Ana Nota', 'ativo', 190.36, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3100', 'Bruno Nota', 'ativo', 11.0, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5593', 'Carla Nota', 'pendente', 335.93, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7580', 'Diego Nota', 'ativo', 75.8, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4159', 'Elena Nota', 'cancelado', 391.59, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1109', 'Fábio Nota', 'pendente', 431.09, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5312', 'Gisele Nota', 'ativo', 493.12, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2699', 'Hugo Nota', 'cancelado', 436.99, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7a8854e8c0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9189', 'Ana Colaborador', 'pendente', 21.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9945', 'Bruno Colaborador', 'pendente', 59.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6569', 'Carla Colaborador', 'pendente', 495.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3493', 'Diego Colaborador', 'pendente', 264.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4116', 'Elena Colaborador', 'ativo', 181.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4951', 'Fábio Colaborador', 'cancelado', 239.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6416', 'Gisele Colaborador', 'ativo', 284.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8079', 'Hugo Colaborador', 'cancelado', 10.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7a8854e8c0', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2173', 'Ana Valor', 'pendente', 271.73, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6698', 'Bruno Valor', 'concluido', 76.98, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2483', 'Carla Valor', 'cancelado', 384.83, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4550', 'Diego Valor', 'concluido', 115.5, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7085', 'Elena Valor', 'pendente', 390.85, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1643', 'Fábio Valor', 'cancelado', 186.43, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2915', 'Gisele Valor', 'cancelado', 449.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1175', 'Hugo Valor', 'cancelado', 131.75, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7a8854e8c0');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4580', 'Ana Centro', 'ativo', 255.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9078', 'Bruno Centro', 'concluido', 120.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2613', 'Carla Centro', 'pendente', 416.13, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5968', 'Diego Centro', 'ativo', 399.68, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8424', 'Elena Centro', 'ativo', 54.24, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6620', 'Fábio Centro', 'ativo', 246.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2384', 'Gisele Centro', 'ativo', 133.84, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9018', 'Hugo Centro', 'concluido', 270.18, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7a8854e8c0');
