-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7d06d8de73
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6446', 'Ana Nota', 'concluido', 94.46, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3556', 'Bruno Nota', 'ativo', 105.56, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1129', 'Carla Nota', 'pendente', 221.29, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4010', 'Diego Nota', 'concluido', 180.1, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5249', 'Elena Nota', 'pendente', 162.49, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4992', 'Fábio Nota', 'ativo', 249.92, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5737', 'Gisele Nota', 'pendente', 187.37, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4545', 'Hugo Nota', 'pendente', 305.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7d06d8de73');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3264', 'Ana Colaborador', 'ativo', 152.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4130', 'Bruno Colaborador', 'concluido', 201.3, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2679', 'Carla Colaborador', 'cancelado', 206.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7060', 'Diego Colaborador', 'ativo', 10.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3726', 'Elena Colaborador', 'concluido', 297.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9987', 'Fábio Colaborador', 'cancelado', 189.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3221', 'Gisele Colaborador', 'pendente', 42.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1956', 'Hugo Colaborador', 'ativo', 69.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7d06d8de73', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2134', 'Ana Valor', 'concluido', 431.34, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1262', 'Bruno Valor', 'concluido', 172.62, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1867', 'Carla Valor', 'cancelado', 348.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1983', 'Diego Valor', 'cancelado', 149.83, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5858', 'Elena Valor', 'concluido', 398.58, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9559', 'Fábio Valor', 'cancelado', 445.59, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1536', 'Gisele Valor', 'ativo', 365.36, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4085', 'Hugo Valor', 'pendente', 110.85, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7d06d8de73');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9019', 'Ana Centro', 'cancelado', 290.19, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4987', 'Bruno Centro', 'cancelado', 249.87, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3725', 'Carla Centro', 'pendente', 347.25, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9071', 'Diego Centro', 'cancelado', 390.71, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1804', 'Elena Centro', 'ativo', 108.04, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3936', 'Fábio Centro', 'ativo', 209.36, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5331', 'Gisele Centro', 'cancelado', 83.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7d06d8de73');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1685', 'Hugo Centro', 'pendente', 156.85, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7d06d8de73');
