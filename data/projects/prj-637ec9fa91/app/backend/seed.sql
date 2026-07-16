-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-637ec9fa91
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4179', 'Ana Nota', 'cancelado', 431.79, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5614', 'Bruno Nota', 'concluido', 276.14, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7610', 'Carla Nota', 'concluido', 86.1, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6439', 'Diego Nota', 'cancelado', 94.39, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9982', 'Elena Nota', 'concluido', 119.82, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3165', 'Fábio Nota', 'pendente', 201.65, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8543', 'Gisele Nota', 'cancelado', 405.43, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6578', 'Hugo Nota', 'concluido', 325.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-637ec9fa91');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6270', 'Ana Colaborador', 'concluido', 322.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7443', 'Bruno Colaborador', 'cancelado', 174.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7807', 'Carla Colaborador', 'cancelado', 388.07, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4110', 'Diego Colaborador', 'concluido', 461.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6750', 'Elena Colaborador', 'concluido', 17.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8706', 'Fábio Colaborador', 'concluido', 67.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4555', 'Gisele Colaborador', 'cancelado', 225.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8669', 'Hugo Colaborador', 'pendente', 106.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-637ec9fa91', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9334', 'Ana Valor', 'concluido', 483.34, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1120', 'Bruno Valor', 'ativo', 471.2, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1266', 'Carla Valor', 'concluido', 502.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8354', 'Diego Valor', 'concluido', 353.54, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2564', 'Elena Valor', 'ativo', 215.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3495', 'Fábio Valor', 'cancelado', 164.95, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5782', 'Gisele Valor', 'concluido', 377.82, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3896', 'Hugo Valor', 'ativo', 228.96, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-637ec9fa91');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4068', 'Ana Centro', 'ativo', 370.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3909', 'Bruno Centro', 'pendente', 279.09, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7431', 'Carla Centro', 'cancelado', 64.31, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3257', 'Diego Centro', 'pendente', 42.57, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8139', 'Elena Centro', 'cancelado', 421.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9798', 'Fábio Centro', 'concluido', 387.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9282', 'Gisele Centro', 'concluido', 72.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-637ec9fa91');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4199', 'Hugo Centro', 'cancelado', 231.99, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-637ec9fa91');
