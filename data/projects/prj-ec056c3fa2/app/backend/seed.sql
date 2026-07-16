-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ec056c3fa2
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4539', 'Ana Nota', 'cancelado', 55.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5512', 'Bruno Nota', 'ativo', 205.12, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2475', 'Carla Nota', 'cancelado', 374.75, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3659', 'Diego Nota', 'cancelado', 196.59, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9806', 'Elena Nota', 'concluido', 468.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7695', 'Fábio Nota', 'cancelado', 196.95, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4448', 'Gisele Nota', 'ativo', 434.48, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4050', 'Hugo Nota', 'concluido', 490.5, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ec056c3fa2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4715', 'Ana Colaborador', 'cancelado', 287.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1421', 'Bruno Colaborador', 'pendente', 504.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8255', 'Carla Colaborador', 'cancelado', 132.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1723', 'Diego Colaborador', 'cancelado', 97.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5123', 'Elena Colaborador', 'cancelado', 431.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9639', 'Fábio Colaborador', 'cancelado', 56.39, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8468', 'Gisele Colaborador', 'ativo', 384.68, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8028', 'Hugo Colaborador', 'ativo', 140.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ec056c3fa2', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1248', 'Ana Valor', 'ativo', 302.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8117', 'Bruno Valor', 'pendente', 141.17, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9477', 'Carla Valor', 'pendente', 274.77, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8185', 'Diego Valor', 'pendente', 321.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5883', 'Elena Valor', 'cancelado', 258.83, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4286', 'Fábio Valor', 'concluido', 302.86, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5043', 'Gisele Valor', 'cancelado', 350.43, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5843', 'Hugo Valor', 'cancelado', 278.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ec056c3fa2');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2677', 'Ana Centro', 'pendente', 366.77, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5112', 'Bruno Centro', 'ativo', 31.12, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9424', 'Carla Centro', 'ativo', 284.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8056', 'Diego Centro', 'ativo', 60.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3106', 'Elena Centro', 'concluido', 211.06, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9404', 'Fábio Centro', 'ativo', 374.04, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5705', 'Gisele Centro', 'pendente', 167.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4808', 'Hugo Centro', 'ativo', 28.08, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ec056c3fa2');
