-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a6a39f36d1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4022', 'Ana Nota', 'concluido', 470.22, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7961', 'Bruno Nota', 'pendente', 389.61, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5687', 'Carla Nota', 'cancelado', 166.87, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2253', 'Diego Nota', 'pendente', 72.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3612', 'Elena Nota', 'ativo', 96.12, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3229', 'Fábio Nota', 'pendente', 452.29, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2113', 'Gisele Nota', 'pendente', 331.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2856', 'Hugo Nota', 'ativo', 508.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a6a39f36d1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7116', 'Ana Colaborador', 'ativo', 361.16, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8904', 'Bruno Colaborador', 'ativo', 169.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4260', 'Carla Colaborador', 'ativo', 92.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1174', 'Diego Colaborador', 'concluido', 191.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4696', 'Elena Colaborador', 'ativo', 316.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8478', 'Fábio Colaborador', 'concluido', 344.78, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6635', 'Gisele Colaborador', 'cancelado', 66.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1048', 'Hugo Colaborador', 'ativo', 490.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a6a39f36d1', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7739', 'Ana Valor', 'cancelado', 457.39, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9556', 'Bruno Valor', 'ativo', 355.56, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3234', 'Carla Valor', 'concluido', 462.34, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7700', 'Diego Valor', 'ativo', 127.0, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4482', 'Elena Valor', 'concluido', 114.82, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6382', 'Fábio Valor', 'concluido', 23.82, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1940', 'Gisele Valor', 'ativo', 319.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2413', 'Hugo Valor', 'pendente', 304.13, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a6a39f36d1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1846', 'Ana Centro', 'concluido', 488.46, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4436', 'Bruno Centro', 'ativo', 84.36, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1150', 'Carla Centro', 'concluido', 31.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7540', 'Diego Centro', 'ativo', 355.4, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4613', 'Elena Centro', 'pendente', 256.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9612', 'Fábio Centro', 'ativo', 256.12, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5788', 'Gisele Centro', 'ativo', 237.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6060', 'Hugo Centro', 'ativo', 340.6, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a6a39f36d1');
