-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e2bb2badd8
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6135', 'Ana Reembolso', 'cancelado', 311.35, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3831', 'Bruno Reembolso', 'cancelado', 408.31, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2378', 'Carla Reembolso', 'concluido', 283.78, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3238', 'Diego Reembolso', 'concluido', 122.38, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1528', 'Elena Reembolso', 'ativo', 275.28, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5672', 'Fábio Reembolso', 'ativo', 506.72, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7302', 'Gisele Reembolso', 'concluido', 53.02, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7717', 'Hugo Reembolso', 'pendente', 67.17, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-e2bb2badd8');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9800', 'Ana Despesa', 'ativo', 38.0, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1157', 'Bruno Despesa', 'pendente', 81.57, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-5250', 'Carla Despesa', 'concluido', 342.5, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7199', 'Diego Despesa', 'cancelado', 431.99, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5073', 'Elena Despesa', 'pendente', 70.73, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9829', 'Fábio Despesa', 'pendente', 248.29, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4487', 'Gisele Despesa', 'cancelado', 44.87, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1164', 'Hugo Despesa', 'ativo', 81.64, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-e2bb2badd8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6297', 'Ana Colaborador', 'pendente', 462.97, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7466', 'Bruno Colaborador', 'concluido', 194.66, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9055', 'Carla Colaborador', 'cancelado', 480.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6080', 'Diego Colaborador', 'ativo', 20.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6676', 'Elena Colaborador', 'ativo', 136.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6706', 'Fábio Colaborador', 'concluido', 477.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6842', 'Gisele Colaborador', 'concluido', 118.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7350', 'Hugo Colaborador', 'concluido', 63.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e2bb2badd8', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2733', 'Ana Centro', 'pendente', 97.33, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8864', 'Bruno Centro', 'ativo', 338.64, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5791', 'Carla Centro', 'cancelado', 77.91, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6818', 'Diego Centro', 'concluido', 28.18, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2913', 'Elena Centro', 'pendente', 139.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5601', 'Fábio Centro', 'pendente', 496.01, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5712', 'Gisele Centro', 'ativo', 417.12, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5246', 'Hugo Centro', 'concluido', 342.46, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e2bb2badd8');
