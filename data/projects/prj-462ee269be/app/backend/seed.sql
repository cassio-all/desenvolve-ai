-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-462ee269be
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2977', 'Ana Nota', 'pendente', 49.77, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6425', 'Bruno Nota', 'pendente', 314.25, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8538', 'Carla Nota', 'concluido', 465.38, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1400', 'Diego Nota', 'ativo', 254.0, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3780', 'Elena Nota', 'ativo', 187.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2214', 'Fábio Nota', 'concluido', 202.14, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9975', 'Gisele Nota', 'cancelado', 409.75, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9487', 'Hugo Nota', 'cancelado', 474.87, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-462ee269be');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2336', 'Ana Colaborador', 'ativo', 193.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-462ee269be', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5085', 'Bruno Colaborador', 'pendente', 390.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-462ee269be', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1387', 'Carla Colaborador', 'cancelado', 323.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-462ee269be', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2480', 'Diego Colaborador', 'ativo', 64.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-462ee269be', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3842', 'Elena Colaborador', 'concluido', 208.42, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-462ee269be', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8232', 'Fábio Colaborador', 'ativo', 272.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-462ee269be', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9898', 'Gisele Colaborador', 'concluido', 488.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-462ee269be', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2210', 'Hugo Colaborador', 'concluido', 52.1, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-462ee269be', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3885', 'Ana Valor', 'pendente', 218.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4542', 'Bruno Valor', 'concluido', 145.42, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7691', 'Carla Valor', 'cancelado', 216.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1449', 'Diego Valor', 'pendente', 44.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8229', 'Elena Valor', 'pendente', 202.29, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4435', 'Fábio Valor', 'cancelado', 144.35, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2861', 'Gisele Valor', 'pendente', 98.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6482', 'Hugo Valor', 'concluido', 24.82, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-462ee269be');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7637', 'Ana Centro', 'pendente', 156.37, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5954', 'Bruno Centro', 'concluido', 509.54, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5710', 'Carla Centro', 'concluido', 57.1, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6001', 'Diego Centro', 'pendente', 100.01, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5427', 'Elena Centro', 'cancelado', 144.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9384', 'Fábio Centro', 'ativo', 53.84, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7656', 'Gisele Centro', 'ativo', 236.56, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-462ee269be');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2165', 'Hugo Centro', 'pendente', 501.65, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-462ee269be');
