-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7ea41aa47c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2681', 'Ana Nota', 'pendente', 36.81, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4823', 'Bruno Nota', 'cancelado', 368.23, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8307', 'Carla Nota', 'cancelado', 483.07, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6071', 'Diego Nota', 'cancelado', 260.71, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7882', 'Elena Nota', 'concluido', 368.82, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4517', 'Fábio Nota', 'pendente', 275.17, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8008', 'Gisele Nota', 'ativo', 170.08, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1046', 'Hugo Nota', 'concluido', 400.46, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7ea41aa47c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8971', 'Ana Colaborador', 'cancelado', 209.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7660', 'Bruno Colaborador', 'ativo', 446.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3071', 'Carla Colaborador', 'cancelado', 60.71, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7254', 'Diego Colaborador', 'concluido', 312.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1895', 'Elena Colaborador', 'cancelado', 318.95, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3120', 'Fábio Colaborador', 'ativo', 41.2, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6636', 'Gisele Colaborador', 'ativo', 396.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8300', 'Hugo Colaborador', 'ativo', 503.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7ea41aa47c', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3073', 'Ana Valor', 'pendente', 70.73, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8987', 'Bruno Valor', 'cancelado', 369.87, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5049', 'Carla Valor', 'pendente', 190.49, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3720', 'Diego Valor', 'ativo', 407.2, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7142', 'Elena Valor', 'concluido', 11.42, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5759', 'Fábio Valor', 'cancelado', 167.59, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8989', 'Gisele Valor', 'pendente', 239.89, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1341', 'Hugo Valor', 'pendente', 293.41, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7ea41aa47c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7634', 'Ana Centro', 'concluido', 426.34, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1098', 'Bruno Centro', 'concluido', 400.98, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1220', 'Carla Centro', 'ativo', 472.2, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2424', 'Diego Centro', 'ativo', 364.24, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6985', 'Elena Centro', 'pendente', 489.85, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2311', 'Fábio Centro', 'cancelado', 93.11, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6725', 'Gisele Centro', 'pendente', 137.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1560', 'Hugo Centro', 'ativo', 115.6, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7ea41aa47c');
