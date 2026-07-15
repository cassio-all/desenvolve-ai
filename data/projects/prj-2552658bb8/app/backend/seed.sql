-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2552658bb8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3443', 'Ana Nota', 'cancelado', 374.43, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8047', 'Bruno Nota', 'cancelado', 360.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5844', 'Carla Nota', 'ativo', 348.44, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4571', 'Diego Nota', 'cancelado', 505.71, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9397', 'Elena Nota', 'pendente', 413.97, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7342', 'Fábio Nota', 'concluido', 283.42, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1641', 'Gisele Nota', 'pendente', 456.41, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6267', 'Hugo Nota', 'cancelado', 122.67, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2552658bb8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6232', 'Ana Colaborador', 'ativo', 122.32, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2552658bb8', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2072', 'Bruno Colaborador', 'ativo', 500.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2552658bb8', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1316', 'Carla Colaborador', 'ativo', 243.16, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2552658bb8', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3488', 'Diego Colaborador', 'ativo', 484.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2552658bb8', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9774', 'Elena Colaborador', 'concluido', 237.74, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2552658bb8', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6754', 'Fábio Colaborador', 'concluido', 217.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2552658bb8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6298', 'Gisele Colaborador', 'concluido', 252.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2552658bb8', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2341', 'Hugo Colaborador', 'pendente', 13.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2552658bb8', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7768', 'Ana Valor', 'ativo', 237.68, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2556', 'Bruno Valor', 'ativo', 305.56, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7353', 'Carla Valor', 'pendente', 143.53, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9827', 'Diego Valor', 'cancelado', 408.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1191', 'Elena Valor', 'cancelado', 231.91, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2572', 'Fábio Valor', 'ativo', 405.72, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1946', 'Gisele Valor', 'concluido', 19.46, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2122', 'Hugo Valor', 'concluido', 481.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2552658bb8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5907', 'Ana Centro', 'cancelado', 429.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7956', 'Bruno Centro', 'ativo', 269.56, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5213', 'Carla Centro', 'pendente', 372.13, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7685', 'Diego Centro', 'pendente', 106.85, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2516', 'Elena Centro', 'ativo', 275.16, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8680', 'Fábio Centro', 'ativo', 36.8, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7059', 'Gisele Centro', 'cancelado', 200.59, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2552658bb8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1762', 'Hugo Centro', 'concluido', 177.62, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2552658bb8');
