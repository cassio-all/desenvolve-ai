-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-82c5708254
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9528', 'Ana Reembolso', 'ativo', 175.28, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1258', 'Bruno Reembolso', 'concluido', 62.58, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1618', 'Carla Reembolso', 'concluido', 266.18, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3536', 'Diego Reembolso', 'ativo', 505.36, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3997', 'Elena Reembolso', 'pendente', 409.97, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9123', 'Fábio Reembolso', 'cancelado', 71.23, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2399', 'Gisele Reembolso', 'cancelado', 483.99, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5601', 'Hugo Reembolso', 'pendente', 296.01, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-82c5708254');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9556', 'Ana Despesa', 'ativo', 115.56, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9810', 'Bruno Despesa', 'concluido', 138.1, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6936', 'Carla Despesa', 'ativo', 339.36, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2227', 'Diego Despesa', 'cancelado', 172.27, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6809', 'Elena Despesa', 'pendente', 288.09, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6131', 'Fábio Despesa', 'cancelado', 91.31, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3538', 'Gisele Despesa', 'concluido', 15.38, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-82c5708254');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3601', 'Hugo Despesa', 'pendente', 476.01, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-82c5708254');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4105', 'Ana Colaborador', 'pendente', 91.05, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-82c5708254', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2238', 'Bruno Colaborador', 'concluido', 132.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-82c5708254', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6367', 'Carla Colaborador', 'cancelado', 403.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-82c5708254', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9872', 'Diego Colaborador', 'ativo', 78.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-82c5708254', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9232', 'Elena Colaborador', 'ativo', 152.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-82c5708254', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4590', 'Fábio Colaborador', 'concluido', 85.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-82c5708254', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5737', 'Gisele Colaborador', 'pendente', 197.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-82c5708254', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7726', 'Hugo Colaborador', 'concluido', 207.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-82c5708254', 'hugo.colaborador8@exemplo.local', 'gestor');
