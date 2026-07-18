-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b79a22dca0
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4786', 'Ana Nota', 'concluido', 357.86, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3896', 'Bruno Nota', 'ativo', 148.96, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2716', 'Carla Nota', 'ativo', 367.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3166', 'Diego Nota', 'concluido', 41.66, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2817', 'Elena Nota', 'pendente', 238.17, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6132', 'Fábio Nota', 'ativo', 411.32, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1080', 'Gisele Nota', 'ativo', 20.8, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3157', 'Hugo Nota', 'pendente', 421.57, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b79a22dca0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8255', 'Ana Colaborador', 'cancelado', 342.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4784', 'Bruno Colaborador', 'ativo', 387.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7720', 'Carla Colaborador', 'ativo', 457.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1544', 'Diego Colaborador', 'ativo', 505.44, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6941', 'Elena Colaborador', 'pendente', 249.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8940', 'Fábio Colaborador', 'ativo', 219.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7713', 'Gisele Colaborador', 'pendente', 147.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6154', 'Hugo Colaborador', 'concluido', 461.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b79a22dca0', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8113', 'Ana Valor', 'pendente', 21.13, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5210', 'Bruno Valor', 'concluido', 22.1, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6400', 'Carla Valor', 'ativo', 214.0, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4188', 'Diego Valor', 'ativo', 471.88, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3232', 'Elena Valor', 'ativo', 392.32, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8709', 'Fábio Valor', 'pendente', 267.09, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5197', 'Gisele Valor', 'pendente', 441.97, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8036', 'Hugo Valor', 'ativo', 60.36, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b79a22dca0');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7951', 'Ana Centro', 'cancelado', 279.51, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2373', 'Bruno Centro', 'pendente', 343.73, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2851', 'Carla Centro', 'cancelado', 88.51, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5666', 'Diego Centro', 'concluido', 446.66, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5966', 'Elena Centro', 'concluido', 49.66, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4775', 'Fábio Centro', 'cancelado', 77.75, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7479', 'Gisele Centro', 'cancelado', 334.79, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b79a22dca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5358', 'Hugo Centro', 'concluido', 493.58, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b79a22dca0');
