-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fe4d49cc9b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8435', 'Ana Nota', 'cancelado', 354.35, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7466', 'Bruno Nota', 'concluido', 94.66, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1754', 'Carla Nota', 'concluido', 127.54, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9559', 'Diego Nota', 'cancelado', 255.59, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1433', 'Elena Nota', 'pendente', 194.33, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9525', 'Fábio Nota', 'pendente', 465.25, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6212', 'Gisele Nota', 'ativo', 12.12, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5238', 'Hugo Nota', 'concluido', 142.38, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8121', 'Ana Colaborador', 'pendente', 121.21, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6948', 'Bruno Colaborador', 'ativo', 259.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3768', 'Carla Colaborador', 'ativo', 267.68, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7730', 'Diego Colaborador', 'concluido', 167.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1220', 'Elena Colaborador', 'ativo', 342.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1551', 'Fábio Colaborador', 'cancelado', 45.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3660', 'Gisele Colaborador', 'ativo', 266.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1722', 'Hugo Colaborador', 'concluido', 497.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fe4d49cc9b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1143', 'Ana Valor', 'cancelado', 191.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6824', 'Bruno Valor', 'ativo', 358.24, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9037', 'Carla Valor', 'pendente', 180.37, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2120', 'Diego Valor', 'ativo', 481.2, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3783', 'Elena Valor', 'cancelado', 397.83, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5855', 'Fábio Valor', 'cancelado', 78.55, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5375', 'Gisele Valor', 'cancelado', 503.75, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4535', 'Hugo Valor', 'cancelado', 485.35, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3999', 'Ana Centro', 'cancelado', 209.99, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3742', 'Bruno Centro', 'concluido', 487.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2230', 'Carla Centro', 'concluido', 502.3, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3111', 'Diego Centro', 'cancelado', 141.11, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6462', 'Elena Centro', 'concluido', 114.62, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3426', 'Fábio Centro', 'concluido', 274.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6091', 'Gisele Centro', 'cancelado', 180.91, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1722', 'Hugo Centro', 'concluido', 467.22, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-fe4d49cc9b');
