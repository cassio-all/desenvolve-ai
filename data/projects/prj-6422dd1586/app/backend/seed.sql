-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6422dd1586
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7820', 'Ana Reembolso', 'ativo', 388.2, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-6057', 'Bruno Reembolso', 'pendente', 90.57, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2709', 'Carla Reembolso', 'pendente', 167.09, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5145', 'Diego Reembolso', 'pendente', 341.45, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9917', 'Elena Reembolso', 'pendente', 229.17, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-8145', 'Fábio Reembolso', 'pendente', 51.45, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8945', 'Gisele Reembolso', 'pendente', 159.45, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4503', 'Hugo Reembolso', 'cancelado', 15.03, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-6422dd1586');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-2570', 'Ana Despesa', 'concluido', 455.7, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7820', 'Bruno Despesa', 'ativo', 478.2, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4407', 'Carla Despesa', 'cancelado', 394.07, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6303', 'Diego Despesa', 'cancelado', 353.03, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8000', 'Elena Despesa', 'ativo', 410.0, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8614', 'Fábio Despesa', 'concluido', 386.14, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4697', 'Gisele Despesa', 'pendente', 346.97, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4528', 'Hugo Despesa', 'ativo', 425.28, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-6422dd1586');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2956', 'Ana Colaborador', 'ativo', 489.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6422dd1586', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9718', 'Bruno Colaborador', 'concluido', 497.18, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6422dd1586', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5935', 'Carla Colaborador', 'cancelado', 389.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6422dd1586', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8292', 'Diego Colaborador', 'ativo', 342.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6422dd1586', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5340', 'Elena Colaborador', 'ativo', 453.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6422dd1586', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1011', 'Fábio Colaborador', 'cancelado', 160.11, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6422dd1586', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9788', 'Gisele Colaborador', 'ativo', 167.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6422dd1586', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7050', 'Hugo Colaborador', 'concluido', 310.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6422dd1586', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1632', 'Ana Centro', 'ativo', 316.32, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8371', 'Bruno Centro', 'cancelado', 43.71, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8688', 'Carla Centro', 'ativo', 456.88, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3106', 'Diego Centro', 'concluido', 201.06, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3452', 'Elena Centro', 'ativo', 184.52, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7161', 'Fábio Centro', 'pendente', 61.61, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8590', 'Gisele Centro', 'concluido', 145.9, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6422dd1586');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6732', 'Hugo Centro', 'ativo', 337.32, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6422dd1586');
