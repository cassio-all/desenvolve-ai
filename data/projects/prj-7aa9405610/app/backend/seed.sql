-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7aa9405610
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4049', 'Ana Nota', 'pendente', 90.49, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5665', 'Bruno Nota', 'pendente', 336.65, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5274', 'Carla Nota', 'concluido', 212.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6290', 'Diego Nota', 'concluido', 392.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2152', 'Elena Nota', 'ativo', 491.52, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1062', 'Fábio Nota', 'concluido', 240.62, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1566', 'Gisele Nota', 'concluido', 245.66, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8484', 'Hugo Nota', 'ativo', 444.84, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7aa9405610');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6421', 'Ana Colaborador', 'pendente', 314.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7aa9405610', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7579', 'Bruno Colaborador', 'cancelado', 315.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7aa9405610', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7627', 'Carla Colaborador', 'cancelado', 476.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7aa9405610', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7792', 'Diego Colaborador', 'ativo', 257.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7aa9405610', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2072', 'Elena Colaborador', 'ativo', 320.72, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7aa9405610', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1809', 'Fábio Colaborador', 'pendente', 458.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7aa9405610', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4945', 'Gisele Colaborador', 'pendente', 189.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7aa9405610', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2289', 'Hugo Colaborador', 'pendente', 132.89, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7aa9405610', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9322', 'Ana Valor', 'concluido', 313.22, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8060', 'Bruno Valor', 'ativo', 390.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4211', 'Carla Valor', 'cancelado', 252.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7369', 'Diego Valor', 'pendente', 503.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2192', 'Elena Valor', 'ativo', 251.92, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4841', 'Fábio Valor', 'pendente', 448.41, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7196', 'Gisele Valor', 'ativo', 201.96, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8756', 'Hugo Valor', 'ativo', 177.56, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7aa9405610');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2218', 'Ana Centro', 'concluido', 502.18, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1439', 'Bruno Centro', 'cancelado', 424.39, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3112', 'Carla Centro', 'ativo', 241.12, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7419', 'Diego Centro', 'cancelado', 464.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6072', 'Elena Centro', 'ativo', 230.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5241', 'Fábio Centro', 'pendente', 132.41, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7083', 'Gisele Centro', 'cancelado', 170.83, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7aa9405610');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5782', 'Hugo Centro', 'concluido', 477.82, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7aa9405610');
