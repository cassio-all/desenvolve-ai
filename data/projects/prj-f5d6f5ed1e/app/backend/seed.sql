-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f5d6f5ed1e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1239', 'Ana Nota', 'cancelado', 332.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8657', 'Bruno Nota', 'pendente', 246.57, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9696', 'Carla Nota', 'ativo', 406.96, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5480', 'Diego Nota', 'ativo', 444.8, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2469', 'Elena Nota', 'pendente', 374.69, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3844', 'Fábio Nota', 'ativo', 128.44, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3706', 'Gisele Nota', 'concluido', 147.06, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1431', 'Hugo Nota', 'cancelado', 474.31, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3600', 'Ana Colaborador', 'ativo', 236.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5154', 'Bruno Colaborador', 'concluido', 271.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6231', 'Carla Colaborador', 'cancelado', 222.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9954', 'Diego Colaborador', 'concluido', 329.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1373', 'Elena Colaborador', 'pendente', 123.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6092', 'Fábio Colaborador', 'ativo', 70.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6378', 'Gisele Colaborador', 'concluido', 463.78, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5977', 'Hugo Colaborador', 'pendente', 209.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4562', 'Ana Valor', 'concluido', 65.62, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1868', 'Bruno Valor', 'ativo', 398.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2084', 'Carla Valor', 'ativo', 200.84, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8131', 'Diego Valor', 'cancelado', 121.31, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1394', 'Elena Valor', 'concluido', 23.94, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4656', 'Fábio Valor', 'ativo', 286.56, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9782', 'Gisele Valor', 'concluido', 217.82, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4598', 'Hugo Valor', 'concluido', 485.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9321', 'Ana Centro', 'pendente', 383.21, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7100', 'Bruno Centro', 'ativo', 51.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1719', 'Carla Centro', 'cancelado', 187.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1006', 'Diego Centro', 'concluido', 400.06, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5559', 'Elena Centro', 'cancelado', 395.59, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6510', 'Fábio Centro', 'concluido', 35.1, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4050', 'Gisele Centro', 'concluido', 480.5, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6434', 'Hugo Centro', 'concluido', 154.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f5d6f5ed1e');
