-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c1412f9c17
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9618', 'Ana Reembolso', 'concluido', 366.18, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9161', 'Bruno Reembolso', 'pendente', 381.61, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4349', 'Carla Reembolso', 'pendente', 493.49, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3812', 'Diego Reembolso', 'ativo', 338.12, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4636', 'Elena Reembolso', 'ativo', 336.36, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-4270', 'Fábio Reembolso', 'concluido', 182.7, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6075', 'Gisele Reembolso', 'cancelado', 130.75, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7818', 'Hugo Reembolso', 'concluido', 458.18, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-c1412f9c17');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3252', 'Ana Despesa', 'ativo', 112.52, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1424', 'Bruno Despesa', 'ativo', 334.24, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6427', 'Carla Despesa', 'cancelado', 104.27, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5091', 'Diego Despesa', 'cancelado', 90.91, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6527', 'Elena Despesa', 'cancelado', 435.27, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9760', 'Fábio Despesa', 'ativo', 307.6, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4702', 'Gisele Despesa', 'concluido', 337.02, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5230', 'Hugo Despesa', 'concluido', 372.3, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-c1412f9c17');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5682', 'Ana Colaborador', 'concluido', 456.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8037', 'Bruno Colaborador', 'pendente', 390.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2472', 'Carla Colaborador', 'ativo', 294.72, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8123', 'Diego Colaborador', 'cancelado', 101.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5006', 'Elena Colaborador', 'concluido', 140.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9248', 'Fábio Colaborador', 'ativo', 222.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5984', 'Gisele Colaborador', 'ativo', 119.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4059', 'Hugo Colaborador', 'cancelado', 270.59, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c1412f9c17', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1190', 'Ana Centro', 'concluido', 81.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6498', 'Bruno Centro', 'concluido', 374.98, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3408', 'Carla Centro', 'ativo', 44.08, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5270', 'Diego Centro', 'concluido', 302.7, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1239', 'Elena Centro', 'cancelado', 312.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4207', 'Fábio Centro', 'cancelado', 402.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5131', 'Gisele Centro', 'cancelado', 461.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c1412f9c17');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6822', 'Hugo Centro', 'concluido', 98.22, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c1412f9c17');
