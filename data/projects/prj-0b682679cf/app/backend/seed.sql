-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0b682679cf
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9983', 'Ana Reembolso', 'cancelado', 39.83, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8689', 'Bruno Reembolso', 'pendente', 476.89, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8358', 'Carla Reembolso', 'concluido', 23.58, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8497', 'Diego Reembolso', 'pendente', 74.97, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2812', 'Elena Reembolso', 'ativo', 328.12, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8835', 'Fábio Reembolso', 'cancelado', 338.35, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5162', 'Gisele Reembolso', 'concluido', 281.62, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5331', 'Hugo Reembolso', 'cancelado', 333.31, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-0b682679cf');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5807', 'Ana Despesa', 'cancelado', 408.07, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6560', 'Bruno Despesa', 'ativo', 505.6, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6553', 'Carla Despesa', 'pendente', 95.53, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7765', 'Diego Despesa', 'pendente', 117.65, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8001', 'Elena Despesa', 'pendente', 490.01, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4771', 'Fábio Despesa', 'cancelado', 57.71, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3175', 'Gisele Despesa', 'cancelado', 501.75, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-0b682679cf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8845', 'Hugo Despesa', 'pendente', 388.45, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-0b682679cf');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4206', 'Ana Colaborador', 'concluido', 452.06, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0b682679cf', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7801', 'Bruno Colaborador', 'pendente', 78.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0b682679cf', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9817', 'Carla Colaborador', 'pendente', 108.17, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0b682679cf', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2168', 'Diego Colaborador', 'ativo', 451.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0b682679cf', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1062', 'Elena Colaborador', 'concluido', 80.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0b682679cf', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4242', 'Fábio Colaborador', 'concluido', 442.42, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0b682679cf', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5072', 'Gisele Colaborador', 'ativo', 70.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0b682679cf', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4962', 'Hugo Colaborador', 'concluido', 309.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0b682679cf', 'hugo.colaborador8@exemplo.local', 'gestor');
