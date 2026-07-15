-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-848b21c3fe
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1073', 'Ana Reembolso', 'pendente', 100.73, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8017', 'Bruno Reembolso', 'pendente', 350.17, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5778', 'Carla Reembolso', 'concluido', 137.78, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2809', 'Diego Reembolso', 'pendente', 118.09, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5143', 'Elena Reembolso', 'cancelado', 201.43, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8686', 'Fábio Reembolso', 'concluido', 176.86, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2246', 'Gisele Reembolso', 'concluido', 102.46, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3460', 'Hugo Reembolso', 'ativo', 354.6, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-848b21c3fe');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4013', 'Ana Despesa', 'pendente', 220.13, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8011', 'Bruno Despesa', 'cancelado', 40.11, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3237', 'Carla Despesa', 'pendente', 342.37, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8115', 'Diego Despesa', 'cancelado', 201.15, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-4018', 'Elena Despesa', 'concluido', 430.18, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7288', 'Fábio Despesa', 'ativo', 222.88, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-9842', 'Gisele Despesa', 'concluido', 408.42, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5969', 'Hugo Despesa', 'pendente', 349.69, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-848b21c3fe');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1472', 'Ana Colaborador', 'ativo', 124.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8745', 'Bruno Colaborador', 'pendente', 67.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2904', 'Carla Colaborador', 'ativo', 469.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8283', 'Diego Colaborador', 'cancelado', 32.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3703', 'Elena Colaborador', 'cancelado', 497.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5343', 'Fábio Colaborador', 'cancelado', 233.43, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7040', 'Gisele Colaborador', 'ativo', 50.4, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9590', 'Hugo Colaborador', 'concluido', 305.9, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-848b21c3fe', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3017', 'Ana Centro', 'pendente', 10.17, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3629', 'Bruno Centro', 'pendente', 356.29, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6584', 'Carla Centro', 'ativo', 185.84, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4600', 'Diego Centro', 'ativo', 356.0, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3172', 'Elena Centro', 'ativo', 401.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6383', 'Fábio Centro', 'cancelado', 223.83, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9208', 'Gisele Centro', 'ativo', 482.08, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-848b21c3fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3480', 'Hugo Centro', 'ativo', 474.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-848b21c3fe');
