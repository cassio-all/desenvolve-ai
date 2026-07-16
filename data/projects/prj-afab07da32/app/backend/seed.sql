-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-afab07da32
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8316', 'Ana Reembolso', 'ativo', 313.16, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9686', 'Bruno Reembolso', 'concluido', 66.86, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2456', 'Carla Reembolso', 'ativo', 494.56, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5502', 'Diego Reembolso', 'concluido', 415.02, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1224', 'Elena Reembolso', 'ativo', 452.24, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9927', 'Fábio Reembolso', 'cancelado', 329.27, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5881', 'Gisele Reembolso', 'pendente', 388.81, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3035', 'Hugo Reembolso', 'cancelado', 140.35, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-afab07da32');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1536', 'Ana Despesa', 'ativo', 505.36, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2603', 'Bruno Despesa', 'cancelado', 496.03, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4030', 'Carla Despesa', 'concluido', 490.3, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4414', 'Diego Despesa', 'concluido', 244.14, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3936', 'Elena Despesa', 'ativo', 179.36, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7288', 'Fábio Despesa', 'ativo', 242.88, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2950', 'Gisele Despesa', 'concluido', 69.5, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6114', 'Hugo Despesa', 'concluido', 261.14, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-afab07da32');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7996', 'Ana Colaborador', 'ativo', 489.96, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-afab07da32', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6622', 'Bruno Colaborador', 'concluido', 126.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-afab07da32', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8143', 'Carla Colaborador', 'cancelado', 481.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-afab07da32', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9173', 'Diego Colaborador', 'pendente', 71.73, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-afab07da32', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3014', 'Elena Colaborador', 'concluido', 300.14, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-afab07da32', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5665', 'Fábio Colaborador', 'pendente', 296.65, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-afab07da32', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4726', 'Gisele Colaborador', 'concluido', 247.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-afab07da32', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6623', 'Hugo Colaborador', 'cancelado', 176.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-afab07da32', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4111', 'Ana Centro', 'cancelado', 121.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2825', 'Bruno Centro', 'pendente', 138.25, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6821', 'Carla Centro', 'pendente', 498.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1548', 'Diego Centro', 'ativo', 295.48, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1309', 'Elena Centro', 'pendente', 153.09, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7605', 'Fábio Centro', 'pendente', 66.05, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3240', 'Gisele Centro', 'ativo', 42.4, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-afab07da32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5035', 'Hugo Centro', 'cancelado', 340.35, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-afab07da32');
