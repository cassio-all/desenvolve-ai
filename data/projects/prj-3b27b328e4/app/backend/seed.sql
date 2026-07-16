-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3b27b328e4
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8818', 'Ana Reembolso', 'concluido', 258.18, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3382', 'Bruno Reembolso', 'concluido', 53.82, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6507', 'Carla Reembolso', 'cancelado', 55.07, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8527', 'Diego Reembolso', 'cancelado', 145.27, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2354', 'Elena Reembolso', 'concluido', 443.54, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3893', 'Fábio Reembolso', 'pendente', 258.93, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8216', 'Gisele Reembolso', 'ativo', 132.16, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5268', 'Hugo Reembolso', 'ativo', 62.68, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-3b27b328e4');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2541', 'Ana Despesa', 'pendente', 425.41, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6102', 'Bruno Despesa', 'concluido', 321.02, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8809', 'Carla Despesa', 'pendente', 388.09, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7442', 'Diego Despesa', 'concluido', 174.42, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3843', 'Elena Despesa', 'cancelado', 478.43, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9226', 'Fábio Despesa', 'concluido', 182.26, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2485', 'Gisele Despesa', 'pendente', 24.85, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-3b27b328e4');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5167', 'Hugo Despesa', 'cancelado', 241.67, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-3b27b328e4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5259', 'Ana Colaborador', 'cancelado', 122.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2852', 'Bruno Colaborador', 'ativo', 198.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1992', 'Carla Colaborador', 'ativo', 239.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5483', 'Diego Colaborador', 'cancelado', 214.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9173', 'Elena Colaborador', 'pendente', 471.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7826', 'Fábio Colaborador', 'concluido', 278.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7258', 'Gisele Colaborador', 'concluido', 182.58, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9871', 'Hugo Colaborador', 'cancelado', 268.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3b27b328e4', 'hugo.colaborador8@exemplo.local', 'usuario');
