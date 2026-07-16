-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-495d5075ee
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4807', 'Ana Nota', 'cancelado', 478.07, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8752', 'Bruno Nota', 'ativo', 367.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3898', 'Carla Nota', 'concluido', 78.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8294', 'Diego Nota', 'concluido', 52.94, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9047', 'Elena Nota', 'cancelado', 10.47, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5202', 'Fábio Nota', 'concluido', 202.02, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5564', 'Gisele Nota', 'ativo', 255.64, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8008', 'Hugo Nota', 'ativo', 340.08, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-495d5075ee');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8611', 'Ana Colaborador', 'cancelado', 266.11, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-495d5075ee', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8115', 'Bruno Colaborador', 'cancelado', 181.15, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-495d5075ee', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6554', 'Carla Colaborador', 'concluido', 255.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-495d5075ee', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9248', 'Diego Colaborador', 'ativo', 12.48, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-495d5075ee', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9078', 'Elena Colaborador', 'concluido', 80.78, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-495d5075ee', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7572', 'Fábio Colaborador', 'ativo', 205.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-495d5075ee', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9219', 'Gisele Colaborador', 'cancelado', 322.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-495d5075ee', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5772', 'Hugo Colaborador', 'ativo', 227.72, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-495d5075ee', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3475', 'Ana Valor', 'cancelado', 364.75, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3084', 'Bruno Valor', 'ativo', 10.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3312', 'Carla Valor', 'ativo', 63.12, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6178', 'Diego Valor', 'concluido', 331.78, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1699', 'Elena Valor', 'cancelado', 176.99, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9082', 'Fábio Valor', 'concluido', 80.82, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1395', 'Gisele Valor', 'cancelado', 343.95, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1083', 'Hugo Valor', 'cancelado', 420.83, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-495d5075ee');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9179', 'Ana Centro', 'cancelado', 61.79, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4407', 'Bruno Centro', 'cancelado', 164.07, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7989', 'Carla Centro', 'pendente', 39.89, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3126', 'Diego Centro', 'concluido', 321.26, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1819', 'Elena Centro', 'cancelado', 288.19, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6719', 'Fábio Centro', 'cancelado', 87.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7626', 'Gisele Centro', 'concluido', 76.26, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-495d5075ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1234', 'Hugo Centro', 'concluido', 182.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-495d5075ee');
