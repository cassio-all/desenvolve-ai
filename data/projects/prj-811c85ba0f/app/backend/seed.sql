-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-811c85ba0f
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5244', 'Ana Reembolso', 'ativo', 332.44, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8633', 'Bruno Reembolso', 'pendente', 56.33, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2783', 'Carla Reembolso', 'cancelado', 97.83, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5300', 'Diego Reembolso', 'ativo', 133.0, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6485', 'Elena Reembolso', 'pendente', 124.85, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7754', 'Fábio Reembolso', 'concluido', 417.54, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9043', 'Gisele Reembolso', 'cancelado', 450.43, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3279', 'Hugo Reembolso', 'cancelado', 422.79, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-811c85ba0f');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9110', 'Ana Despesa', 'concluido', 291.1, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2185', 'Bruno Despesa', 'pendente', 21.85, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6515', 'Carla Despesa', 'cancelado', 95.15, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-9130', 'Diego Despesa', 'concluido', 341.3, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9000', 'Elena Despesa', 'ativo', 490.0, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7184', 'Fábio Despesa', 'ativo', 81.84, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4541', 'Gisele Despesa', 'pendente', 215.41, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-811c85ba0f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5982', 'Hugo Despesa', 'concluido', 499.82, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-811c85ba0f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6108', 'Ana Colaborador', 'ativo', 81.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9404', 'Bruno Colaborador', 'ativo', 414.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2650', 'Carla Colaborador', 'concluido', 276.5, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2254', 'Diego Colaborador', 'concluido', 282.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4726', 'Elena Colaborador', 'concluido', 277.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5603', 'Fábio Colaborador', 'cancelado', 286.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3223', 'Gisele Colaborador', 'cancelado', 232.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3656', 'Hugo Colaborador', 'ativo', 336.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-811c85ba0f', 'hugo.colaborador8@exemplo.local', 'admin');
