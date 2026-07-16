-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d66d6fc0b3
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7183', 'Ana Reembolso', 'cancelado', 161.83, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9927', 'Bruno Reembolso', 'cancelado', 319.27, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4838', 'Carla Reembolso', 'concluido', 478.38, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8469', 'Diego Reembolso', 'pendente', 394.69, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3814', 'Elena Reembolso', 'concluido', 328.14, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2622', 'Fábio Reembolso', 'concluido', 376.22, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1523', 'Gisele Reembolso', 'cancelado', 385.23, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9114', 'Hugo Reembolso', 'concluido', 291.14, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7353', 'Ana Despesa', 'pendente', 353.53, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3436', 'Bruno Despesa', 'ativo', 504.36, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9148', 'Carla Despesa', 'ativo', 11.48, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7115', 'Diego Despesa', 'cancelado', 351.15, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4375', 'Elena Despesa', 'cancelado', 73.75, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8941', 'Fábio Despesa', 'pendente', 89.41, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8106', 'Gisele Despesa', 'concluido', 121.06, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4545', 'Hugo Despesa', 'pendente', 195.45, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-d66d6fc0b3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5691', 'Ana Colaborador', 'cancelado', 446.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6613', 'Bruno Colaborador', 'pendente', 226.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8727', 'Carla Colaborador', 'cancelado', 237.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2268', 'Diego Colaborador', 'ativo', 352.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4593', 'Elena Colaborador', 'pendente', 265.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7600', 'Fábio Colaborador', 'ativo', 96.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9637', 'Gisele Colaborador', 'pendente', 206.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7290', 'Hugo Colaborador', 'concluido', 382.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d66d6fc0b3', 'hugo.colaborador8@exemplo.local', 'gestor');
