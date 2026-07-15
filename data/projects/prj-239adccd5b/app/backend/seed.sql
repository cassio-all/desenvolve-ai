-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-239adccd5b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1082', 'Ana Nota', 'concluido', 410.82, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8274', 'Bruno Nota', 'concluido', 332.74, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6372', 'Carla Nota', 'ativo', 143.72, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5555', 'Diego Nota', 'cancelado', 465.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2526', 'Elena Nota', 'concluido', 495.26, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6039', 'Fábio Nota', 'cancelado', 10.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3350', 'Gisele Nota', 'concluido', 143.5, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2384', 'Hugo Nota', 'ativo', 193.84, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-239adccd5b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2150', 'Ana Colaborador', 'concluido', 491.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-239adccd5b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8783', 'Bruno Colaborador', 'cancelado', 87.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-239adccd5b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5633', 'Carla Colaborador', 'pendente', 416.33, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-239adccd5b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7720', 'Diego Colaborador', 'ativo', 17.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-239adccd5b', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5495', 'Elena Colaborador', 'cancelado', 444.95, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-239adccd5b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1217', 'Fábio Colaborador', 'pendente', 222.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-239adccd5b', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2420', 'Gisele Colaborador', 'ativo', 414.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-239adccd5b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2863', 'Hugo Colaborador', 'cancelado', 168.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-239adccd5b', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5283', 'Ana Valor', 'cancelado', 162.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6575', 'Bruno Valor', 'cancelado', 65.75, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8072', 'Carla Valor', 'ativo', 100.72, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6792', 'Diego Valor', 'ativo', 317.92, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5470', 'Elena Valor', 'concluido', 434.7, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3930', 'Fábio Valor', 'concluido', 369.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8947', 'Gisele Valor', 'cancelado', 129.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4390', 'Hugo Valor', 'concluido', 373.9, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-239adccd5b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1350', 'Ana Centro', 'concluido', 283.5, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6314', 'Bruno Centro', 'concluido', 153.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4483', 'Carla Centro', 'cancelado', 474.83, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7161', 'Diego Centro', 'pendente', 421.61, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2004', 'Elena Centro', 'ativo', 120.04, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6437', 'Fábio Centro', 'pendente', 494.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2855', 'Gisele Centro', 'cancelado', 488.55, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-239adccd5b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4898', 'Hugo Centro', 'concluido', 18.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-239adccd5b');
