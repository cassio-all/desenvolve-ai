-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-89db1c3b26
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4810', 'Ana Nota', 'concluido', 108.1, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5832', 'Bruno Nota', 'ativo', 198.32, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5616', 'Carla Nota', 'ativo', 106.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7692', 'Diego Nota', 'ativo', 386.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5011', 'Elena Nota', 'cancelado', 90.11, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6435', 'Fábio Nota', 'cancelado', 224.35, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7927', 'Gisele Nota', 'cancelado', 69.27, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3750', 'Hugo Nota', 'concluido', 17.5, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-89db1c3b26');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9818', 'Ana Colaborador', 'concluido', 328.18, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4400', 'Bruno Colaborador', 'ativo', 444.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3540', 'Carla Colaborador', 'ativo', 355.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5254', 'Diego Colaborador', 'concluido', 42.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7536', 'Elena Colaborador', 'ativo', 465.36, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8266', 'Fábio Colaborador', 'concluido', 162.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1410', 'Gisele Colaborador', 'concluido', 144.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6454', 'Hugo Colaborador', 'concluido', 204.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-89db1c3b26', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4149', 'Ana Valor', 'pendente', 401.49, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8945', 'Bruno Valor', 'pendente', 449.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9133', 'Carla Valor', 'pendente', 421.33, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5703', 'Diego Valor', 'cancelado', 337.03, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6165', 'Elena Valor', 'pendente', 431.65, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9084', 'Fábio Valor', 'ativo', 440.84, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2553', 'Gisele Valor', 'pendente', 495.53, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1578', 'Hugo Valor', 'concluido', 345.78, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-89db1c3b26');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7748', 'Ana Centro', 'ativo', 337.48, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5722', 'Bruno Centro', 'concluido', 107.22, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5429', 'Carla Centro', 'pendente', 64.29, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9042', 'Diego Centro', 'concluido', 390.42, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5636', 'Elena Centro', 'ativo', 266.36, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1057', 'Fábio Centro', 'pendente', 150.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8378', 'Gisele Centro', 'concluido', 283.78, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-89db1c3b26');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8053', 'Hugo Centro', 'pendente', 480.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-89db1c3b26');
