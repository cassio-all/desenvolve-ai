-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ffff14d485
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4677', 'Ana Nota', 'pendente', 496.77, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5949', 'Bruno Nota', 'pendente', 299.49, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6848', 'Carla Nota', 'ativo', 168.48, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9737', 'Diego Nota', 'pendente', 447.37, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7307', 'Elena Nota', 'cancelado', 203.07, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8960', 'Fábio Nota', 'ativo', 119.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8575', 'Gisele Nota', 'cancelado', 95.75, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2034', 'Hugo Nota', 'concluido', 90.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ffff14d485');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2199', 'Ana Colaborador', 'cancelado', 431.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ffff14d485', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4903', 'Bruno Colaborador', 'cancelado', 339.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ffff14d485', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8835', 'Carla Colaborador', 'cancelado', 398.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ffff14d485', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6629', 'Diego Colaborador', 'pendente', 266.29, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ffff14d485', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7275', 'Elena Colaborador', 'cancelado', 402.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ffff14d485', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1386', 'Fábio Colaborador', 'concluido', 373.86, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ffff14d485', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5093', 'Gisele Colaborador', 'pendente', 80.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ffff14d485', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5311', 'Hugo Colaborador', 'cancelado', 113.11, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ffff14d485', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2723', 'Ana Valor', 'cancelado', 427.23, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8238', 'Bruno Valor', 'concluido', 92.38, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3210', 'Carla Valor', 'concluido', 42.1, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5877', 'Diego Valor', 'pendente', 438.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5103', 'Elena Valor', 'cancelado', 481.03, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8099', 'Fábio Valor', 'cancelado', 20.99, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8183', 'Gisele Valor', 'cancelado', 161.83, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3084', 'Hugo Valor', 'ativo', 380.84, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ffff14d485');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1019', 'Ana Centro', 'cancelado', 370.19, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9979', 'Bruno Centro', 'cancelado', 299.79, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7630', 'Carla Centro', 'concluido', 36.3, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7955', 'Diego Centro', 'cancelado', 489.55, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5806', 'Elena Centro', 'concluido', 248.06, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4225', 'Fábio Centro', 'pendente', 412.25, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5910', 'Gisele Centro', 'concluido', 189.1, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ffff14d485');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3749', 'Hugo Centro', 'pendente', 257.49, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ffff14d485');
