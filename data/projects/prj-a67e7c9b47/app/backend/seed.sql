-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a67e7c9b47
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2711', 'Ana Nota', 'cancelado', 487.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7594', 'Bruno Nota', 'concluido', 465.94, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6192', 'Carla Nota', 'ativo', 81.92, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1812', 'Diego Nota', 'ativo', 368.12, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3757', 'Elena Nota', 'pendente', 387.57, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1066', 'Fábio Nota', 'concluido', 30.66, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2357', 'Gisele Nota', 'pendente', 173.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2478', 'Hugo Nota', 'concluido', 204.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a67e7c9b47');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9180', 'Ana Colaborador', 'ativo', 81.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6657', 'Bruno Colaborador', 'pendente', 506.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8187', 'Carla Colaborador', 'cancelado', 51.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8122', 'Diego Colaborador', 'concluido', 351.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8127', 'Elena Colaborador', 'cancelado', 231.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7195', 'Fábio Colaborador', 'cancelado', 251.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1172', 'Gisele Colaborador', 'ativo', 181.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7337', 'Hugo Colaborador', 'pendente', 93.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a67e7c9b47', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7304', 'Ana Valor', 'ativo', 373.04, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6531', 'Bruno Valor', 'cancelado', 85.31, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6331', 'Carla Valor', 'cancelado', 423.31, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3662', 'Diego Valor', 'concluido', 506.62, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3547', 'Elena Valor', 'cancelado', 455.47, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5935', 'Fábio Valor', 'cancelado', 279.35, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6729', 'Gisele Valor', 'pendente', 487.29, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6986', 'Hugo Valor', 'concluido', 189.86, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a67e7c9b47');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3434', 'Ana Centro', 'concluido', 24.34, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6084', 'Bruno Centro', 'ativo', 300.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3079', 'Carla Centro', 'cancelado', 110.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3520', 'Diego Centro', 'ativo', 425.2, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2727', 'Elena Centro', 'cancelado', 497.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9131', 'Fábio Centro', 'cancelado', 311.31, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4338', 'Gisele Centro', 'concluido', 503.38, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7878', 'Hugo Centro', 'concluido', 328.78, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a67e7c9b47');
