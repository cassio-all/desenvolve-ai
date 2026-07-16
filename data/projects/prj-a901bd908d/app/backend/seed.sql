-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a901bd908d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4030', 'Ana Reembolso', 'concluido', 250.3, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7093', 'Bruno Reembolso', 'pendente', 270.93, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8570', 'Carla Reembolso', 'concluido', 445.7, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2791', 'Diego Reembolso', 'cancelado', 437.91, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4656', 'Elena Reembolso', 'ativo', 186.56, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3587', 'Fábio Reembolso', 'cancelado', 365.87, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9334', 'Gisele Reembolso', 'concluido', 93.34, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8865', 'Hugo Reembolso', 'pendente', 508.65, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-a901bd908d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8288', 'Ana Despesa', 'ativo', 502.88, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6441', 'Bruno Despesa', 'pendente', 474.41, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-6256', 'Carla Despesa', 'ativo', 162.56, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1962', 'Diego Despesa', 'concluido', 139.62, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5278', 'Elena Despesa', 'concluido', 152.78, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5956', 'Fábio Despesa', 'ativo', 49.56, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3093', 'Gisele Despesa', 'pendente', 250.93, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-a901bd908d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7476', 'Hugo Despesa', 'ativo', 294.76, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-a901bd908d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8815', 'Ana Colaborador', 'cancelado', 458.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a901bd908d', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1260', 'Bruno Colaborador', 'ativo', 362.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a901bd908d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9686', 'Carla Colaborador', 'concluido', 316.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a901bd908d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5346', 'Diego Colaborador', 'concluido', 43.46, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a901bd908d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1595', 'Elena Colaborador', 'cancelado', 245.95, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a901bd908d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3269', 'Fábio Colaborador', 'pendente', 432.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a901bd908d', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6150', 'Gisele Colaborador', 'concluido', 281.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a901bd908d', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4217', 'Hugo Colaborador', 'pendente', 62.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a901bd908d', 'hugo.colaborador8@exemplo.local', 'operador');
