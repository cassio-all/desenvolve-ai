-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7ea061d4a0
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5039', 'Ana Reembolso', 'cancelado', 360.39, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4634', 'Bruno Reembolso', 'concluido', 146.34, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6004', 'Carla Reembolso', 'ativo', 110.04, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8263', 'Diego Reembolso', 'cancelado', 402.63, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7529', 'Elena Reembolso', 'pendente', 175.29, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6716', 'Fábio Reembolso', 'ativo', 427.16, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1949', 'Gisele Reembolso', 'pendente', 469.49, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7605', 'Hugo Reembolso', 'pendente', 306.05, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7ea061d4a0');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4724', 'Ana Despesa', 'ativo', 417.24, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6684', 'Bruno Despesa', 'ativo', 426.84, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3015', 'Carla Despesa', 'cancelado', 330.15, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7068', 'Diego Despesa', 'ativo', 330.68, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3179', 'Elena Despesa', 'cancelado', 161.79, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4768', 'Fábio Despesa', 'ativo', 147.68, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4925', 'Gisele Despesa', 'pendente', 129.25, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7ea061d4a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5556', 'Hugo Despesa', 'ativo', 175.56, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7ea061d4a0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6475', 'Ana Colaborador', 'cancelado', 64.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6295', 'Bruno Colaborador', 'cancelado', 92.95, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9428', 'Carla Colaborador', 'ativo', 84.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6778', 'Diego Colaborador', 'concluido', 117.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7033', 'Elena Colaborador', 'pendente', 420.33, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9247', 'Fábio Colaborador', 'cancelado', 392.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8515', 'Gisele Colaborador', 'cancelado', 315.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5872', 'Hugo Colaborador', 'ativo', 218.72, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7ea061d4a0', 'hugo.colaborador8@exemplo.local', 'admin');
