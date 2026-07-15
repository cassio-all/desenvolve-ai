-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-79e04c8dab
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6634', 'Ana Reembolso', 'concluido', 266.34, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2006', 'Bruno Reembolso', 'concluido', 280.06, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6718', 'Carla Reembolso', 'concluido', 267.18, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6287', 'Diego Reembolso', 'cancelado', 82.87, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6732', 'Elena Reembolso', 'ativo', 257.32, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4722', 'Fábio Reembolso', 'concluido', 227.22, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4345', 'Gisele Reembolso', 'pendente', 53.45, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4071', 'Hugo Reembolso', 'cancelado', 100.71, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-79e04c8dab');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4264', 'Ana Despesa', 'ativo', 102.64, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5335', 'Bruno Despesa', 'cancelado', 393.35, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6436', 'Carla Despesa', 'ativo', 164.36, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2096', 'Diego Despesa', 'ativo', 90.96, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7738', 'Elena Despesa', 'concluido', 367.38, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1257', 'Fábio Despesa', 'pendente', 12.57, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-9739', 'Gisele Despesa', 'cancelado', 307.39, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-79e04c8dab');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6602', 'Hugo Despesa', 'concluido', 446.02, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-79e04c8dab');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5875', 'Ana Colaborador', 'cancelado', 338.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8699', 'Bruno Colaborador', 'cancelado', 216.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5820', 'Carla Colaborador', 'ativo', 478.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8915', 'Diego Colaborador', 'cancelado', 339.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8969', 'Elena Colaborador', 'pendente', 269.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2588', 'Fábio Colaborador', 'ativo', 75.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2292', 'Gisele Colaborador', 'ativo', 142.92, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2828', 'Hugo Colaborador', 'ativo', 358.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-79e04c8dab', 'hugo.colaborador8@exemplo.local', 'admin');
