-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f7d1f0659b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1969', 'Ana Nota', 'pendente', 309.69, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8320', 'Bruno Nota', 'ativo', 393.2, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7634', 'Carla Nota', 'concluido', 26.34, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5040', 'Diego Nota', 'ativo', 470.4, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3484', 'Elena Nota', 'ativo', 174.84, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9526', 'Fábio Nota', 'concluido', 425.26, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1144', 'Gisele Nota', 'ativo', 251.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8996', 'Hugo Nota', 'ativo', 279.96, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f7d1f0659b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7421', 'Ana Colaborador', 'pendente', 264.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5788', 'Bruno Colaborador', 'ativo', 87.88, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6991', 'Carla Colaborador', 'cancelado', 339.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2807', 'Diego Colaborador', 'cancelado', 188.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3357', 'Elena Colaborador', 'pendente', 283.57, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2503', 'Fábio Colaborador', 'cancelado', 225.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6488', 'Gisele Colaborador', 'ativo', 224.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5070', 'Hugo Colaborador', 'concluido', 90.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f7d1f0659b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9573', 'Ana Valor', 'pendente', 255.73, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6542', 'Bruno Valor', 'concluido', 85.42, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7367', 'Carla Valor', 'cancelado', 413.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5658', 'Diego Valor', 'concluido', 476.58, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2615', 'Elena Valor', 'cancelado', 176.15, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5240', 'Fábio Valor', 'ativo', 62.4, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4737', 'Gisele Valor', 'pendente', 77.37, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7628', 'Hugo Valor', 'ativo', 386.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f7d1f0659b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8894', 'Ana Centro', 'concluido', 108.94, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4365', 'Bruno Centro', 'pendente', 403.65, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3685', 'Carla Centro', 'pendente', 476.85, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1319', 'Diego Centro', 'cancelado', 193.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1149', 'Elena Centro', 'pendente', 181.49, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5917', 'Fábio Centro', 'pendente', 359.17, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9538', 'Gisele Centro', 'concluido', 65.38, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6344', 'Hugo Centro', 'ativo', 23.44, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f7d1f0659b');
