-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9ba99bd98e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2401', 'Ana Nota', 'pendente', 364.01, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6399', 'Bruno Nota', 'cancelado', 443.99, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7649', 'Carla Nota', 'pendente', 456.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6067', 'Diego Nota', 'cancelado', 400.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5851', 'Elena Nota', 'cancelado', 308.51, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7056', 'Fábio Nota', 'ativo', 80.56, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9536', 'Gisele Nota', 'ativo', 465.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1060', 'Hugo Nota', 'ativo', 380.6, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9ba99bd98e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7789', 'Ana Colaborador', 'pendente', 117.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9034', 'Bruno Colaborador', 'concluido', 70.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4871', 'Carla Colaborador', 'cancelado', 228.71, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7882', 'Diego Colaborador', 'concluido', 138.82, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1974', 'Elena Colaborador', 'concluido', 99.74, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8924', 'Fábio Colaborador', 'ativo', 289.24, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4828', 'Gisele Colaborador', 'ativo', 198.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6088', 'Hugo Colaborador', 'ativo', 90.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9ba99bd98e', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9392', 'Ana Valor', 'ativo', 193.92, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6689', 'Bruno Valor', 'pendente', 366.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2856', 'Carla Valor', 'ativo', 168.56, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6117', 'Diego Valor', 'pendente', 211.17, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5518', 'Elena Valor', 'concluido', 185.18, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7943', 'Fábio Valor', 'cancelado', 249.43, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4158', 'Gisele Valor', 'concluido', 371.58, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2559', 'Hugo Valor', 'cancelado', 495.59, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9ba99bd98e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8693', 'Ana Centro', 'pendente', 276.93, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5586', 'Bruno Centro', 'concluido', 295.86, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9226', 'Carla Centro', 'concluido', 192.26, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7119', 'Diego Centro', 'cancelado', 241.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9122', 'Elena Centro', 'concluido', 451.22, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6280', 'Fábio Centro', 'ativo', 62.8, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3070', 'Gisele Centro', 'concluido', 80.7, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8623', 'Hugo Centro', 'cancelado', 26.23, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9ba99bd98e');
