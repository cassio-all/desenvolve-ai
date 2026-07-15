-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e92198b300
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2294', 'Ana Reembolso', 'concluido', 342.94, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6854', 'Bruno Reembolso', 'concluido', 488.54, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5786', 'Carla Reembolso', 'concluido', 507.86, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8414', 'Diego Reembolso', 'concluido', 284.14, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9184', 'Elena Reembolso', 'ativo', 161.84, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5927', 'Fábio Reembolso', 'cancelado', 209.27, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9531', 'Gisele Reembolso', 'cancelado', 395.31, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-2701', 'Hugo Reembolso', 'pendente', 337.01, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-e92198b300');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1652', 'Ana Despesa', 'ativo', 126.52, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5171', 'Bruno Despesa', 'cancelado', 171.71, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3437', 'Carla Despesa', 'pendente', 54.37, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1770', 'Diego Despesa', 'concluido', 327.7, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4535', 'Elena Despesa', 'cancelado', 495.35, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3013', 'Fábio Despesa', 'pendente', 260.13, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4341', 'Gisele Despesa', 'pendente', 213.41, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-e92198b300');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2369', 'Hugo Despesa', 'pendente', 33.69, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-e92198b300');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9767', 'Ana Colaborador', 'cancelado', 237.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e92198b300', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3493', 'Bruno Colaborador', 'pendente', 314.93, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e92198b300', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4856', 'Carla Colaborador', 'ativo', 258.56, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e92198b300', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6875', 'Diego Colaborador', 'cancelado', 218.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e92198b300', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1749', 'Elena Colaborador', 'pendente', 207.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e92198b300', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4035', 'Fábio Colaborador', 'cancelado', 80.35, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e92198b300', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2072', 'Gisele Colaborador', 'ativo', 170.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e92198b300', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4824', 'Hugo Colaborador', 'ativo', 348.24, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e92198b300', 'hugo.colaborador8@exemplo.local', 'admin');
