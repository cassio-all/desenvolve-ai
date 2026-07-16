-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-917624024c
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6238', 'Ana Reembolso', 'concluido', 232.38, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6958', 'Bruno Reembolso', 'concluido', 209.58, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4596', 'Carla Reembolso', 'ativo', 285.96, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8042', 'Diego Reembolso', 'concluido', 240.42, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4727', 'Elena Reembolso', 'cancelado', 367.27, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6436', 'Fábio Reembolso', 'ativo', 14.36, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8616', 'Gisele Reembolso', 'ativo', 416.16, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1285', 'Hugo Reembolso', 'pendente', 142.85, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-917624024c');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-5560', 'Ana Despesa', 'ativo', 35.6, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5297', 'Bruno Despesa', 'pendente', 342.97, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9623', 'Carla Despesa', 'cancelado', 246.23, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8741', 'Diego Despesa', 'pendente', 377.41, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5994', 'Elena Despesa', 'concluido', 219.94, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8651', 'Fábio Despesa', 'cancelado', 26.51, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-5256', 'Gisele Despesa', 'ativo', 282.56, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-917624024c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-6044', 'Hugo Despesa', 'ativo', 440.44, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-917624024c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5889', 'Ana Colaborador', 'pendente', 318.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-917624024c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4509', 'Bruno Colaborador', 'pendente', 95.09, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-917624024c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4526', 'Carla Colaborador', 'concluido', 505.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-917624024c', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2811', 'Diego Colaborador', 'cancelado', 318.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-917624024c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2487', 'Elena Colaborador', 'cancelado', 244.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-917624024c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6413', 'Fábio Colaborador', 'pendente', 244.13, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-917624024c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4815', 'Gisele Colaborador', 'cancelado', 148.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-917624024c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8563', 'Hugo Colaborador', 'cancelado', 315.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-917624024c', 'hugo.colaborador8@exemplo.local', 'usuario');
