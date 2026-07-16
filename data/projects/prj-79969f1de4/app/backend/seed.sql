-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-79969f1de4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3425', 'Ana Nota', 'pendente', 334.25, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8141', 'Bruno Nota', 'pendente', 241.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8066', 'Carla Nota', 'concluido', 450.66, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8892', 'Diego Nota', 'ativo', 128.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4387', 'Elena Nota', 'cancelado', 33.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1033', 'Fábio Nota', 'pendente', 110.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9168', 'Gisele Nota', 'ativo', 141.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1511', 'Hugo Nota', 'cancelado', 475.11, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-79969f1de4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5772', 'Ana Colaborador', 'ativo', 337.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-79969f1de4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1442', 'Bruno Colaborador', 'concluido', 494.42, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-79969f1de4', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3157', 'Carla Colaborador', 'pendente', 191.57, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-79969f1de4', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9396', 'Diego Colaborador', 'ativo', 303.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-79969f1de4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3279', 'Elena Colaborador', 'cancelado', 22.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-79969f1de4', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7541', 'Fábio Colaborador', 'pendente', 335.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-79969f1de4', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3779', 'Gisele Colaborador', 'cancelado', 117.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-79969f1de4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2664', 'Hugo Colaborador', 'ativo', 146.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-79969f1de4', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5599', 'Ana Valor', 'cancelado', 235.99, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7047', 'Bruno Valor', 'cancelado', 460.47, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5817', 'Carla Valor', 'pendente', 448.17, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8752', 'Diego Valor', 'ativo', 137.52, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3191', 'Elena Valor', 'cancelado', 271.91, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7197', 'Fábio Valor', 'pendente', 311.97, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1174', 'Gisele Valor', 'concluido', 271.74, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5806', 'Hugo Valor', 'concluido', 148.06, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-79969f1de4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2724', 'Ana Centro', 'ativo', 227.24, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3044', 'Bruno Centro', 'ativo', 450.44, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5600', 'Carla Centro', 'ativo', 226.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9162', 'Diego Centro', 'concluido', 391.62, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7821', 'Elena Centro', 'pendente', 338.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2956', 'Fábio Centro', 'ativo', 489.56, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4428', 'Gisele Centro', 'ativo', 94.28, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-79969f1de4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5950', 'Hugo Centro', 'concluido', 309.5, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-79969f1de4');
