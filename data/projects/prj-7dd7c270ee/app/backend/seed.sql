-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7dd7c270ee
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8868', 'Ana Reembolso', 'ativo', 38.68, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-1358', 'Bruno Reembolso', 'concluido', 43.58, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9835', 'Carla Reembolso', 'cancelado', 338.35, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2997', 'Diego Reembolso', 'pendente', 49.97, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3241', 'Elena Reembolso', 'pendente', 42.41, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8838', 'Fábio Reembolso', 'concluido', 478.38, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4017', 'Gisele Reembolso', 'pendente', 10.17, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8246', 'Hugo Reembolso', 'concluido', 502.46, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7dd7c270ee');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1462', 'Ana Despesa', 'concluido', 194.62, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6172', 'Bruno Despesa', 'ativo', 391.72, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9596', 'Carla Despesa', 'ativo', 505.96, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3161', 'Diego Despesa', 'pendente', 181.61, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4074', 'Elena Despesa', 'concluido', 260.74, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8261', 'Fábio Despesa', 'pendente', 12.61, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7357', 'Gisele Despesa', 'pendente', 33.57, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7dd7c270ee');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8216', 'Hugo Despesa', 'ativo', 422.16, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7dd7c270ee');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4249', 'Ana Colaborador', 'pendente', 42.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2094', 'Bruno Colaborador', 'concluido', 280.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9751', 'Carla Colaborador', 'cancelado', 427.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7688', 'Diego Colaborador', 'ativo', 46.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1167', 'Elena Colaborador', 'cancelado', 71.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1378', 'Fábio Colaborador', 'concluido', 263.78, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9753', 'Gisele Colaborador', 'pendente', 467.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7097', 'Hugo Colaborador', 'pendente', 230.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7dd7c270ee', 'hugo.colaborador8@exemplo.local', 'operador');
