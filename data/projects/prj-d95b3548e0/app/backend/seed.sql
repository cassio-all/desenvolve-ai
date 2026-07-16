-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d95b3548e0
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7065', 'Ana Reembolso', 'pendente', 420.65, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1028', 'Bruno Reembolso', 'ativo', 340.28, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8506', 'Carla Reembolso', 'concluido', 35.06, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6951', 'Diego Reembolso', 'cancelado', 349.51, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4107', 'Elena Reembolso', 'cancelado', 491.07, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5327', 'Fábio Reembolso', 'cancelado', 193.27, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2380', 'Gisele Reembolso', 'ativo', 393.8, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6579', 'Hugo Reembolso', 'cancelado', 405.79, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-d95b3548e0');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2338', 'Ana Despesa', 'concluido', 133.38, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1523', 'Bruno Despesa', 'cancelado', 255.23, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1697', 'Carla Despesa', 'pendente', 386.97, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4689', 'Diego Despesa', 'pendente', 266.89, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8627', 'Elena Despesa', 'cancelado', 366.27, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1782', 'Fábio Despesa', 'concluido', 507.82, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1885', 'Gisele Despesa', 'pendente', 98.85, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7520', 'Hugo Despesa', 'ativo', 455.2, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-d95b3548e0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1238', 'Ana Colaborador', 'concluido', 182.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2362', 'Bruno Colaborador', 'concluido', 393.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3418', 'Carla Colaborador', 'concluido', 244.18, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2991', 'Diego Colaborador', 'cancelado', 349.91, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9504', 'Elena Colaborador', 'ativo', 35.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8440', 'Fábio Colaborador', 'ativo', 104.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6416', 'Gisele Colaborador', 'ativo', 314.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7421', 'Hugo Colaborador', 'pendente', 124.21, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d95b3548e0', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8075', 'Ana Centro', 'cancelado', 420.75, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8454', 'Bruno Centro', 'concluido', 344.54, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1197', 'Carla Centro', 'pendente', 481.97, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6098', 'Diego Centro', 'concluido', 230.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1210', 'Elena Centro', 'concluido', 22.1, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9349', 'Fábio Centro', 'pendente', 153.49, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7162', 'Gisele Centro', 'concluido', 491.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d95b3548e0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7260', 'Hugo Centro', 'ativo', 462.6, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d95b3548e0');
