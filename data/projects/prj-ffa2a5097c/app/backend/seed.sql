-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ffa2a5097c
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1227', 'Ana Reembolso', 'cancelado', 472.27, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5863', 'Bruno Reembolso', 'cancelado', 258.63, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4797', 'Carla Reembolso', 'pendente', 347.97, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5701', 'Diego Reembolso', 'pendente', 507.01, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3332', 'Elena Reembolso', 'ativo', 143.32, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2580', 'Fábio Reembolso', 'ativo', 155.8, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3442', 'Gisele Reembolso', 'concluido', 34.42, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3368', 'Hugo Reembolso', 'ativo', 93.68, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-ffa2a5097c');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1744', 'Ana Despesa', 'ativo', 357.44, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1604', 'Bruno Despesa', 'ativo', 26.04, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2660', 'Carla Despesa', 'ativo', 216.6, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5219', 'Diego Despesa', 'cancelado', 252.19, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7774', 'Elena Despesa', 'concluido', 497.74, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8104', 'Fábio Despesa', 'ativo', 261.04, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1644', 'Gisele Despesa', 'ativo', 16.44, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-ffa2a5097c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5824', 'Hugo Despesa', 'ativo', 38.24, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-ffa2a5097c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7330', 'Ana Colaborador', 'concluido', 113.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2525', 'Bruno Colaborador', 'pendente', 175.25, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5873', 'Carla Colaborador', 'pendente', 218.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9976', 'Diego Colaborador', 'ativo', 299.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4377', 'Elena Colaborador', 'pendente', 343.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6077', 'Fábio Colaborador', 'pendente', 220.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6713', 'Gisele Colaborador', 'pendente', 157.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4554', 'Hugo Colaborador', 'concluido', 75.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ffa2a5097c', 'hugo.colaborador8@exemplo.local', 'gestor');
