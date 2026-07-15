-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3d11b19552
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9860', 'Ana Nota', 'ativo', 78.6, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6264', 'Bruno Nota', 'ativo', 412.64, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6212', 'Carla Nota', 'ativo', 62.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7907', 'Diego Nota', 'cancelado', 309.07, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6976', 'Elena Nota', 'ativo', 49.76, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7692', 'Fábio Nota', 'ativo', 246.92, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4626', 'Gisele Nota', 'concluido', 26.26, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2875', 'Hugo Nota', 'cancelado', 18.75, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3d11b19552');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1692', 'Ana Colaborador', 'ativo', 376.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3d11b19552', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7416', 'Bruno Colaborador', 'ativo', 24.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3d11b19552', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1740', 'Carla Colaborador', 'ativo', 357.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3d11b19552', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9627', 'Diego Colaborador', 'cancelado', 266.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3d11b19552', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7390', 'Elena Colaborador', 'concluido', 383.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3d11b19552', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7790', 'Fábio Colaborador', 'concluido', 507.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3d11b19552', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7879', 'Gisele Colaborador', 'cancelado', 508.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3d11b19552', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6496', 'Hugo Colaborador', 'ativo', 184.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3d11b19552', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4128', 'Ana Valor', 'ativo', 381.28, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8449', 'Bruno Valor', 'pendente', 204.49, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2663', 'Carla Valor', 'cancelado', 506.63, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7959', 'Diego Valor', 'cancelado', 469.59, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4533', 'Elena Valor', 'pendente', 435.33, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5775', 'Fábio Valor', 'cancelado', 177.75, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7502', 'Gisele Valor', 'concluido', 155.02, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1928', 'Hugo Valor', 'ativo', 309.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3d11b19552');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3138', 'Ana Centro', 'concluido', 441.38, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2132', 'Bruno Centro', 'ativo', 71.32, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1305', 'Carla Centro', 'pendente', 103.05, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4417', 'Diego Centro', 'pendente', 474.17, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1925', 'Elena Centro', 'pendente', 39.25, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1496', 'Fábio Centro', 'ativo', 394.96, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5428', 'Gisele Centro', 'ativo', 284.28, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3d11b19552');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5013', 'Hugo Centro', 'pendente', 250.13, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3d11b19552');
