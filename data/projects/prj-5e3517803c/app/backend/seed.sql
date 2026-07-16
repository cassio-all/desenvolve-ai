-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5e3517803c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9617', 'Ana Nota', 'pendente', 46.17, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8534', 'Bruno Nota', 'concluido', 275.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5968', 'Carla Nota', 'ativo', 19.68, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5218', 'Diego Nota', 'concluido', 32.18, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5134', 'Elena Nota', 'concluido', 461.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7253', 'Fábio Nota', 'pendente', 132.53, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8368', 'Gisele Nota', 'ativo', 383.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6968', 'Hugo Nota', 'ativo', 329.68, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5e3517803c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8939', 'Ana Colaborador', 'cancelado', 369.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5e3517803c', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7012', 'Bruno Colaborador', 'ativo', 480.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5e3517803c', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4984', 'Carla Colaborador', 'ativo', 99.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5e3517803c', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1288', 'Diego Colaborador', 'ativo', 382.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5e3517803c', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9224', 'Elena Colaborador', 'ativo', 122.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5e3517803c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8337', 'Fábio Colaborador', 'pendente', 383.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5e3517803c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7119', 'Gisele Colaborador', 'cancelado', 21.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5e3517803c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9376', 'Hugo Colaborador', 'ativo', 413.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5e3517803c', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6737', 'Ana Valor', 'pendente', 507.37, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9059', 'Bruno Valor', 'cancelado', 120.59, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1221', 'Carla Valor', 'pendente', 392.21, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3172', 'Diego Valor', 'ativo', 231.72, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7464', 'Elena Valor', 'ativo', 54.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6044', 'Fábio Valor', 'ativo', 220.44, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8341', 'Gisele Valor', 'pendente', 313.41, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2114', 'Hugo Valor', 'concluido', 131.14, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5e3517803c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8141', 'Ana Centro', 'pendente', 301.41, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8263', 'Bruno Centro', 'cancelado', 342.63, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3578', 'Carla Centro', 'concluido', 115.78, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5369', 'Diego Centro', 'pendente', 93.69, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5621', 'Elena Centro', 'pendente', 396.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8127', 'Fábio Centro', 'cancelado', 191.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9215', 'Gisele Centro', 'cancelado', 132.15, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5e3517803c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3845', 'Hugo Centro', 'pendente', 298.45, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5e3517803c');
