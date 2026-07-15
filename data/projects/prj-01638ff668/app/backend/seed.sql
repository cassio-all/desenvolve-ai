-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-01638ff668
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3705', 'Ana Nota', 'pendente', 127.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9428', 'Bruno Nota', 'ativo', 504.28, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7759', 'Carla Nota', 'cancelado', 177.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3512', 'Diego Nota', 'ativo', 475.12, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3197', 'Elena Nota', 'pendente', 491.97, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2281', 'Fábio Nota', 'pendente', 482.81, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5597', 'Gisele Nota', 'pendente', 165.97, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8795', 'Hugo Nota', 'cancelado', 117.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-01638ff668');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1466', 'Ana Colaborador', 'concluido', 104.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-01638ff668', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6378', 'Bruno Colaborador', 'concluido', 93.78, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-01638ff668', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5474', 'Carla Colaborador', 'concluido', 54.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-01638ff668', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3257', 'Diego Colaborador', 'pendente', 92.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-01638ff668', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1740', 'Elena Colaborador', 'ativo', 27.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-01638ff668', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6659', 'Fábio Colaborador', 'cancelado', 286.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-01638ff668', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3587', 'Gisele Colaborador', 'cancelado', 285.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-01638ff668', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3673', 'Hugo Colaborador', 'pendente', 176.73, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-01638ff668', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3838', 'Ana Valor', 'concluido', 138.38, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8589', 'Bruno Valor', 'pendente', 295.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7380', 'Carla Valor', 'ativo', 143.8, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5167', 'Diego Valor', 'cancelado', 261.67, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3469', 'Elena Valor', 'pendente', 294.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5177', 'Fábio Valor', 'pendente', 51.77, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3478', 'Gisele Valor', 'concluido', 444.78, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9491', 'Hugo Valor', 'cancelado', 214.91, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-01638ff668');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1862', 'Ana Centro', 'concluido', 178.62, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8049', 'Bruno Centro', 'pendente', 50.49, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1976', 'Carla Centro', 'ativo', 249.76, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4489', 'Diego Centro', 'pendente', 334.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8922', 'Elena Centro', 'concluido', 299.22, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6997', 'Fábio Centro', 'pendente', 79.97, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7241', 'Gisele Centro', 'pendente', 392.41, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-01638ff668');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6269', 'Hugo Centro', 'pendente', 362.69, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-01638ff668');
