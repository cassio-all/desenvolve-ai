-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-78d740bc5d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2906', 'Ana Reembolso', 'concluido', 409.06, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9126', 'Bruno Reembolso', 'concluido', 391.26, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8594', 'Carla Reembolso', 'concluido', 435.94, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9797', 'Diego Reembolso', 'pendente', 157.97, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9884', 'Elena Reembolso', 'ativo', 178.84, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3905', 'Fábio Reembolso', 'pendente', 219.05, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8812', 'Gisele Reembolso', 'ativo', 178.12, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5115', 'Hugo Reembolso', 'cancelado', 331.15, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-78d740bc5d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4158', 'Ana Despesa', 'concluido', 371.58, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1138', 'Bruno Despesa', 'concluido', 61.38, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8108', 'Carla Despesa', 'ativo', 111.08, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3443', 'Diego Despesa', 'cancelado', 244.43, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7220', 'Elena Despesa', 'ativo', 332.2, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2741', 'Fábio Despesa', 'pendente', 77.41, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7679', 'Gisele Despesa', 'cancelado', 326.79, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-78d740bc5d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3648', 'Hugo Despesa', 'ativo', 96.48, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-78d740bc5d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2790', 'Ana Colaborador', 'concluido', 327.9, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9780', 'Bruno Colaborador', 'ativo', 97.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2236', 'Carla Colaborador', 'ativo', 22.36, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3547', 'Diego Colaborador', 'cancelado', 345.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1731', 'Elena Colaborador', 'cancelado', 427.31, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8670', 'Fábio Colaborador', 'concluido', 256.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1903', 'Gisele Colaborador', 'cancelado', 389.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4542', 'Hugo Colaborador', 'concluido', 375.42, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-78d740bc5d', 'hugo.colaborador8@exemplo.local', 'gestor');
