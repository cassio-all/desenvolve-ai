-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7d351de0fc
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7229', 'Ana Nota', 'pendente', 272.29, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9884', 'Bruno Nota', 'ativo', 318.84, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1600', 'Carla Nota', 'ativo', 106.0, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8520', 'Diego Nota', 'ativo', 445.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5349', 'Elena Nota', 'pendente', 273.49, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7128', 'Fábio Nota', 'ativo', 481.28, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6020', 'Gisele Nota', 'ativo', 440.2, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2670', 'Hugo Nota', 'concluido', 206.7, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7d351de0fc');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6441', 'Ana Colaborador', 'pendente', 484.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1919', 'Bruno Colaborador', 'cancelado', 439.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3768', 'Carla Colaborador', 'ativo', 107.68, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2505', 'Diego Colaborador', 'pendente', 135.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6688', 'Elena Colaborador', 'ativo', 376.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7740', 'Fábio Colaborador', 'ativo', 337.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8738', 'Gisele Colaborador', 'concluido', 507.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3407', 'Hugo Colaborador', 'cancelado', 414.07, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7d351de0fc', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7214', 'Ana Valor', 'concluido', 252.14, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5411', 'Bruno Valor', 'cancelado', 214.11, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7296', 'Carla Valor', 'ativo', 62.96, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6459', 'Diego Valor', 'cancelado', 184.59, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1699', 'Elena Valor', 'cancelado', 156.99, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3794', 'Fábio Valor', 'concluido', 347.94, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4439', 'Gisele Valor', 'cancelado', 154.39, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1052', 'Hugo Valor', 'ativo', 90.52, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7d351de0fc');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5880', 'Ana Centro', 'ativo', 158.8, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2195', 'Bruno Centro', 'cancelado', 431.95, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9889', 'Carla Centro', 'pendente', 208.89, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5814', 'Diego Centro', 'concluido', 458.14, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2391', 'Elena Centro', 'cancelado', 333.91, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8193', 'Fábio Centro', 'pendente', 311.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4328', 'Gisele Centro', 'ativo', 483.28, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7d351de0fc');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2327', 'Hugo Centro', 'cancelado', 343.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7d351de0fc');
