-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-93d7789c76
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3138', 'Ana Nota', 'concluido', 451.38, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6465', 'Bruno Nota', 'pendente', 84.65, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7107', 'Carla Nota', 'cancelado', 501.07, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6449', 'Diego Nota', 'pendente', 134.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9777', 'Elena Nota', 'pendente', 167.77, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2802', 'Fábio Nota', 'concluido', 148.02, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6825', 'Gisele Nota', 'pendente', 158.25, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1372', 'Hugo Nota', 'ativo', 223.72, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-93d7789c76');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4775', 'Ana Colaborador', 'cancelado', 487.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-93d7789c76', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5413', 'Bruno Colaborador', 'pendente', 144.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-93d7789c76', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7043', 'Carla Colaborador', 'cancelado', 450.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-93d7789c76', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9234', 'Diego Colaborador', 'concluido', 442.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-93d7789c76', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2933', 'Elena Colaborador', 'pendente', 329.33, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-93d7789c76', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5146', 'Fábio Colaborador', 'concluido', 471.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-93d7789c76', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5115', 'Gisele Colaborador', 'cancelado', 241.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-93d7789c76', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8796', 'Hugo Colaborador', 'ativo', 217.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-93d7789c76', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9969', 'Ana Valor', 'pendente', 289.69, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1408', 'Bruno Valor', 'ativo', 324.08, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3068', 'Carla Valor', 'ativo', 160.68, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3401', 'Diego Valor', 'pendente', 104.01, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4768', 'Elena Valor', 'ativo', 227.68, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2153', 'Fábio Valor', 'pendente', 291.53, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6892', 'Gisele Valor', 'ativo', 88.92, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6186', 'Hugo Valor', 'concluido', 251.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-93d7789c76');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4907', 'Ana Centro', 'cancelado', 249.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2078', 'Bruno Centro', 'concluido', 290.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3539', 'Carla Centro', 'cancelado', 265.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5337', 'Diego Centro', 'pendente', 363.37, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6669', 'Elena Centro', 'pendente', 176.69, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7619', 'Fábio Centro', 'cancelado', 136.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3150', 'Gisele Centro', 'concluido', 191.5, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-93d7789c76');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3452', 'Hugo Centro', 'ativo', 244.52, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-93d7789c76');
