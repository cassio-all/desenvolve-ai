-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f36cd33ece
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5798', 'Ana Nota', 'concluido', 477.98, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8502', 'Bruno Nota', 'concluido', 375.02, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2791', 'Carla Nota', 'cancelado', 207.91, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5024', 'Diego Nota', 'ativo', 190.24, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5631', 'Elena Nota', 'cancelado', 476.31, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8255', 'Fábio Nota', 'cancelado', 282.55, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5055', 'Gisele Nota', 'cancelado', 430.55, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6554', 'Hugo Nota', 'concluido', 495.54, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f36cd33ece');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6024', 'Ana Colaborador', 'ativo', 100.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6436', 'Bruno Colaborador', 'ativo', 444.36, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2828', 'Carla Colaborador', 'ativo', 398.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5375', 'Diego Colaborador', 'cancelado', 363.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9276', 'Elena Colaborador', 'ativo', 22.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8205', 'Fábio Colaborador', 'pendente', 412.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6444', 'Gisele Colaborador', 'ativo', 254.44, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3865', 'Hugo Colaborador', 'pendente', 368.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f36cd33ece', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9880', 'Ana Valor', 'ativo', 258.8, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4048', 'Bruno Valor', 'ativo', 190.48, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1868', 'Carla Valor', 'ativo', 308.68, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6878', 'Diego Valor', 'concluido', 508.78, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9298', 'Elena Valor', 'concluido', 12.98, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8734', 'Fábio Valor', 'concluido', 277.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6586', 'Gisele Valor', 'concluido', 255.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9035', 'Hugo Valor', 'cancelado', 320.35, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f36cd33ece');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8827', 'Ana Centro', 'cancelado', 448.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9248', 'Bruno Centro', 'ativo', 322.48, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8350', 'Carla Centro', 'concluido', 503.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5174', 'Diego Centro', 'concluido', 61.74, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7732', 'Elena Centro', 'ativo', 257.32, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9637', 'Fábio Centro', 'pendente', 386.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5994', 'Gisele Centro', 'concluido', 429.94, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f36cd33ece');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6128', 'Hugo Centro', 'ativo', 101.28, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f36cd33ece');
