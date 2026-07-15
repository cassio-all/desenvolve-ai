-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d6dcfe5f3d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9985', 'Ana Reembolso', 'pendente', 249.85, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7987', 'Bruno Reembolso', 'cancelado', 479.87, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8571', 'Carla Reembolso', 'cancelado', 335.71, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3583', 'Diego Reembolso', 'cancelado', 125.83, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5609', 'Elena Reembolso', 'pendente', 56.09, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8983', 'Fábio Reembolso', 'cancelado', 389.83, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9406', 'Gisele Reembolso', 'concluido', 344.06, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7752', 'Hugo Reembolso', 'ativo', 317.52, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4706', 'Ana Despesa', 'concluido', 427.06, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7255', 'Bruno Despesa', 'cancelado', 42.55, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2445', 'Carla Despesa', 'pendente', 164.45, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9584', 'Diego Despesa', 'ativo', 305.84, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2631', 'Elena Despesa', 'cancelado', 136.31, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2305', 'Fábio Despesa', 'pendente', 413.05, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2417', 'Gisele Despesa', 'pendente', 214.17, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6816', 'Hugo Despesa', 'ativo', 38.16, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4672', 'Ana Colaborador', 'ativo', 136.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8461', 'Bruno Colaborador', 'pendente', 124.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4354', 'Carla Colaborador', 'concluido', 463.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2923', 'Diego Colaborador', 'cancelado', 489.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3022', 'Elena Colaborador', 'concluido', 490.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5083', 'Fábio Colaborador', 'cancelado', 340.83, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5900', 'Gisele Colaborador', 'ativo', 189.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9921', 'Hugo Colaborador', 'pendente', 229.21, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d6dcfe5f3d', 'hugo.colaborador8@exemplo.local', 'operador');
