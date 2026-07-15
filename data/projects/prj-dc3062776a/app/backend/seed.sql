-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dc3062776a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8152', 'Ana Nota', 'ativo', 91.52, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5684', 'Bruno Nota', 'ativo', 496.84, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1498', 'Carla Nota', 'concluido', 234.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4317', 'Diego Nota', 'pendente', 143.17, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7258', 'Elena Nota', 'concluido', 282.58, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1679', 'Fábio Nota', 'cancelado', 86.79, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3750', 'Gisele Nota', 'concluido', 437.5, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4983', 'Hugo Nota', 'cancelado', 449.83, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dc3062776a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2001', 'Ana Colaborador', 'pendente', 130.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dc3062776a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5815', 'Bruno Colaborador', 'cancelado', 398.15, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dc3062776a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7622', 'Carla Colaborador', 'concluido', 276.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dc3062776a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6422', 'Diego Colaborador', 'concluido', 444.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dc3062776a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2451', 'Elena Colaborador', 'cancelado', 184.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dc3062776a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9881', 'Fábio Colaborador', 'pendente', 488.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dc3062776a', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7441', 'Gisele Colaborador', 'pendente', 364.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dc3062776a', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2944', 'Hugo Colaborador', 'ativo', 449.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dc3062776a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7206', 'Ana Valor', 'concluido', 402.06, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4632', 'Bruno Valor', 'ativo', 226.32, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6518', 'Carla Valor', 'concluido', 205.18, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2385', 'Diego Valor', 'pendente', 133.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4606', 'Elena Valor', 'concluido', 56.06, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1780', 'Fábio Valor', 'ativo', 107.8, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1984', 'Gisele Valor', 'ativo', 449.84, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7124', 'Hugo Valor', 'ativo', 351.24, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dc3062776a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4406', 'Ana Centro', 'concluido', 64.06, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1085', 'Bruno Centro', 'pendente', 20.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1312', 'Carla Centro', 'ativo', 413.12, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3879', 'Diego Centro', 'cancelado', 298.79, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1187', 'Elena Centro', 'cancelado', 261.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7507', 'Fábio Centro', 'cancelado', 95.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2481', 'Gisele Centro', 'pendente', 494.81, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dc3062776a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1223', 'Hugo Centro', 'cancelado', 102.23, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dc3062776a');
