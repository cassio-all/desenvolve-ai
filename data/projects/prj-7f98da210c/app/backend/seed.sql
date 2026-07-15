-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7f98da210c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8605', 'Ana Nota', 'pendente', 136.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6725', 'Bruno Nota', 'pendente', 327.25, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5731', 'Carla Nota', 'cancelado', 497.31, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5251', 'Diego Nota', 'cancelado', 302.51, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7550', 'Elena Nota', 'concluido', 185.5, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8587', 'Fábio Nota', 'cancelado', 25.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9289', 'Gisele Nota', 'pendente', 332.89, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7528', 'Hugo Nota', 'ativo', 495.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7f98da210c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8042', 'Ana Colaborador', 'concluido', 300.42, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7f98da210c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1773', 'Bruno Colaborador', 'pendente', 317.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7f98da210c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1889', 'Carla Colaborador', 'pendente', 118.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7f98da210c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5947', 'Diego Colaborador', 'cancelado', 359.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7f98da210c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1362', 'Elena Colaborador', 'concluido', 363.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7f98da210c', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8060', 'Fábio Colaborador', 'ativo', 180.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7f98da210c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7749', 'Gisele Colaborador', 'pendente', 327.49, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7f98da210c', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9790', 'Hugo Colaborador', 'concluido', 207.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7f98da210c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2993', 'Ana Valor', 'pendente', 49.93, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6837', 'Bruno Valor', 'pendente', 88.37, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7056', 'Carla Valor', 'ativo', 470.56, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7733', 'Diego Valor', 'pendente', 107.33, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8063', 'Elena Valor', 'cancelado', 90.63, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3555', 'Fábio Valor', 'cancelado', 135.55, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2888', 'Gisele Valor', 'ativo', 78.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2124', 'Hugo Valor', 'ativo', 391.24, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7f98da210c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8466', 'Ana Centro', 'concluido', 134.66, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5165', 'Bruno Centro', 'pendente', 41.65, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8988', 'Carla Centro', 'ativo', 99.88, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4205', 'Diego Centro', 'pendente', 272.05, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7455', 'Elena Centro', 'cancelado', 54.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1522', 'Fábio Centro', 'concluido', 265.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3767', 'Gisele Centro', 'cancelado', 157.67, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7f98da210c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6252', 'Hugo Centro', 'ativo', 72.52, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7f98da210c');
