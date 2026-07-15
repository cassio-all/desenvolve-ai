-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-36c0194e82
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2919', 'Ana Reembolso', 'cancelado', 39.19, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5253', 'Bruno Reembolso', 'pendente', 282.53, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9560', 'Carla Reembolso', 'ativo', 205.6, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2475', 'Diego Reembolso', 'cancelado', 184.75, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9394', 'Elena Reembolso', 'concluido', 133.94, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6383', 'Fábio Reembolso', 'cancelado', 393.83, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2722', 'Gisele Reembolso', 'concluido', 477.22, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7362', 'Hugo Reembolso', 'concluido', 393.62, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-36c0194e82');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7625', 'Ana Despesa', 'pendente', 466.25, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8919', 'Bruno Despesa', 'cancelado', 509.19, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3142', 'Carla Despesa', 'concluido', 171.42, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1897', 'Diego Despesa', 'pendente', 158.97, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4766', 'Elena Despesa', 'concluido', 287.66, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3676', 'Fábio Despesa', 'ativo', 356.76, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3887', 'Gisele Despesa', 'cancelado', 448.87, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8723', 'Hugo Despesa', 'cancelado', 307.23, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-36c0194e82');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4975', 'Ana Colaborador', 'cancelado', 289.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-36c0194e82', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1444', 'Bruno Colaborador', 'ativo', 164.44, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-36c0194e82', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9222', 'Carla Colaborador', 'concluido', 12.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-36c0194e82', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1454', 'Diego Colaborador', 'concluido', 204.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-36c0194e82', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7802', 'Elena Colaborador', 'concluido', 498.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-36c0194e82', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1514', 'Fábio Colaborador', 'concluido', 425.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-36c0194e82', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7296', 'Gisele Colaborador', 'ativo', 152.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-36c0194e82', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7475', 'Hugo Colaborador', 'cancelado', 384.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-36c0194e82', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6190', 'Ana Centro', 'concluido', 361.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9285', 'Bruno Centro', 'pendente', 172.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6074', 'Carla Centro', 'concluido', 500.74, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9347', 'Diego Centro', 'cancelado', 133.47, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1526', 'Elena Centro', 'concluido', 395.26, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8639', 'Fábio Centro', 'cancelado', 206.39, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6905', 'Gisele Centro', 'pendente', 239.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-36c0194e82');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5583', 'Hugo Centro', 'cancelado', 485.83, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-36c0194e82');
