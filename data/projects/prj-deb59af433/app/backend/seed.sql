-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-deb59af433
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5882', 'Ana Nota', 'concluido', 268.82, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7898', 'Bruno Nota', 'concluido', 198.98, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9620', 'Carla Nota', 'ativo', 416.2, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4614', 'Diego Nota', 'concluido', 276.14, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2773', 'Elena Nota', 'pendente', 197.73, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1483', 'Fábio Nota', 'cancelado', 474.83, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5043', 'Gisele Nota', 'cancelado', 410.43, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5820', 'Hugo Nota', 'ativo', 168.2, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-deb59af433');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4079', 'Ana Colaborador', 'cancelado', 240.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-deb59af433', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9115', 'Bruno Colaborador', 'cancelado', 411.15, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-deb59af433', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9210', 'Carla Colaborador', 'concluido', 302.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-deb59af433', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7715', 'Diego Colaborador', 'cancelado', 497.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-deb59af433', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3007', 'Elena Colaborador', 'cancelado', 40.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-deb59af433', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3052', 'Fábio Colaborador', 'ativo', 210.52, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-deb59af433', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2092', 'Gisele Colaborador', 'ativo', 390.92, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-deb59af433', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1092', 'Hugo Colaborador', 'ativo', 10.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-deb59af433', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8314', 'Ana Valor', 'concluido', 213.14, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5185', 'Bruno Valor', 'pendente', 341.85, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8429', 'Carla Valor', 'pendente', 74.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2582', 'Diego Valor', 'concluido', 315.82, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6204', 'Elena Valor', 'ativo', 312.04, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1860', 'Fábio Valor', 'ativo', 178.6, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2405', 'Gisele Valor', 'pendente', 204.05, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1424', 'Hugo Valor', 'ativo', 494.24, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-deb59af433');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4463', 'Ana Centro', 'cancelado', 224.63, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5825', 'Bruno Centro', 'pendente', 218.25, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7519', 'Carla Centro', 'cancelado', 455.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7112', 'Diego Centro', 'ativo', 161.12, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9988', 'Elena Centro', 'ativo', 169.88, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4842', 'Fábio Centro', 'concluido', 428.42, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8161', 'Gisele Centro', 'pendente', 221.61, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-deb59af433');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1703', 'Hugo Centro', 'cancelado', 127.03, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-deb59af433');
