-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3c01685f03
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5107', 'Ana Nota', 'cancelado', 311.07, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4344', 'Bruno Nota', 'ativo', 13.44, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9919', 'Carla Nota', 'cancelado', 509.19, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7606', 'Diego Nota', 'concluido', 76.06, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1687', 'Elena Nota', 'cancelado', 486.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9810', 'Fábio Nota', 'concluido', 38.1, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9376', 'Gisele Nota', 'ativo', 323.76, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2983', 'Hugo Nota', 'cancelado', 369.83, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3c01685f03');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7493', 'Ana Colaborador', 'pendente', 384.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3c01685f03', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5103', 'Bruno Colaborador', 'cancelado', 171.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3c01685f03', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1937', 'Carla Colaborador', 'pendente', 499.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3c01685f03', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2875', 'Diego Colaborador', 'cancelado', 228.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3c01685f03', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4464', 'Elena Colaborador', 'ativo', 94.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3c01685f03', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1002', 'Fábio Colaborador', 'concluido', 30.02, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3c01685f03', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3521', 'Gisele Colaborador', 'pendente', 435.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3c01685f03', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1901', 'Hugo Colaborador', 'pendente', 79.01, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3c01685f03', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9046', 'Ana Valor', 'concluido', 360.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6199', 'Bruno Valor', 'cancelado', 291.99, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8548', 'Carla Valor', 'ativo', 385.48, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4390', 'Diego Valor', 'concluido', 233.9, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7503', 'Elena Valor', 'cancelado', 475.03, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2600', 'Fábio Valor', 'ativo', 346.0, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4658', 'Gisele Valor', 'concluido', 426.58, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3713', 'Hugo Valor', 'pendente', 17.13, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3c01685f03');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7091', 'Ana Centro', 'cancelado', 350.91, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6858', 'Bruno Centro', 'concluido', 438.58, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8773', 'Carla Centro', 'pendente', 17.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3680', 'Diego Centro', 'ativo', 316.8, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4475', 'Elena Centro', 'cancelado', 74.75, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6125', 'Fábio Centro', 'pendente', 291.25, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8113', 'Gisele Centro', 'pendente', 461.13, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3c01685f03');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9061', 'Hugo Centro', 'pendente', 180.61, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3c01685f03');
