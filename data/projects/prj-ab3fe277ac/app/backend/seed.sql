-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ab3fe277ac
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8306', 'Ana Reembolso', 'concluido', 153.06, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9856', 'Bruno Reembolso', 'ativo', 268.56, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-5091', 'Carla Reembolso', 'cancelado', 390.91, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6504', 'Diego Reembolso', 'ativo', 365.04, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-3877', 'Elena Reembolso', 'pendente', 38.77, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1531', 'Fábio Reembolso', 'cancelado', 455.31, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7173', 'Gisele Reembolso', 'pendente', 411.73, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3707', 'Hugo Reembolso', 'cancelado', 37.07, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-ab3fe277ac');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6651', 'Ana Despesa', 'cancelado', 416.51, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3185', 'Bruno Despesa', 'pendente', 261.85, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4609', 'Carla Despesa', 'pendente', 326.09, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1039', 'Diego Despesa', 'cancelado', 460.39, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5332', 'Elena Despesa', 'ativo', 303.32, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5294', 'Fábio Despesa', 'concluido', 472.94, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3485', 'Gisele Despesa', 'pendente', 464.85, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7023', 'Hugo Despesa', 'cancelado', 400.23, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-ab3fe277ac');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6699', 'Ana Colaborador', 'cancelado', 416.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9665', 'Bruno Colaborador', 'pendente', 276.65, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8819', 'Carla Colaborador', 'cancelado', 128.19, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9371', 'Diego Colaborador', 'cancelado', 33.71, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6118', 'Elena Colaborador', 'concluido', 171.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5431', 'Fábio Colaborador', 'cancelado', 444.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7241', 'Gisele Colaborador', 'pendente', 342.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2185', 'Hugo Colaborador', 'pendente', 11.85, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ab3fe277ac', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3742', 'Ana Centro', 'concluido', 177.42, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4811', 'Bruno Centro', 'cancelado', 58.11, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5869', 'Carla Centro', 'pendente', 38.69, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6388', 'Diego Centro', 'ativo', 353.88, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1887', 'Elena Centro', 'cancelado', 158.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8034', 'Fábio Centro', 'concluido', 460.34, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2468', 'Gisele Centro', 'ativo', 484.68, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4902', 'Hugo Centro', 'concluido', 239.02, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ab3fe277ac');
