-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-657acc7c40
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8635', 'Ana Reembolso', 'cancelado', 436.35, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4338', 'Bruno Reembolso', 'concluido', 423.38, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9392', 'Carla Reembolso', 'ativo', 293.92, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7561', 'Diego Reembolso', 'pendente', 365.61, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3041', 'Elena Reembolso', 'pendente', 110.41, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5040', 'Fábio Reembolso', 'ativo', 40.4, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6387', 'Gisele Reembolso', 'cancelado', 493.87, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7534', 'Hugo Reembolso', 'concluido', 35.34, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-657acc7c40');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7540', 'Ana Despesa', 'ativo', 15.4, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3660', 'Bruno Despesa', 'ativo', 396.6, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-5748', 'Carla Despesa', 'ativo', 507.48, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9955', 'Diego Despesa', 'cancelado', 319.55, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2015', 'Elena Despesa', 'cancelado', 410.15, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9153', 'Fábio Despesa', 'pendente', 471.53, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7201', 'Gisele Despesa', 'pendente', 222.01, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-657acc7c40');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1874', 'Hugo Despesa', 'concluido', 128.74, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-657acc7c40');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7434', 'Ana Colaborador', 'concluido', 264.34, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-657acc7c40', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5252', 'Bruno Colaborador', 'ativo', 302.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-657acc7c40', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4422', 'Carla Colaborador', 'concluido', 344.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-657acc7c40', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1585', 'Diego Colaborador', 'pendente', 45.85, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-657acc7c40', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5660', 'Elena Colaborador', 'ativo', 56.6, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-657acc7c40', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4268', 'Fábio Colaborador', 'ativo', 352.68, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-657acc7c40', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4511', 'Gisele Colaborador', 'cancelado', 315.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-657acc7c40', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8947', 'Hugo Colaborador', 'cancelado', 69.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-657acc7c40', 'hugo.colaborador8@exemplo.local', 'usuario');
