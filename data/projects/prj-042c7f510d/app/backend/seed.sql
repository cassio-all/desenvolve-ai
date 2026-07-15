-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-042c7f510d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5908', 'Ana Reembolso', 'ativo', 289.08, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6001', 'Bruno Reembolso', 'pendente', 400.01, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4511', 'Carla Reembolso', 'cancelado', 315.11, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8483', 'Diego Reembolso', 'cancelado', 134.83, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3795', 'Elena Reembolso', 'cancelado', 377.95, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7144', 'Fábio Reembolso', 'ativo', 341.44, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5402', 'Gisele Reembolso', 'concluido', 54.02, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1170', 'Hugo Reembolso', 'concluido', 261.7, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-042c7f510d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7256', 'Ana Despesa', 'ativo', 412.56, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6773', 'Bruno Despesa', 'pendente', 197.73, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7048', 'Carla Despesa', 'ativo', 420.48, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3405', 'Diego Despesa', 'pendente', 234.05, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5998', 'Elena Despesa', 'concluido', 309.98, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8166', 'Fábio Despesa', 'concluido', 391.66, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6723', 'Gisele Despesa', 'cancelado', 107.23, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-042c7f510d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8633', 'Hugo Despesa', 'pendente', 256.33, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-042c7f510d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5176', 'Ana Colaborador', 'ativo', 111.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-042c7f510d', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3292', 'Bruno Colaborador', 'ativo', 102.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-042c7f510d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1715', 'Carla Colaborador', 'cancelado', 347.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-042c7f510d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6533', 'Diego Colaborador', 'pendente', 65.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-042c7f510d', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5620', 'Elena Colaborador', 'ativo', 446.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-042c7f510d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2874', 'Fábio Colaborador', 'concluido', 98.74, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-042c7f510d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3896', 'Gisele Colaborador', 'ativo', 108.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-042c7f510d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3768', 'Hugo Colaborador', 'ativo', 137.68, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-042c7f510d', 'hugo.colaborador8@exemplo.local', 'admin');
