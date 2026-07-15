-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d1b4b2b000
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9786', 'Ana Nota', 'concluido', 97.86, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1072', 'Bruno Nota', 'ativo', 280.72, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5841', 'Carla Nota', 'pendente', 368.41, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5467', 'Diego Nota', 'cancelado', 154.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5109', 'Elena Nota', 'pendente', 251.09, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3960', 'Fábio Nota', 'ativo', 399.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6313', 'Gisele Nota', 'pendente', 133.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8342', 'Hugo Nota', 'concluido', 213.42, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d1b4b2b000');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7747', 'Ana Colaborador', 'cancelado', 457.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2070', 'Bruno Colaborador', 'concluido', 450.7, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6528', 'Carla Colaborador', 'ativo', 295.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5270', 'Diego Colaborador', 'concluido', 432.7, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2340', 'Elena Colaborador', 'ativo', 403.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1450', 'Fábio Colaborador', 'concluido', 224.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8329', 'Gisele Colaborador', 'pendente', 153.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4179', 'Hugo Colaborador', 'cancelado', 371.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d1b4b2b000', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2374', 'Ana Valor', 'concluido', 463.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7269', 'Bruno Valor', 'pendente', 482.69, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3115', 'Carla Valor', 'cancelado', 321.15, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7600', 'Diego Valor', 'ativo', 186.0, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9049', 'Elena Valor', 'pendente', 70.49, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7229', 'Fábio Valor', 'pendente', 62.29, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6766', 'Gisele Valor', 'concluido', 427.66, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6946', 'Hugo Valor', 'concluido', 289.46, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d1b4b2b000');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1180', 'Ana Centro', 'ativo', 161.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5698', 'Bruno Centro', 'concluido', 306.98, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6728', 'Carla Centro', 'ativo', 37.28, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6962', 'Diego Centro', 'concluido', 379.62, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3394', 'Elena Centro', 'concluido', 353.94, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4659', 'Fábio Centro', 'cancelado', 16.59, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2017', 'Gisele Centro', 'pendente', 260.17, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7098', 'Hugo Centro', 'concluido', 140.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d1b4b2b000');
