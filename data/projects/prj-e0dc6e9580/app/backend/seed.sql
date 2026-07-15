-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e0dc6e9580
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-3592', 'Ana Reembolso', 'ativo', 175.92, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4962', 'Bruno Reembolso', 'concluido', 139.62, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4095', 'Carla Reembolso', 'cancelado', 480.95, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1115', 'Diego Reembolso', 'cancelado', 261.15, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4152', 'Elena Reembolso', 'ativo', 81.52, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6621', 'Fábio Reembolso', 'pendente', 266.21, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8209', 'Gisele Reembolso', 'pendente', 392.09, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-2327', 'Hugo Reembolso', 'cancelado', 293.27, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-e0dc6e9580');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5966', 'Ana Despesa', 'concluido', 99.66, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4397', 'Bruno Despesa', 'pendente', 153.97, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6386', 'Carla Despesa', 'concluido', 83.86, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8508', 'Diego Despesa', 'ativo', 505.08, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9768', 'Elena Despesa', 'ativo', 327.68, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3669', 'Fábio Despesa', 'pendente', 256.69, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6408', 'Gisele Despesa', 'ativo', 54.08, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7374', 'Hugo Despesa', 'concluido', 43.74, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-e0dc6e9580');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6419', 'Ana Colaborador', 'cancelado', 224.19, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5565', 'Bruno Colaborador', 'pendente', 335.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4464', 'Carla Colaborador', 'ativo', 384.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9396', 'Diego Colaborador', 'ativo', 363.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3562', 'Elena Colaborador', 'concluido', 55.62, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3231', 'Fábio Colaborador', 'cancelado', 62.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4941', 'Gisele Colaborador', 'pendente', 479.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9115', 'Hugo Colaborador', 'cancelado', 271.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e0dc6e9580', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6638', 'Ana Centro', 'concluido', 436.38, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3813', 'Bruno Centro', 'pendente', 228.13, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3620', 'Carla Centro', 'ativo', 86.2, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3730', 'Diego Centro', 'concluido', 417.3, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1345', 'Elena Centro', 'pendente', 453.45, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9747', 'Fábio Centro', 'cancelado', 357.47, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8701', 'Gisele Centro', 'pendente', 227.01, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1722', 'Hugo Centro', 'concluido', 267.22, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e0dc6e9580');
