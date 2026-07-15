-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a961f0f6bf
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4846', 'Ana Reembolso', 'concluido', 228.46, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-3421', 'Bruno Reembolso', 'pendente', 44.21, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7350', 'Carla Reembolso', 'concluido', 13.5, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6667', 'Diego Reembolso', 'cancelado', 446.67, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-8585', 'Elena Reembolso', 'pendente', 115.85, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6207', 'Fábio Reembolso', 'cancelado', 72.07, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8648', 'Gisele Reembolso', 'ativo', 126.48, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1708', 'Hugo Reembolso', 'ativo', 237.08, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-a961f0f6bf');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5940', 'Ana Despesa', 'ativo', 389.4, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8343', 'Bruno Despesa', 'cancelado', 443.43, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6570', 'Carla Despesa', 'concluido', 185.7, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6618', 'Diego Despesa', 'concluido', 46.18, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3367', 'Elena Despesa', 'cancelado', 73.67, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-3751', 'Fábio Despesa', 'cancelado', 67.51, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7317', 'Gisele Despesa', 'pendente', 453.17, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-a961f0f6bf');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5947', 'Hugo Despesa', 'cancelado', 419.47, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-a961f0f6bf');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5311', 'Ana Colaborador', 'cancelado', 383.11, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9915', 'Bruno Colaborador', 'cancelado', 279.15, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4427', 'Carla Colaborador', 'cancelado', 174.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9732', 'Diego Colaborador', 'ativo', 297.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2658', 'Elena Colaborador', 'concluido', 196.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3694', 'Fábio Colaborador', 'concluido', 146.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3432', 'Gisele Colaborador', 'ativo', 234.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1609', 'Hugo Colaborador', 'pendente', 396.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a961f0f6bf', 'hugo.colaborador8@exemplo.local', 'operador');
