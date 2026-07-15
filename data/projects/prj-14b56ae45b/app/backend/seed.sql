-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-14b56ae45b
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1029', 'Ana Reembolso', 'pendente', 100.29, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7652', 'Bruno Reembolso', 'ativo', 376.52, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1443', 'Carla Reembolso', 'cancelado', 64.43, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9728', 'Diego Reembolso', 'ativo', 507.28, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6545', 'Elena Reembolso', 'pendente', 395.45, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3407', 'Fábio Reembolso', 'cancelado', 284.07, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6623', 'Gisele Reembolso', 'cancelado', 176.23, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3961', 'Hugo Reembolso', 'pendente', 119.61, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-14b56ae45b');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2289', 'Ana Despesa', 'pendente', 52.89, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3056', 'Bruno Despesa', 'ativo', 470.56, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6886', 'Carla Despesa', 'concluido', 398.86, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5297', 'Diego Despesa', 'pendente', 192.97, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-6809', 'Elena Despesa', 'pendente', 108.09, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6593', 'Fábio Despesa', 'pendente', 345.93, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7748', 'Gisele Despesa', 'ativo', 337.48, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3876', 'Hugo Despesa', 'ativo', 218.76, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-14b56ae45b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7590', 'Ana Colaborador', 'concluido', 215.9, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9482', 'Bruno Colaborador', 'concluido', 414.82, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3053', 'Carla Colaborador', 'pendente', 200.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1002', 'Diego Colaborador', 'concluido', 400.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2317', 'Elena Colaborador', 'pendente', 363.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5560', 'Fábio Colaborador', 'ativo', 415.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2904', 'Gisele Colaborador', 'ativo', 319.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2348', 'Hugo Colaborador', 'ativo', 503.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-14b56ae45b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7996', 'Ana Centro', 'ativo', 469.96, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6867', 'Bruno Centro', 'cancelado', 58.67, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2423', 'Carla Centro', 'cancelado', 344.23, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3543', 'Diego Centro', 'cancelado', 155.43, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8233', 'Elena Centro', 'pendente', 232.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4298', 'Fábio Centro', 'concluido', 432.98, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5120', 'Gisele Centro', 'ativo', 321.2, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-14b56ae45b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3408', 'Hugo Centro', 'ativo', 44.08, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-14b56ae45b');
