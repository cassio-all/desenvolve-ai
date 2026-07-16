-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-331a8f3737
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7709', 'Ana Nota', 'pendente', 437.09, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2933', 'Bruno Nota', 'pendente', 319.33, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7333', 'Carla Nota', 'pendente', 293.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3357', 'Diego Nota', 'pendente', 353.57, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5306', 'Elena Nota', 'concluido', 183.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3265', 'Fábio Nota', 'pendente', 162.65, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2496', 'Gisele Nota', 'ativo', 184.96, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8906', 'Hugo Nota', 'concluido', 99.06, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-331a8f3737');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3251', 'Ana Colaborador', 'cancelado', 132.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-331a8f3737', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9690', 'Bruno Colaborador', 'concluido', 126.9, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-331a8f3737', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3491', 'Carla Colaborador', 'cancelado', 24.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-331a8f3737', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9338', 'Diego Colaborador', 'concluido', 363.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-331a8f3737', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6470', 'Elena Colaborador', 'concluido', 314.7, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-331a8f3737', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8135', 'Fábio Colaborador', 'cancelado', 301.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-331a8f3737', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1155', 'Gisele Colaborador', 'cancelado', 381.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-331a8f3737', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5276', 'Hugo Colaborador', 'ativo', 482.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-331a8f3737', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5776', 'Ana Valor', 'ativo', 247.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6570', 'Bruno Valor', 'concluido', 425.7, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6646', 'Carla Valor', 'concluido', 436.46, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1984', 'Diego Valor', 'ativo', 449.84, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6079', 'Elena Valor', 'cancelado', 280.79, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7784', 'Fábio Valor', 'ativo', 487.84, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3351', 'Gisele Valor', 'cancelado', 13.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8958', 'Hugo Valor', 'concluido', 509.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-331a8f3737');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6199', 'Ana Centro', 'cancelado', 481.99, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3244', 'Bruno Centro', 'ativo', 42.44, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6911', 'Carla Centro', 'cancelado', 79.11, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3994', 'Diego Centro', 'concluido', 279.94, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5673', 'Elena Centro', 'pendente', 396.73, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7483', 'Fábio Centro', 'cancelado', 404.83, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9916', 'Gisele Centro', 'ativo', 99.16, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-331a8f3737');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5485', 'Hugo Centro', 'pendente', 264.85, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-331a8f3737');
