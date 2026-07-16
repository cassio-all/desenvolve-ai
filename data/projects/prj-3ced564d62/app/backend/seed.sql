-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3ced564d62
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1725', 'Ana Nota', 'pendente', 477.25, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9607', 'Bruno Nota', 'cancelado', 426.07, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2571', 'Carla Nota', 'cancelado', 315.71, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7867', 'Diego Nota', 'cancelado', 298.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6244', 'Elena Nota', 'ativo', 402.44, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9152', 'Fábio Nota', 'ativo', 151.52, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5829', 'Gisele Nota', 'pendente', 418.29, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4279', 'Hugo Nota', 'cancelado', 432.79, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3ced564d62');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4080', 'Ana Colaborador', 'ativo', 360.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3ced564d62', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5104', 'Bruno Colaborador', 'ativo', 401.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3ced564d62', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1837', 'Carla Colaborador', 'pendente', 278.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3ced564d62', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2150', 'Diego Colaborador', 'concluido', 481.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3ced564d62', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3058', 'Elena Colaborador', 'concluido', 210.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3ced564d62', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3036', 'Fábio Colaborador', 'ativo', 120.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3ced564d62', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7470', 'Gisele Colaborador', 'concluido', 94.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3ced564d62', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9267', 'Hugo Colaborador', 'cancelado', 352.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3ced564d62', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8172', 'Ana Valor', 'ativo', 401.72, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4570', 'Bruno Valor', 'concluido', 15.7, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5891', 'Carla Valor', 'cancelado', 228.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3823', 'Diego Valor', 'cancelado', 428.23, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3576', 'Elena Valor', 'ativo', 145.76, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6601', 'Fábio Valor', 'pendente', 196.01, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7213', 'Gisele Valor', 'pendente', 82.13, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5833', 'Hugo Valor', 'pendente', 198.33, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3ced564d62');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4612', 'Ana Centro', 'ativo', 326.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9320', 'Bruno Centro', 'ativo', 233.2, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3366', 'Carla Centro', 'concluido', 43.66, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3454', 'Diego Centro', 'concluido', 204.54, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5071', 'Elena Centro', 'cancelado', 210.71, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4738', 'Fábio Centro', 'concluido', 67.38, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3607', 'Gisele Centro', 'cancelado', 126.07, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3ced564d62');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8695', 'Hugo Centro', 'cancelado', 506.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3ced564d62');
