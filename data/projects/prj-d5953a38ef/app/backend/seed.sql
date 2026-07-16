-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d5953a38ef
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1037', 'Ana Nota', 'pendente', 140.37, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8844', 'Bruno Nota', 'ativo', 158.44, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5943', 'Carla Nota', 'cancelado', 279.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6755', 'Diego Nota', 'cancelado', 247.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7224', 'Elena Nota', 'ativo', 322.24, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4182', 'Fábio Nota', 'concluido', 471.82, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9489', 'Gisele Nota', 'pendente', 404.89, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2818', 'Hugo Nota', 'concluido', 28.18, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d5953a38ef');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1758', 'Ana Colaborador', 'concluido', 507.58, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7391', 'Bruno Colaborador', 'cancelado', 483.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4359', 'Carla Colaborador', 'cancelado', 23.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2347', 'Diego Colaborador', 'cancelado', 83.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9456', 'Elena Colaborador', 'ativo', 324.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2376', 'Fábio Colaborador', 'ativo', 333.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6732', 'Gisele Colaborador', 'ativo', 237.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6764', 'Hugo Colaborador', 'ativo', 457.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d5953a38ef', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4776', 'Ana Valor', 'ativo', 407.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5263', 'Bruno Valor', 'cancelado', 392.63, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5670', 'Carla Valor', 'concluido', 436.7, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1935', 'Diego Valor', 'cancelado', 499.35, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1624', 'Elena Valor', 'ativo', 486.24, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2933', 'Fábio Valor', 'pendente', 359.33, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5360', 'Gisele Valor', 'ativo', 173.6, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3309', 'Hugo Valor', 'pendente', 493.09, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d5953a38ef');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4129', 'Ana Centro', 'pendente', 131.29, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1757', 'Bruno Centro', 'pendente', 497.57, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2475', 'Carla Centro', 'cancelado', 14.75, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5073', 'Diego Centro', 'pendente', 160.73, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1813', 'Elena Centro', 'pendente', 128.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4709', 'Fábio Centro', 'pendente', 507.09, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1265', 'Gisele Centro', 'pendente', 252.65, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d5953a38ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1478', 'Hugo Centro', 'concluido', 244.78, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d5953a38ef');
