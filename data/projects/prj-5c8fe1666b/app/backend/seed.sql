-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5c8fe1666b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3231', 'Ana Nota', 'cancelado', 122.31, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3872', 'Bruno Nota', 'ativo', 228.72, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2606', 'Carla Nota', 'concluido', 116.06, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5290', 'Diego Nota', 'concluido', 122.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1624', 'Elena Nota', 'ativo', 306.24, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7604', 'Fábio Nota', 'ativo', 16.04, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4996', 'Gisele Nota', 'ativo', 279.96, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2259', 'Hugo Nota', 'cancelado', 322.59, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5c8fe1666b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5229', 'Ana Colaborador', 'pendente', 362.29, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5569', 'Bruno Colaborador', 'pendente', 265.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7978', 'Carla Colaborador', 'concluido', 149.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6765', 'Diego Colaborador', 'pendente', 67.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9903', 'Elena Colaborador', 'cancelado', 429.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8196', 'Fábio Colaborador', 'ativo', 431.96, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1336', 'Gisele Colaborador', 'ativo', 173.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6621', 'Hugo Colaborador', 'pendente', 326.21, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5c8fe1666b', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3171', 'Ana Valor', 'cancelado', 481.71, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4705', 'Bruno Valor', 'pendente', 117.05, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5849', 'Carla Valor', 'pendente', 378.49, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5330', 'Diego Valor', 'concluido', 233.3, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3779', 'Elena Valor', 'cancelado', 437.79, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8772', 'Fábio Valor', 'ativo', 187.72, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8476', 'Gisele Valor', 'ativo', 384.76, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4386', 'Hugo Valor', 'concluido', 103.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5c8fe1666b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9702', 'Ana Centro', 'concluido', 457.02, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5017', 'Bruno Centro', 'pendente', 130.17, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8814', 'Carla Centro', 'concluido', 348.14, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9752', 'Diego Centro', 'ativo', 287.52, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2193', 'Elena Centro', 'pendente', 241.93, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1896', 'Fábio Centro', 'ativo', 58.96, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7312', 'Gisele Centro', 'ativo', 323.12, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3276', 'Hugo Centro', 'ativo', 32.76, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5c8fe1666b');
