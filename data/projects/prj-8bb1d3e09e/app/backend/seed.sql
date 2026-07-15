-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8bb1d3e09e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2459', 'Ana Nota', 'cancelado', 344.59, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3806', 'Bruno Nota', 'concluido', 168.06, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7671', 'Carla Nota', 'cancelado', 66.71, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3954', 'Diego Nota', 'concluido', 409.54, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7014', 'Elena Nota', 'concluido', 330.14, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3948', 'Fábio Nota', 'ativo', 449.48, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4903', 'Gisele Nota', 'cancelado', 469.03, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3344', 'Hugo Nota', 'ativo', 13.44, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9462', 'Ana Colaborador', 'concluido', 334.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4153', 'Bruno Colaborador', 'pendente', 41.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2136', 'Carla Colaborador', 'ativo', 351.36, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8721', 'Diego Colaborador', 'pendente', 47.21, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2301', 'Elena Colaborador', 'pendente', 283.01, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1215', 'Fábio Colaborador', 'cancelado', 152.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3400', 'Gisele Colaborador', 'ativo', 234.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5696', 'Hugo Colaborador', 'ativo', 266.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8bb1d3e09e', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2379', 'Ana Valor', 'cancelado', 53.79, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5906', 'Bruno Valor', 'concluido', 109.06, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8861', 'Carla Valor', 'pendente', 138.61, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7672', 'Diego Valor', 'ativo', 296.72, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3545', 'Elena Valor', 'pendente', 385.45, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9107', 'Fábio Valor', 'cancelado', 481.07, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3807', 'Gisele Valor', 'cancelado', 248.07, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8423', 'Hugo Valor', 'cancelado', 464.23, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5390', 'Ana Centro', 'concluido', 283.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8960', 'Bruno Centro', 'ativo', 359.6, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5412', 'Carla Centro', 'ativo', 274.12, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9962', 'Diego Centro', 'concluido', 279.62, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4750', 'Elena Centro', 'concluido', 147.5, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3789', 'Fábio Centro', 'pendente', 157.89, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1068', 'Gisele Centro', 'ativo', 150.68, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7917', 'Hugo Centro', 'pendente', 469.17, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8bb1d3e09e');
