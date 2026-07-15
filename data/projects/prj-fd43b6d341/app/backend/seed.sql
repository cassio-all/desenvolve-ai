-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fd43b6d341
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6062', 'Ana Reembolso', 'concluido', 500.62, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8988', 'Bruno Reembolso', 'ativo', 289.88, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1944', 'Carla Reembolso', 'ativo', 139.44, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7456', 'Diego Reembolso', 'ativo', 154.56, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5163', 'Elena Reembolso', 'cancelado', 41.63, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8992', 'Fábio Reembolso', 'ativo', 269.92, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9543', 'Gisele Reembolso', 'cancelado', 85.43, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8558', 'Hugo Reembolso', 'concluido', 355.58, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-fd43b6d341');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6517', 'Ana Despesa', 'pendente', 415.17, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1868', 'Bruno Despesa', 'ativo', 368.68, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3832', 'Carla Despesa', 'ativo', 248.32, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6337', 'Diego Despesa', 'pendente', 103.37, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8599', 'Elena Despesa', 'cancelado', 275.99, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2714', 'Fábio Despesa', 'concluido', 347.14, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6049', 'Gisele Despesa', 'pendente', 30.49, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-fd43b6d341');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9904', 'Hugo Despesa', 'ativo', 509.04, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-fd43b6d341');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5447', 'Ana Colaborador', 'cancelado', 54.47, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7928', 'Bruno Colaborador', 'ativo', 199.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1938', 'Carla Colaborador', 'concluido', 399.38, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4738', 'Diego Colaborador', 'concluido', 447.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1903', 'Elena Colaborador', 'cancelado', 489.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1560', 'Fábio Colaborador', 'ativo', 55.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8434', 'Gisele Colaborador', 'concluido', 304.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5195', 'Hugo Colaborador', 'cancelado', 371.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fd43b6d341', 'hugo.colaborador8@exemplo.local', 'usuario');
