-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-80601fa547
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9537', 'Ana Reembolso', 'pendente', 305.37, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7154', 'Bruno Reembolso', 'concluido', 431.54, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7247', 'Carla Reembolso', 'cancelado', 242.47, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5654', 'Diego Reembolso', 'concluido', 136.54, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4035', 'Elena Reembolso', 'cancelado', 360.35, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1994', 'Fábio Reembolso', 'concluido', 39.94, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4707', 'Gisele Reembolso', 'cancelado', 397.07, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9401', 'Hugo Reembolso', 'pendente', 144.01, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-80601fa547');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4865', 'Ana Despesa', 'pendente', 358.65, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9242', 'Bruno Despesa', 'concluido', 322.42, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1443', 'Carla Despesa', 'cancelado', 154.43, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3205', 'Diego Despesa', 'pendente', 392.05, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1239', 'Elena Despesa', 'cancelado', 502.39, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9379', 'Fábio Despesa', 'cancelado', 233.79, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7377', 'Gisele Despesa', 'pendente', 83.77, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-80601fa547');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2887', 'Hugo Despesa', 'cancelado', 398.87, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-80601fa547');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7778', 'Ana Colaborador', 'concluido', 387.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-80601fa547', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2851', 'Bruno Colaborador', 'cancelado', 298.51, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-80601fa547', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6291', 'Carla Colaborador', 'cancelado', 162.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-80601fa547', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5819', 'Diego Colaborador', 'cancelado', 98.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-80601fa547', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2777', 'Elena Colaborador', 'pendente', 487.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-80601fa547', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8582', 'Fábio Colaborador', 'concluido', 485.82, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-80601fa547', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6520', 'Gisele Colaborador', 'ativo', 405.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-80601fa547', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2968', 'Hugo Colaborador', 'ativo', 349.68, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-80601fa547', 'hugo.colaborador8@exemplo.local', 'admin');
