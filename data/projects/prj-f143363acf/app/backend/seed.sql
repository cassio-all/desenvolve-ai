-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f143363acf
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8668', 'Ana Nota', 'ativo', 436.68, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6080', 'Bruno Nota', 'ativo', 450.8, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6532', 'Carla Nota', 'ativo', 35.32, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5303', 'Diego Nota', 'cancelado', 463.03, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4211', 'Elena Nota', 'cancelado', 292.11, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2336', 'Fábio Nota', 'ativo', 333.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3801', 'Gisele Nota', 'pendente', 238.01, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6152', 'Hugo Nota', 'ativo', 161.52, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f143363acf');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1907', 'Ana Colaborador', 'cancelado', 199.07, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f143363acf', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6084', 'Bruno Colaborador', 'ativo', 150.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f143363acf', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7100', 'Carla Colaborador', 'ativo', 291.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f143363acf', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6697', 'Diego Colaborador', 'pendente', 296.97, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f143363acf', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6373', 'Elena Colaborador', 'pendente', 473.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f143363acf', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6376', 'Fábio Colaborador', 'ativo', 293.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f143363acf', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2959', 'Gisele Colaborador', 'cancelado', 289.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f143363acf', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5216', 'Hugo Colaborador', 'ativo', 122.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f143363acf', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2229', 'Ana Valor', 'pendente', 502.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8381', 'Bruno Valor', 'pendente', 153.81, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7154', 'Carla Valor', 'concluido', 391.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8785', 'Diego Valor', 'pendente', 497.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2372', 'Elena Valor', 'ativo', 183.72, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7274', 'Fábio Valor', 'concluido', 502.74, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6854', 'Gisele Valor', 'concluido', 448.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3109', 'Hugo Valor', 'pendente', 491.09, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f143363acf');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3350', 'Ana Centro', 'concluido', 343.5, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1792', 'Bruno Centro', 'ativo', 247.92, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6731', 'Carla Centro', 'cancelado', 237.31, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4560', 'Diego Centro', 'ativo', 455.6, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4294', 'Elena Centro', 'concluido', 52.94, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9717', 'Fábio Centro', 'pendente', 57.17, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2092', 'Gisele Centro', 'ativo', 160.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f143363acf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3660', 'Hugo Centro', 'ativo', 326.6, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f143363acf');
