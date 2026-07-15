-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-57fb9c029d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2797', 'Ana Reembolso', 'pendente', 67.97, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4724', 'Bruno Reembolso', 'ativo', 37.24, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3298', 'Carla Reembolso', 'concluido', 322.98, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1451', 'Diego Reembolso', 'cancelado', 454.51, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5380', 'Elena Reembolso', 'ativo', 483.8, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1948', 'Fábio Reembolso', 'ativo', 339.48, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8398', 'Gisele Reembolso', 'concluido', 233.98, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8015', 'Hugo Reembolso', 'cancelado', 280.15, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-57fb9c029d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5264', 'Ana Despesa', 'ativo', 132.64, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-4558', 'Bruno Despesa', 'concluido', 105.58, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7195', 'Carla Despesa', 'cancelado', 461.95, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4572', 'Diego Despesa', 'ativo', 495.72, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6162', 'Elena Despesa', 'concluido', 351.62, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5573', 'Fábio Despesa', 'pendente', 265.73, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5679', 'Gisele Despesa', 'cancelado', 106.79, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-57fb9c029d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4556', 'Hugo Despesa', 'ativo', 95.56, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-57fb9c029d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7911', 'Ana Colaborador', 'cancelado', 339.11, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4759', 'Bruno Colaborador', 'cancelado', 27.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4098', 'Carla Colaborador', 'concluido', 220.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9080', 'Diego Colaborador', 'ativo', 320.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1737', 'Elena Colaborador', 'pendente', 337.37, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4884', 'Fábio Colaborador', 'ativo', 18.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9848', 'Gisele Colaborador', 'ativo', 428.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7860', 'Hugo Colaborador', 'ativo', 338.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-57fb9c029d', 'hugo.colaborador8@exemplo.local', 'admin');
