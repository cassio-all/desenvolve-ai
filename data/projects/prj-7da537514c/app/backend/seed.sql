-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7da537514c
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-9602', 'Ana Reembolso', 'concluido', 196.02, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8897', 'Bruno Reembolso', 'pendente', 188.97, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4079', 'Carla Reembolso', 'cancelado', 140.79, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8038', 'Diego Reembolso', 'concluido', 150.38, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1300', 'Elena Reembolso', 'ativo', 233.0, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7331', 'Fábio Reembolso', 'cancelado', 403.31, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6148', 'Gisele Reembolso', 'ativo', 401.48, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-9988', 'Hugo Reembolso', 'ativo', 409.88, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-7da537514c');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-9659', 'Ana Despesa', 'cancelado', 446.59, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6268', 'Bruno Despesa', 'ativo', 302.68, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4845', 'Carla Despesa', 'pendente', 388.45, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-3494', 'Diego Despesa', 'concluido', 274.94, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8853', 'Elena Despesa', 'pendente', 468.53, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9622', 'Fábio Despesa', 'concluido', 56.22, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7659', 'Gisele Despesa', 'cancelado', 416.59, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1215', 'Hugo Despesa', 'cancelado', 52.15, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-7da537514c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8536', 'Ana Colaborador', 'ativo', 65.36, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7da537514c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4845', 'Bruno Colaborador', 'pendente', 158.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7da537514c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8601', 'Carla Colaborador', 'pendente', 426.01, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7da537514c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2801', 'Diego Colaborador', 'pendente', 98.01, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7da537514c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8503', 'Elena Colaborador', 'cancelado', 365.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7da537514c', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9451', 'Fábio Colaborador', 'cancelado', 84.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7da537514c', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4560', 'Gisele Colaborador', 'ativo', 305.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7da537514c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6410', 'Hugo Colaborador', 'concluido', 364.1, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7da537514c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8368', 'Ana Centro', 'ativo', 173.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8633', 'Bruno Centro', 'pendente', 446.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5186', 'Carla Centro', 'concluido', 241.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2902', 'Diego Centro', 'concluido', 389.02, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9514', 'Elena Centro', 'concluido', 325.14, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5256', 'Fábio Centro', 'ativo', 462.56, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3086', 'Gisele Centro', 'concluido', 210.86, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7da537514c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1363', 'Hugo Centro', 'cancelado', 243.63, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7da537514c');
