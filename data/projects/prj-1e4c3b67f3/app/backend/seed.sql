-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1e4c3b67f3
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1981', 'Ana Reembolso', 'pendente', 129.81, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1375', 'Bruno Reembolso', 'cancelado', 23.75, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8951', 'Carla Reembolso', 'cancelado', 289.51, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8039', 'Diego Reembolso', 'cancelado', 350.39, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3060', 'Elena Reembolso', 'ativo', 160.6, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3611', 'Fábio Reembolso', 'cancelado', 426.11, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2611', 'Gisele Reembolso', 'cancelado', 206.11, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4442', 'Hugo Reembolso', 'concluido', 214.42, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5856', 'Ana Despesa', 'ativo', 358.56, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2452', 'Bruno Despesa', 'ativo', 394.52, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2725', 'Carla Despesa', 'pendente', 257.25, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4406', 'Diego Despesa', 'concluido', 204.06, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2278', 'Elena Despesa', 'concluido', 182.78, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4391', 'Fábio Despesa', 'cancelado', 43.91, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6942', 'Gisele Despesa', 'concluido', 479.42, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4556', 'Hugo Despesa', 'ativo', 65.56, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-1e4c3b67f3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7009', 'Ana Colaborador', 'pendente', 380.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2122', 'Bruno Colaborador', 'concluido', 371.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4192', 'Carla Colaborador', 'ativo', 461.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7469', 'Diego Colaborador', 'pendente', 364.69, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8539', 'Elena Colaborador', 'cancelado', 195.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9036', 'Fábio Colaborador', 'ativo', 40.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1993', 'Gisele Colaborador', 'pendente', 89.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2846', 'Hugo Colaborador', 'concluido', 468.46, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1e4c3b67f3', 'hugo.colaborador8@exemplo.local', 'gestor');
