-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-17f1169053
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1610', 'Ana Reembolso', 'concluido', 256.1, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7421', 'Bruno Reembolso', 'pendente', 454.21, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4176', 'Carla Reembolso', 'ativo', 131.76, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8949', 'Diego Reembolso', 'pendente', 339.49, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5727', 'Elena Reembolso', 'cancelado', 307.27, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-2549', 'Fábio Reembolso', 'pendente', 395.49, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4075', 'Gisele Reembolso', 'cancelado', 450.75, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8033', 'Hugo Reembolso', 'pendente', 200.33, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-17f1169053');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9289', 'Ana Despesa', 'pendente', 292.89, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2078', 'Bruno Despesa', 'concluido', 410.78, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4606', 'Carla Despesa', 'concluido', 216.06, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2685', 'Diego Despesa', 'pendente', 276.85, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4486', 'Elena Despesa', 'concluido', 284.86, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9399', 'Fábio Despesa', 'cancelado', 303.99, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1081', 'Gisele Despesa', 'pendente', 340.81, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-17f1169053');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-2014', 'Hugo Despesa', 'concluido', 30.14, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-17f1169053');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2324', 'Ana Colaborador', 'ativo', 233.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-17f1169053', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7902', 'Bruno Colaborador', 'concluido', 279.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-17f1169053', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4792', 'Carla Colaborador', 'ativo', 457.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-17f1169053', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1164', 'Diego Colaborador', 'ativo', 111.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-17f1169053', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1839', 'Elena Colaborador', 'cancelado', 228.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-17f1169053', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9781', 'Fábio Colaborador', 'pendente', 387.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-17f1169053', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5743', 'Gisele Colaborador', 'cancelado', 467.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-17f1169053', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5030', 'Hugo Colaborador', 'concluido', 50.3, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-17f1169053', 'hugo.colaborador8@exemplo.local', 'gestor');
