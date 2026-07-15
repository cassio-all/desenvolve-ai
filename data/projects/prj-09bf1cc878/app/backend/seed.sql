-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-09bf1cc878
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6720', 'Ana Nota', 'ativo', 437.2, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4834', 'Bruno Nota', 'concluido', 258.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4647', 'Carla Nota', 'cancelado', 86.47, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5104', 'Diego Nota', 'ativo', 311.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7280', 'Elena Nota', 'ativo', 102.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7264', 'Fábio Nota', 'ativo', 232.64, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4319', 'Gisele Nota', 'cancelado', 113.19, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3946', 'Hugo Nota', 'concluido', 159.46, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-09bf1cc878');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1026', 'Ana Colaborador', 'concluido', 210.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2328', 'Bruno Colaborador', 'ativo', 323.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7260', 'Carla Colaborador', 'ativo', 492.6, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3991', 'Diego Colaborador', 'cancelado', 449.91, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6463', 'Elena Colaborador', 'cancelado', 34.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8053', 'Fábio Colaborador', 'pendente', 330.53, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3840', 'Gisele Colaborador', 'ativo', 258.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2102', 'Hugo Colaborador', 'concluido', 481.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-09bf1cc878', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6294', 'Ana Valor', 'concluido', 172.94, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6955', 'Bruno Valor', 'cancelado', 39.55, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9667', 'Carla Valor', 'cancelado', 366.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9238', 'Diego Valor', 'concluido', 282.38, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2703', 'Elena Valor', 'cancelado', 427.03, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6795', 'Fábio Valor', 'cancelado', 147.95, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9309', 'Gisele Valor', 'pendente', 63.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1510', 'Hugo Valor', 'concluido', 315.1, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-09bf1cc878');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3720', 'Ana Centro', 'ativo', 107.2, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2934', 'Bruno Centro', 'concluido', 449.34, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6435', 'Carla Centro', 'cancelado', 444.35, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6177', 'Diego Centro', 'pendente', 101.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6781', 'Elena Centro', 'pendente', 17.81, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6031', 'Fábio Centro', 'cancelado', 100.31, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7193', 'Gisele Centro', 'pendente', 331.93, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-09bf1cc878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5714', 'Hugo Centro', 'concluido', 277.14, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-09bf1cc878');
