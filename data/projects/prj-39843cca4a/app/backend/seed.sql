-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-39843cca4a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1103', 'Ana Nota', 'cancelado', 401.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4759', 'Bruno Nota', 'cancelado', 347.59, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9512', 'Carla Nota', 'ativo', 255.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7580', 'Diego Nota', 'ativo', 135.8, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6437', 'Elena Nota', 'pendente', 274.37, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8199', 'Fábio Nota', 'cancelado', 331.99, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7618', 'Gisele Nota', 'concluido', 246.18, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9483', 'Hugo Nota', 'cancelado', 234.83, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-39843cca4a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9154', 'Ana Colaborador', 'concluido', 111.54, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-39843cca4a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5655', 'Bruno Colaborador', 'cancelado', 146.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-39843cca4a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7785', 'Carla Colaborador', 'pendente', 217.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-39843cca4a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2874', 'Diego Colaborador', 'concluido', 58.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-39843cca4a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1187', 'Elena Colaborador', 'cancelado', 11.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-39843cca4a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8599', 'Fábio Colaborador', 'cancelado', 405.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-39843cca4a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6988', 'Gisele Colaborador', 'ativo', 329.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-39843cca4a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4227', 'Hugo Colaborador', 'cancelado', 132.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-39843cca4a', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3648', 'Ana Valor', 'ativo', 236.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6831', 'Bruno Valor', 'cancelado', 208.31, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3615', 'Carla Valor', 'cancelado', 346.15, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4957', 'Diego Valor', 'pendente', 269.57, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3244', 'Elena Valor', 'ativo', 272.44, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4760', 'Fábio Valor', 'ativo', 237.6, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4904', 'Gisele Valor', 'ativo', 479.04, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5342', 'Hugo Valor', 'concluido', 133.42, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-39843cca4a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5317', 'Ana Centro', 'pendente', 133.17, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3998', 'Bruno Centro', 'concluido', 409.98, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6985', 'Carla Centro', 'pendente', 459.85, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9719', 'Diego Centro', 'cancelado', 67.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8112', 'Elena Centro', 'ativo', 461.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6508', 'Fábio Centro', 'ativo', 45.08, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9722', 'Gisele Centro', 'concluido', 157.22, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-39843cca4a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7130', 'Hugo Centro', 'concluido', 251.3, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-39843cca4a');
