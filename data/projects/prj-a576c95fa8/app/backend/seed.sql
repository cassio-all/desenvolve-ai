-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a576c95fa8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1503', 'Ana Nota', 'cancelado', 185.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1769', 'Bruno Nota', 'pendente', 157.69, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7960', 'Carla Nota', 'ativo', 369.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1928', 'Diego Nota', 'ativo', 29.28, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3465', 'Elena Nota', 'pendente', 474.65, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5103', 'Fábio Nota', 'cancelado', 11.03, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3580', 'Gisele Nota', 'ativo', 235.8, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2902', 'Hugo Nota', 'concluido', 99.02, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a576c95fa8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8382', 'Ana Colaborador', 'concluido', 413.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6191', 'Bruno Colaborador', 'cancelado', 411.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3968', 'Carla Colaborador', 'ativo', 259.68, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2838', 'Diego Colaborador', 'concluido', 318.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2971', 'Elena Colaborador', 'cancelado', 239.71, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7867', 'Fábio Colaborador', 'cancelado', 208.67, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8688', 'Gisele Colaborador', 'ativo', 416.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7047', 'Hugo Colaborador', 'cancelado', 30.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a576c95fa8', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2574', 'Ana Valor', 'concluido', 135.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3292', 'Bruno Valor', 'ativo', 252.92, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7087', 'Carla Valor', 'cancelado', 310.87, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4395', 'Diego Valor', 'cancelado', 393.95, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3601', 'Elena Valor', 'pendente', 286.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2334', 'Fábio Valor', 'concluido', 233.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8181', 'Gisele Valor', 'pendente', 401.81, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6989', 'Hugo Valor', 'pendente', 469.89, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a576c95fa8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5320', 'Ana Centro', 'ativo', 263.2, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8669', 'Bruno Centro', 'pendente', 316.69, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9350', 'Carla Centro', 'concluido', 103.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1199', 'Diego Centro', 'cancelado', 251.99, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8833', 'Elena Centro', 'pendente', 388.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6332', 'Fábio Centro', 'ativo', 53.32, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1262', 'Gisele Centro', 'concluido', 402.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a576c95fa8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8290', 'Hugo Centro', 'concluido', 432.9, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a576c95fa8');
