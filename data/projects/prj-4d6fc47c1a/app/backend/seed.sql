-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4d6fc47c1a
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3552', 'Ana Reembolso', 'ativo', 135.52, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4015', 'Bruno Reembolso', 'cancelado', 350.15, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1810', 'Carla Reembolso', 'concluido', 38.1, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8579', 'Diego Reembolso', 'cancelado', 345.79, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7837', 'Elena Reembolso', 'pendente', 138.37, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7241', 'Fábio Reembolso', 'pendente', 292.41, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6469', 'Gisele Reembolso', 'pendente', 124.69, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6025', 'Hugo Reembolso', 'pendente', 210.25, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6591', 'Ana Despesa', 'cancelado', 95.91, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8546', 'Bruno Despesa', 'concluido', 225.46, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7276', 'Carla Despesa', 'ativo', 182.76, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5963', 'Diego Despesa', 'cancelado', 169.63, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6147', 'Elena Despesa', 'cancelado', 251.47, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9352', 'Fábio Despesa', 'ativo', 303.52, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7866', 'Gisele Despesa', 'concluido', 198.66, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1891', 'Hugo Despesa', 'cancelado', 358.91, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-4d6fc47c1a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4769', 'Ana Colaborador', 'pendente', 267.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3475', 'Bruno Colaborador', 'cancelado', 284.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9664', 'Carla Colaborador', 'ativo', 386.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2061', 'Diego Colaborador', 'pendente', 130.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3960', 'Elena Colaborador', 'ativo', 129.6, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4712', 'Fábio Colaborador', 'ativo', 377.12, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6819', 'Gisele Colaborador', 'cancelado', 268.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9496', 'Hugo Colaborador', 'ativo', 494.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4d6fc47c1a', 'hugo.colaborador8@exemplo.local', 'admin');
