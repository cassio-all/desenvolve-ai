-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1910936778
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3290', 'Ana Nota', 'concluido', 162.9, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1920', 'Bruno Nota', 'ativo', 359.2, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7998', 'Carla Nota', 'concluido', 309.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4641', 'Diego Nota', 'pendente', 226.41, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8991', 'Elena Nota', 'cancelado', 339.91, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9473', 'Fábio Nota', 'pendente', 454.73, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6189', 'Gisele Nota', 'pendente', 91.89, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8023', 'Hugo Nota', 'cancelado', 480.23, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1910936778');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8300', 'Ana Colaborador', 'ativo', 373.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1910936778', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9493', 'Bruno Colaborador', 'pendente', 84.93, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1910936778', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6495', 'Carla Colaborador', 'cancelado', 414.95, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1910936778', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8424', 'Diego Colaborador', 'ativo', 224.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1910936778', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1464', 'Elena Colaborador', 'ativo', 84.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1910936778', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6294', 'Fábio Colaborador', 'concluido', 432.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1910936778', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2466', 'Gisele Colaborador', 'concluido', 324.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1910936778', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6679', 'Hugo Colaborador', 'cancelado', 196.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1910936778', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2300', 'Ana Valor', 'ativo', 493.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1701', 'Bruno Valor', 'pendente', 147.01, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8124', 'Carla Valor', 'ativo', 121.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4229', 'Diego Valor', 'pendente', 272.29, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9302', 'Elena Valor', 'concluido', 273.02, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7644', 'Fábio Valor', 'ativo', 96.44, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7734', 'Gisele Valor', 'concluido', 367.34, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7953', 'Hugo Valor', 'pendente', 419.53, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1910936778');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6755', 'Ana Centro', 'cancelado', 167.55, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5015', 'Bruno Centro', 'cancelado', 150.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7187', 'Carla Centro', 'cancelado', 81.87, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4257', 'Diego Centro', 'pendente', 212.57, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2405', 'Elena Centro', 'pendente', 224.05, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1239', 'Fábio Centro', 'cancelado', 472.39, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3273', 'Gisele Centro', 'pendente', 422.73, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1910936778');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3408', 'Hugo Centro', 'ativo', 284.08, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1910936778');
