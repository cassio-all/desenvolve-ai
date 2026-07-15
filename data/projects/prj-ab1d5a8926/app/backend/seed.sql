-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ab1d5a8926
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5952', 'Ana Nota', 'ativo', 289.52, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7616', 'Bruno Nota', 'ativo', 236.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1361', 'Carla Nota', 'pendente', 373.61, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4026', 'Diego Nota', 'concluido', 80.26, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8699', 'Elena Nota', 'cancelado', 376.99, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8322', 'Fábio Nota', 'concluido', 93.22, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4817', 'Gisele Nota', 'pendente', 98.17, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6756', 'Hugo Nota', 'ativo', 307.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ab1d5a8926');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4426', 'Ana Colaborador', 'concluido', 244.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2360', 'Bruno Colaborador', 'ativo', 293.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6796', 'Carla Colaborador', 'ativo', 347.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8320', 'Diego Colaborador', 'ativo', 293.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8816', 'Elena Colaborador', 'ativo', 238.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5721', 'Fábio Colaborador', 'pendente', 407.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6121', 'Gisele Colaborador', 'pendente', 201.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3370', 'Hugo Colaborador', 'concluido', 493.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ab1d5a8926', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2484', 'Ana Valor', 'ativo', 364.84, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5944', 'Bruno Valor', 'ativo', 19.44, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7661', 'Carla Valor', 'pendente', 346.61, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9294', 'Diego Valor', 'concluido', 432.94, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9901', 'Elena Valor', 'pendente', 69.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5068', 'Fábio Valor', 'ativo', 30.68, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5264', 'Gisele Valor', 'ativo', 442.64, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2780', 'Hugo Valor', 'ativo', 207.8, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ab1d5a8926');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3562', 'Ana Centro', 'concluido', 185.62, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4016', 'Bruno Centro', 'ativo', 180.16, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4249', 'Carla Centro', 'pendente', 32.49, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4863', 'Diego Centro', 'cancelado', 258.63, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3434', 'Elena Centro', 'concluido', 384.34, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8238', 'Fábio Centro', 'concluido', 292.38, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3203', 'Gisele Centro', 'cancelado', 192.03, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4123', 'Hugo Centro', 'cancelado', 41.23, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ab1d5a8926');
