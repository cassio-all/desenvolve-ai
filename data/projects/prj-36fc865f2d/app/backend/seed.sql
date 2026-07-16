-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-36fc865f2d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6455', 'Ana Nota', 'cancelado', 344.55, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5996', 'Bruno Nota', 'ativo', 279.96, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3634', 'Carla Nota', 'concluido', 386.34, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5162', 'Diego Nota', 'concluido', 21.62, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9299', 'Elena Nota', 'cancelado', 452.99, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5107', 'Fábio Nota', 'cancelado', 91.07, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9859', 'Gisele Nota', 'cancelado', 368.59, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3921', 'Hugo Nota', 'pendente', 449.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-36fc865f2d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8509', 'Ana Colaborador', 'pendente', 465.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7887', 'Bruno Colaborador', 'cancelado', 58.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1563', 'Carla Colaborador', 'cancelado', 295.63, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5446', 'Diego Colaborador', 'concluido', 294.46, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3937', 'Elena Colaborador', 'pendente', 39.37, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4870', 'Fábio Colaborador', 'concluido', 168.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5743', 'Gisele Colaborador', 'cancelado', 137.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7764', 'Hugo Colaborador', 'ativo', 37.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-36fc865f2d', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5201', 'Ana Valor', 'pendente', 392.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6758', 'Bruno Valor', 'concluido', 327.58, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5758', 'Carla Valor', 'concluido', 457.58, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2036', 'Diego Valor', 'ativo', 10.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5362', 'Elena Valor', 'concluido', 403.62, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8074', 'Fábio Valor', 'concluido', 230.74, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7808', 'Gisele Valor', 'ativo', 58.08, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9709', 'Hugo Valor', 'pendente', 347.09, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-36fc865f2d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2874', 'Ana Centro', 'concluido', 418.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8236', 'Bruno Centro', 'ativo', 112.36, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5995', 'Carla Centro', 'cancelado', 359.95, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3765', 'Diego Centro', 'pendente', 127.65, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8191', 'Elena Centro', 'cancelado', 491.91, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2968', 'Fábio Centro', 'ativo', 249.68, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3686', 'Gisele Centro', 'concluido', 66.86, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-36fc865f2d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3687', 'Hugo Centro', 'cancelado', 336.87, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-36fc865f2d');
