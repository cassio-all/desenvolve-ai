-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-11c0d1c694
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2995', 'Ana Nota', 'cancelado', 419.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9919', 'Bruno Nota', 'cancelado', 89.19, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9498', 'Carla Nota', 'concluido', 444.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5213', 'Diego Nota', 'pendente', 162.13, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8973', 'Elena Nota', 'pendente', 129.73, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2012', 'Fábio Nota', 'ativo', 250.12, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9188', 'Gisele Nota', 'ativo', 331.88, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1463', 'Hugo Nota', 'cancelado', 144.63, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-11c0d1c694');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8751', 'Ana Colaborador', 'cancelado', 307.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1339', 'Bruno Colaborador', 'cancelado', 453.39, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3496', 'Carla Colaborador', 'ativo', 24.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2279', 'Diego Colaborador', 'cancelado', 342.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7546', 'Elena Colaborador', 'concluido', 65.46, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6185', 'Fábio Colaborador', 'pendente', 151.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9525', 'Gisele Colaborador', 'pendente', 315.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4279', 'Hugo Colaborador', 'cancelado', 332.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-11c0d1c694', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3197', 'Ana Valor', 'pendente', 191.97, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6107', 'Bruno Valor', 'cancelado', 331.07, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4806', 'Carla Valor', 'concluido', 508.06, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8488', 'Diego Valor', 'ativo', 494.88, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7358', 'Elena Valor', 'concluido', 473.58, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3531', 'Fábio Valor', 'cancelado', 255.31, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4588', 'Gisele Valor', 'ativo', 25.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2403', 'Hugo Valor', 'cancelado', 214.03, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-11c0d1c694');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5377', 'Ana Centro', 'pendente', 223.77, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6309', 'Bruno Centro', 'pendente', 213.09, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8371', 'Carla Centro', 'cancelado', 123.71, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3874', 'Diego Centro', 'concluido', 378.74, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3357', 'Elena Centro', 'pendente', 133.57, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6302', 'Fábio Centro', 'concluido', 433.02, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6495', 'Gisele Centro', 'cancelado', 464.95, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-11c0d1c694');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2903', 'Hugo Centro', 'cancelado', 189.03, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-11c0d1c694');
