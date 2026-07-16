-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-20f9ea388d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4325', 'Ana Nota', 'pendente', 73.25, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4555', 'Bruno Nota', 'cancelado', 75.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6295', 'Carla Nota', 'cancelado', 112.95, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8470', 'Diego Nota', 'concluido', 374.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2867', 'Elena Nota', 'cancelado', 138.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7904', 'Fábio Nota', 'ativo', 239.04, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3911', 'Gisele Nota', 'cancelado', 439.11, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5253', 'Hugo Nota', 'pendente', 382.53, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-20f9ea388d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2903', 'Ana Colaborador', 'cancelado', 249.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6179', 'Bruno Colaborador', 'cancelado', 81.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3459', 'Carla Colaborador', 'cancelado', 124.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9758', 'Diego Colaborador', 'concluido', 317.58, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3139', 'Elena Colaborador', 'cancelado', 291.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1354', 'Fábio Colaborador', 'concluido', 203.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9617', 'Gisele Colaborador', 'pendente', 426.17, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3600', 'Hugo Colaborador', 'ativo', 496.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-20f9ea388d', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6122', 'Ana Valor', 'concluido', 281.22, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4788', 'Bruno Valor', 'ativo', 257.88, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3255', 'Carla Valor', 'cancelado', 362.55, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7143', 'Diego Valor', 'cancelado', 221.43, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6092', 'Elena Valor', 'ativo', 310.92, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9493', 'Fábio Valor', 'pendente', 454.93, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6072', 'Gisele Valor', 'ativo', 250.72, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4422', 'Hugo Valor', 'concluido', 474.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-20f9ea388d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3971', 'Ana Centro', 'cancelado', 459.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6536', 'Bruno Centro', 'ativo', 55.36, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2424', 'Carla Centro', 'ativo', 214.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7747', 'Diego Centro', 'cancelado', 87.47, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8744', 'Elena Centro', 'ativo', 457.44, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7366', 'Fábio Centro', 'concluido', 73.66, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1745', 'Gisele Centro', 'pendente', 407.45, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-20f9ea388d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5282', 'Hugo Centro', 'concluido', 492.82, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-20f9ea388d');
