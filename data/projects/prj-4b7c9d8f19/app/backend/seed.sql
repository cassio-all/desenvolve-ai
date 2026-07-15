-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4b7c9d8f19
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9261', 'Ana Nota', 'pendente', 472.61, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1850', 'Bruno Nota', 'concluido', 358.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1004', 'Carla Nota', 'ativo', 500.04, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2890', 'Diego Nota', 'concluido', 158.9, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3976', 'Elena Nota', 'ativo', 199.76, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9856', 'Fábio Nota', 'ativo', 388.56, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4754', 'Gisele Nota', 'concluido', 217.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6799', 'Hugo Nota', 'cancelado', 227.99, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1505', 'Ana Colaborador', 'pendente', 125.05, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8665', 'Bruno Colaborador', 'pendente', 166.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3567', 'Carla Colaborador', 'cancelado', 165.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1831', 'Diego Colaborador', 'cancelado', 118.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4273', 'Elena Colaborador', 'pendente', 292.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9795', 'Fábio Colaborador', 'cancelado', 507.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9978', 'Gisele Colaborador', 'concluido', 189.78, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9626', 'Hugo Colaborador', 'concluido', 376.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4b7c9d8f19', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5470', 'Ana Valor', 'concluido', 24.7, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8068', 'Bruno Valor', 'ativo', 120.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4929', 'Carla Valor', 'pendente', 339.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3897', 'Diego Valor', 'pendente', 458.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2441', 'Elena Valor', 'pendente', 364.41, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8732', 'Fábio Valor', 'ativo', 497.32, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2771', 'Gisele Valor', 'cancelado', 27.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2537', 'Hugo Valor', 'pendente', 395.37, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6071', 'Ana Centro', 'cancelado', 150.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7374', 'Bruno Centro', 'concluido', 503.74, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7135', 'Carla Centro', 'cancelado', 301.35, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5611', 'Diego Centro', 'cancelado', 296.11, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2798', 'Elena Centro', 'concluido', 317.98, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9861', 'Fábio Centro', 'pendente', 48.61, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9023', 'Gisele Centro', 'cancelado', 350.23, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5429', 'Hugo Centro', 'pendente', 394.29, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4b7c9d8f19');
