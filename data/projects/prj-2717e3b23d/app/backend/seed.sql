-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2717e3b23d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3154', 'Ana Nota', 'concluido', 91.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1079', 'Bruno Nota', 'cancelado', 240.79, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2061', 'Carla Nota', 'pendente', 300.61, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4935', 'Diego Nota', 'cancelado', 39.35, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3280', 'Elena Nota', 'ativo', 62.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8489', 'Fábio Nota', 'pendente', 434.89, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8533', 'Gisele Nota', 'pendente', 155.33, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9166', 'Hugo Nota', 'concluido', 321.66, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2717e3b23d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2405', 'Ana Colaborador', 'pendente', 154.05, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9433', 'Bruno Colaborador', 'pendente', 294.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6780', 'Carla Colaborador', 'ativo', 107.8, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3230', 'Diego Colaborador', 'concluido', 102.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9854', 'Elena Colaborador', 'concluido', 98.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6329', 'Fábio Colaborador', 'pendente', 83.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2647', 'Gisele Colaborador', 'cancelado', 26.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9962', 'Hugo Colaborador', 'concluido', 39.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2717e3b23d', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2324', 'Ana Valor', 'ativo', 473.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8397', 'Bruno Valor', 'pendente', 223.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8545', 'Carla Valor', 'pendente', 85.45, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7598', 'Diego Valor', 'concluido', 275.98, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8559', 'Elena Valor', 'cancelado', 105.59, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8009', 'Fábio Valor', 'pendente', 450.09, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1621', 'Gisele Valor', 'pendente', 186.21, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8946', 'Hugo Valor', 'concluido', 29.46, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2717e3b23d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6145', 'Ana Centro', 'pendente', 491.45, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2682', 'Bruno Centro', 'concluido', 426.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2810', 'Carla Centro', 'concluido', 38.1, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7919', 'Diego Centro', 'cancelado', 309.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6461', 'Elena Centro', 'pendente', 84.61, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1746', 'Fábio Centro', 'concluido', 57.46, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9225', 'Gisele Centro', 'pendente', 182.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2717e3b23d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3900', 'Hugo Centro', 'ativo', 489.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2717e3b23d');
