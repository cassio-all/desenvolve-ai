-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2fa8f283e7
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4305', 'Ana Reembolso', 'pendente', 333.05, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6617', 'Bruno Reembolso', 'pendente', 256.17, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1710', 'Carla Reembolso', 'concluido', 427.1, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-7430', 'Diego Reembolso', 'concluido', 224.3, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9362', 'Elena Reembolso', 'concluido', 83.62, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5662', 'Fábio Reembolso', 'concluido', 486.62, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2374', 'Gisele Reembolso', 'concluido', 193.74, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3367', 'Hugo Reembolso', 'cancelado', 223.67, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-2fa8f283e7');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6776', 'Ana Despesa', 'ativo', 187.76, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6946', 'Bruno Despesa', 'concluido', 289.46, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9214', 'Carla Despesa', 'concluido', 12.14, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7569', 'Diego Despesa', 'pendente', 295.69, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8057', 'Elena Despesa', 'pendente', 320.57, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9464', 'Fábio Despesa', 'ativo', 384.64, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6619', 'Gisele Despesa', 'cancelado', 156.19, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-2fa8f283e7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1784', 'Hugo Despesa', 'ativo', 47.84, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-2fa8f283e7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3252', 'Ana Colaborador', 'ativo', 362.52, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1329', 'Bruno Colaborador', 'pendente', 113.29, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3526', 'Carla Colaborador', 'concluido', 15.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8591', 'Diego Colaborador', 'cancelado', 85.91, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7123', 'Elena Colaborador', 'cancelado', 191.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9492', 'Fábio Colaborador', 'ativo', 444.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1648', 'Gisele Colaborador', 'ativo', 216.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6772', 'Hugo Colaborador', 'ativo', 407.72, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2fa8f283e7', 'hugo.colaborador8@exemplo.local', 'admin');
