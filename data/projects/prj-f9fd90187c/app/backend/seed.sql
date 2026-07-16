-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f9fd90187c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6440', 'Ana Nota', 'ativo', 34.4, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3428', 'Bruno Nota', 'ativo', 44.28, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9582', 'Carla Nota', 'concluido', 355.82, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7192', 'Diego Nota', 'ativo', 441.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6934', 'Elena Nota', 'concluido', 489.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5772', 'Fábio Nota', 'ativo', 217.72, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3041', 'Gisele Nota', 'pendente', 40.41, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6123', 'Hugo Nota', 'cancelado', 311.23, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f9fd90187c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2904', 'Ana Colaborador', 'ativo', 429.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9445', 'Bruno Colaborador', 'pendente', 154.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5503', 'Carla Colaborador', 'cancelado', 155.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6687', 'Diego Colaborador', 'cancelado', 216.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3772', 'Elena Colaborador', 'ativo', 367.72, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3579', 'Fábio Colaborador', 'cancelado', 215.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3903', 'Gisele Colaborador', 'cancelado', 59.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2930', 'Hugo Colaborador', 'concluido', 429.3, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f9fd90187c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1552', 'Ana Valor', 'ativo', 475.52, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8736', 'Bruno Valor', 'ativo', 237.36, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9054', 'Carla Valor', 'concluido', 330.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3053', 'Diego Valor', 'pendente', 80.53, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4674', 'Elena Valor', 'concluido', 76.74, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4549', 'Fábio Valor', 'pendente', 135.49, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2809', 'Gisele Valor', 'pendente', 228.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1387', 'Hugo Valor', 'cancelado', 143.87, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f9fd90187c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3952', 'Ana Centro', 'ativo', 179.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6449', 'Bruno Centro', 'pendente', 144.49, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2633', 'Carla Centro', 'pendente', 86.33, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4785', 'Diego Centro', 'pendente', 167.85, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7641', 'Elena Centro', 'pendente', 376.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3848', 'Fábio Centro', 'ativo', 118.48, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4326', 'Gisele Centro', 'concluido', 363.26, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f9fd90187c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5354', 'Hugo Centro', 'concluido', 463.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f9fd90187c');
