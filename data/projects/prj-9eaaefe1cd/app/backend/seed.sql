-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9eaaefe1cd
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5745', 'Ana Reembolso', 'pendente', 97.45, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4255', 'Bruno Reembolso', 'cancelado', 502.55, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5219', 'Carla Reembolso', 'cancelado', 112.19, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2311', 'Diego Reembolso', 'cancelado', 243.11, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9764', 'Elena Reembolso', 'ativo', 137.64, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1420', 'Fábio Reembolso', 'ativo', 304.2, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4022', 'Gisele Reembolso', 'concluido', 180.22, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1532', 'Hugo Reembolso', 'ativo', 435.32, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3785', 'Ana Despesa', 'pendente', 77.85, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3022', 'Bruno Despesa', 'concluido', 400.22, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3169', 'Carla Despesa', 'pendente', 111.69, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6837', 'Diego Despesa', 'pendente', 68.37, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1193', 'Elena Despesa', 'pendente', 311.93, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2459', 'Fábio Despesa', 'cancelado', 364.59, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7449', 'Gisele Despesa', 'pendente', 114.49, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8695', 'Hugo Despesa', 'cancelado', 266.95, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-9eaaefe1cd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2053', 'Ana Colaborador', 'pendente', 70.53, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1799', 'Bruno Colaborador', 'cancelado', 177.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9900', 'Carla Colaborador', 'ativo', 99.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6474', 'Diego Colaborador', 'concluido', 154.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1623', 'Elena Colaborador', 'cancelado', 316.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9806', 'Fábio Colaborador', 'concluido', 138.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2214', 'Gisele Colaborador', 'concluido', 322.14, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8727', 'Hugo Colaborador', 'cancelado', 207.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9eaaefe1cd', 'hugo.colaborador8@exemplo.local', 'usuario');
