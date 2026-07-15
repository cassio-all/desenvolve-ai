-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f07937e429
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4060', 'Ana Nota', 'ativo', 250.6, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6809', 'Bruno Nota', 'pendente', 478.09, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1808', 'Carla Nota', 'ativo', 88.08, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3457', 'Diego Nota', 'pendente', 74.57, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1817', 'Elena Nota', 'pendente', 178.17, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9723', 'Fábio Nota', 'cancelado', 507.23, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3958', 'Gisele Nota', 'concluido', 229.58, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7478', 'Hugo Nota', 'concluido', 234.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f07937e429');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2858', 'Ana Colaborador', 'concluido', 48.58, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f07937e429', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8073', 'Bruno Colaborador', 'pendente', 40.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f07937e429', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2937', 'Carla Colaborador', 'pendente', 509.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f07937e429', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4648', 'Diego Colaborador', 'ativo', 26.48, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f07937e429', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5521', 'Elena Colaborador', 'pendente', 305.21, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f07937e429', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7831', 'Fábio Colaborador', 'cancelado', 88.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f07937e429', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7705', 'Gisele Colaborador', 'pendente', 337.05, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f07937e429', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9717', 'Hugo Colaborador', 'pendente', 17.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f07937e429', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3686', 'Ana Valor', 'concluido', 76.86, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7860', 'Bruno Valor', 'ativo', 508.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2734', 'Carla Valor', 'concluido', 377.34, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3182', 'Diego Valor', 'concluido', 391.82, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3887', 'Elena Valor', 'cancelado', 318.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4162', 'Fábio Valor', 'concluido', 161.62, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5617', 'Gisele Valor', 'pendente', 416.17, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6069', 'Hugo Valor', 'pendente', 200.69, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f07937e429');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2569', 'Ana Centro', 'pendente', 165.69, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5550', 'Bruno Centro', 'concluido', 415.5, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3168', 'Carla Centro', 'ativo', 401.68, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1198', 'Diego Centro', 'concluido', 171.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5508', 'Elena Centro', 'ativo', 225.08, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6863', 'Fábio Centro', 'cancelado', 18.63, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7983', 'Gisele Centro', 'cancelado', 259.83, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f07937e429');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1500', 'Hugo Centro', 'ativo', 305.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f07937e429');
