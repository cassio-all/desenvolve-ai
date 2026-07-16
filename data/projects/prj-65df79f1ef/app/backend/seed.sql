-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-65df79f1ef
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8020', 'Ana Nota', 'ativo', 80.2, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8282', 'Bruno Nota', 'concluido', 32.82, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4325', 'Carla Nota', 'pendente', 473.25, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3430', 'Diego Nota', 'concluido', 34.3, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6635', 'Elena Nota', 'cancelado', 106.35, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8067', 'Fábio Nota', 'cancelado', 220.67, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2195', 'Gisele Nota', 'cancelado', 121.95, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2378', 'Hugo Nota', 'concluido', 493.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-65df79f1ef');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2996', 'Ana Colaborador', 'ativo', 129.96, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6595', 'Bruno Colaborador', 'cancelado', 45.95, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4624', 'Carla Colaborador', 'ativo', 116.24, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6621', 'Diego Colaborador', 'pendente', 406.21, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8373', 'Elena Colaborador', 'pendente', 123.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4545', 'Fábio Colaborador', 'pendente', 235.45, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4232', 'Gisele Colaborador', 'ativo', 482.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3855', 'Hugo Colaborador', 'cancelado', 488.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-65df79f1ef', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9173', 'Ana Valor', 'pendente', 451.73, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7603', 'Bruno Valor', 'cancelado', 436.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6611', 'Carla Valor', 'cancelado', 346.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5701', 'Diego Valor', 'pendente', 247.01, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9511', 'Elena Valor', 'cancelado', 335.11, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4950', 'Fábio Valor', 'concluido', 459.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8599', 'Gisele Valor', 'cancelado', 495.99, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8876', 'Hugo Valor', 'ativo', 158.76, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-65df79f1ef');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3290', 'Ana Centro', 'concluido', 42.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9200', 'Bruno Centro', 'ativo', 62.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1287', 'Carla Centro', 'cancelado', 402.87, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4052', 'Diego Centro', 'ativo', 170.52, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7629', 'Elena Centro', 'pendente', 26.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5724', 'Fábio Centro', 'ativo', 157.24, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8537', 'Gisele Centro', 'pendente', 305.37, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-65df79f1ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8006', 'Hugo Centro', 'concluido', 380.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-65df79f1ef');
