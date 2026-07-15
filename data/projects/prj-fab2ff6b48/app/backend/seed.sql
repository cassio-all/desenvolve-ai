-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fab2ff6b48
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3811', 'Ana Nota', 'cancelado', 238.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1059', 'Bruno Nota', 'cancelado', 360.59, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5813', 'Carla Nota', 'pendente', 88.13, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6550', 'Diego Nota', 'concluido', 135.5, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1802', 'Elena Nota', 'concluido', 238.02, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1217', 'Fábio Nota', 'pendente', 352.17, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4185', 'Gisele Nota', 'pendente', 451.85, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5488', 'Hugo Nota', 'ativo', 384.88, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-fab2ff6b48');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7515', 'Ana Colaborador', 'cancelado', 485.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5404', 'Bruno Colaborador', 'ativo', 474.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5351', 'Carla Colaborador', 'cancelado', 473.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1206', 'Diego Colaborador', 'concluido', 162.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3323', 'Elena Colaborador', 'cancelado', 463.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6286', 'Fábio Colaborador', 'concluido', 482.86, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5042', 'Gisele Colaborador', 'concluido', 250.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3747', 'Hugo Colaborador', 'cancelado', 247.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fab2ff6b48', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9897', 'Ana Valor', 'pendente', 78.97, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2084', 'Bruno Valor', 'ativo', 250.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6085', 'Carla Valor', 'pendente', 300.85, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4021', 'Diego Valor', 'pendente', 180.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1554', 'Elena Valor', 'concluido', 75.54, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9704', 'Fábio Valor', 'ativo', 37.04, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6829', 'Gisele Valor', 'pendente', 348.29, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2419', 'Hugo Valor', 'cancelado', 144.19, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-fab2ff6b48');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6468', 'Ana Centro', 'ativo', 84.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1214', 'Bruno Centro', 'concluido', 62.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3274', 'Carla Centro', 'concluido', 272.74, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9403', 'Diego Centro', 'cancelado', 384.03, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6032', 'Elena Centro', 'ativo', 80.32, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4620', 'Fábio Centro', 'ativo', 136.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8874', 'Gisele Centro', 'concluido', 128.74, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5258', 'Hugo Centro', 'concluido', 442.58, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-fab2ff6b48');
