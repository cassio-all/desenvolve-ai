-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8047c2f964
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1237', 'Ana Nota', 'pendente', 282.37, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6171', 'Bruno Nota', 'cancelado', 381.71, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4913', 'Carla Nota', 'pendente', 389.13, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1150', 'Diego Nota', 'concluido', 501.5, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2829', 'Elena Nota', 'pendente', 168.29, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2924', 'Fábio Nota', 'ativo', 349.24, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9681', 'Gisele Nota', 'pendente', 266.81, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9500', 'Hugo Nota', 'ativo', 435.0, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8047c2f964');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9624', 'Ana Colaborador', 'ativo', 376.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8047c2f964', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6462', 'Bruno Colaborador', 'concluido', 364.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8047c2f964', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8420', 'Carla Colaborador', 'ativo', 354.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8047c2f964', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4390', 'Diego Colaborador', 'concluido', 133.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8047c2f964', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6690', 'Elena Colaborador', 'concluido', 26.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8047c2f964', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6837', 'Fábio Colaborador', 'pendente', 258.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8047c2f964', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4621', 'Gisele Colaborador', 'pendente', 396.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8047c2f964', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8667', 'Hugo Colaborador', 'cancelado', 456.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8047c2f964', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8903', 'Ana Valor', 'cancelado', 429.03, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1846', 'Bruno Valor', 'concluido', 68.46, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8721', 'Carla Valor', 'pendente', 237.21, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9748', 'Diego Valor', 'ativo', 457.48, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4274', 'Elena Valor', 'concluido', 442.74, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5147', 'Fábio Valor', 'cancelado', 221.47, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4772', 'Gisele Valor', 'ativo', 127.72, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2061', 'Hugo Valor', 'pendente', 340.61, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8047c2f964');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5357', 'Ana Centro', 'pendente', 153.57, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2228', 'Bruno Centro', 'ativo', 442.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7193', 'Carla Centro', 'pendente', 61.93, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5647', 'Diego Centro', 'cancelado', 196.47, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4921', 'Elena Centro', 'pendente', 479.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8087', 'Fábio Centro', 'cancelado', 200.87, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1407', 'Gisele Centro', 'cancelado', 64.07, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8047c2f964');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6218', 'Hugo Centro', 'concluido', 412.18, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8047c2f964');
