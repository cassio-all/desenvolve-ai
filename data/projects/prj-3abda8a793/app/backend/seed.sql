-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3abda8a793
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3890', 'Ana Reembolso', 'concluido', 358.9, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3552', 'Bruno Reembolso', 'ativo', 55.52, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3893', 'Carla Reembolso', 'pendente', 398.93, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3733', 'Diego Reembolso', 'pendente', 77.33, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3477', 'Elena Reembolso', 'pendente', 294.77, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3202', 'Fábio Reembolso', 'concluido', 282.02, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2086', 'Gisele Reembolso', 'concluido', 290.86, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6307', 'Hugo Reembolso', 'cancelado', 183.07, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-3abda8a793');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5927', 'Ana Despesa', 'cancelado', 479.27, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2269', 'Bruno Despesa', 'pendente', 172.69, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7152', 'Carla Despesa', 'ativo', 61.52, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5411', 'Diego Despesa', 'cancelado', 224.11, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6693', 'Elena Despesa', 'pendente', 436.93, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8411', 'Fábio Despesa', 'cancelado', 224.11, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4200', 'Gisele Despesa', 'ativo', 212.0, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-3abda8a793');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6257', 'Hugo Despesa', 'pendente', 452.57, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-3abda8a793');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9235', 'Ana Colaborador', 'cancelado', 62.35, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3abda8a793', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9105', 'Bruno Colaborador', 'pendente', 411.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3abda8a793', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9237', 'Carla Colaborador', 'pendente', 442.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3abda8a793', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1920', 'Diego Colaborador', 'ativo', 399.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3abda8a793', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6777', 'Elena Colaborador', 'pendente', 237.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3abda8a793', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4197', 'Fábio Colaborador', 'pendente', 61.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3abda8a793', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9717', 'Gisele Colaborador', 'pendente', 507.17, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3abda8a793', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4062', 'Hugo Colaborador', 'concluido', 120.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3abda8a793', 'hugo.colaborador8@exemplo.local', 'gestor');
