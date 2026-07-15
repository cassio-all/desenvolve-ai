-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a75aaacb23
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6893', 'Ana Nota', 'pendente', 458.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4030', 'Bruno Nota', 'concluido', 500.3, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8036', 'Carla Nota', 'ativo', 160.36, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1192', 'Diego Nota', 'ativo', 81.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3651', 'Elena Nota', 'cancelado', 356.51, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5226', 'Fábio Nota', 'concluido', 452.26, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6616', 'Gisele Nota', 'ativo', 206.16, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9765', 'Hugo Nota', 'pendente', 117.65, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a75aaacb23');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6463', 'Ana Colaborador', 'cancelado', 504.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2063', 'Bruno Colaborador', 'cancelado', 50.63, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1795', 'Carla Colaborador', 'cancelado', 17.95, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5766', 'Diego Colaborador', 'concluido', 37.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7103', 'Elena Colaborador', 'cancelado', 491.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4084', 'Fábio Colaborador', 'ativo', 200.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8037', 'Gisele Colaborador', 'pendente', 250.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6015', 'Hugo Colaborador', 'cancelado', 500.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a75aaacb23', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2704', 'Ana Valor', 'ativo', 377.04, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4053', 'Bruno Valor', 'pendente', 160.53, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5591', 'Carla Valor', 'cancelado', 15.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8463', 'Diego Valor', 'cancelado', 84.63, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4268', 'Elena Valor', 'ativo', 362.68, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5745', 'Fábio Valor', 'pendente', 267.45, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7680', 'Gisele Valor', 'ativo', 296.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9880', 'Hugo Valor', 'ativo', 68.8, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a75aaacb23');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1346', 'Ana Centro', 'concluido', 483.46, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7761', 'Bruno Centro', 'pendente', 117.61, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9180', 'Carla Centro', 'ativo', 21.8, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8635', 'Diego Centro', 'cancelado', 386.35, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1260', 'Elena Centro', 'ativo', 452.6, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8908', 'Fábio Centro', 'ativo', 179.08, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3692', 'Gisele Centro', 'ativo', 396.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a75aaacb23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5834', 'Hugo Centro', 'concluido', 28.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a75aaacb23');
