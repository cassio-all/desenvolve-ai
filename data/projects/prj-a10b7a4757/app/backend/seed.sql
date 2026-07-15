-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a10b7a4757
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9093', 'Ana Nota', 'pendente', 480.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8567', 'Bruno Nota', 'cancelado', 385.67, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6344', 'Carla Nota', 'ativo', 123.44, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4406', 'Diego Nota', 'concluido', 204.06, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2619', 'Elena Nota', 'cancelado', 506.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2951', 'Fábio Nota', 'cancelado', 29.51, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6724', 'Gisele Nota', 'ativo', 417.24, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8804', 'Hugo Nota', 'ativo', 418.04, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a10b7a4757');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9084', 'Ana Colaborador', 'ativo', 380.84, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3824', 'Bruno Colaborador', 'ativo', 368.24, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7300', 'Carla Colaborador', 'ativo', 383.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9877', 'Diego Colaborador', 'pendente', 418.77, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4332', 'Elena Colaborador', 'ativo', 213.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5948', 'Fábio Colaborador', 'ativo', 189.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2828', 'Gisele Colaborador', 'ativo', 128.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5237', 'Hugo Colaborador', 'pendente', 412.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a10b7a4757', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1138', 'Ana Valor', 'concluido', 251.38, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8669', 'Bruno Valor', 'pendente', 296.69, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2520', 'Carla Valor', 'ativo', 375.2, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2118', 'Diego Valor', 'concluido', 111.18, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6039', 'Elena Valor', 'cancelado', 90.39, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3759', 'Fábio Valor', 'cancelado', 207.59, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1285', 'Gisele Valor', 'pendente', 172.85, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5649', 'Hugo Valor', 'pendente', 276.49, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a10b7a4757');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2086', 'Ana Centro', 'concluido', 450.86, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2201', 'Bruno Centro', 'pendente', 372.01, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5917', 'Carla Centro', 'pendente', 499.17, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7769', 'Diego Centro', 'pendente', 297.69, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5487', 'Elena Centro', 'cancelado', 404.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9455', 'Fábio Centro', 'cancelado', 234.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7678', 'Gisele Centro', 'concluido', 466.78, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a10b7a4757');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2242', 'Hugo Centro', 'concluido', 72.42, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a10b7a4757');
