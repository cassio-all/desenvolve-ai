-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a4dd906c71
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2151', 'Ana Nota', 'cancelado', 141.51, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8597', 'Bruno Nota', 'pendente', 45.97, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1224', 'Carla Nota', 'ativo', 362.24, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7536', 'Diego Nota', 'ativo', 395.36, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9512', 'Elena Nota', 'ativo', 45.12, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6875', 'Fábio Nota', 'cancelado', 168.75, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5898', 'Gisele Nota', 'concluido', 388.98, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1180', 'Hugo Nota', 'ativo', 431.8, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a4dd906c71');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8572', 'Ana Colaborador', 'ativo', 145.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3056', 'Bruno Colaborador', 'ativo', 270.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4078', 'Carla Colaborador', 'concluido', 360.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8540', 'Diego Colaborador', 'ativo', 145.4, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1529', 'Elena Colaborador', 'pendente', 105.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1228', 'Fábio Colaborador', 'ativo', 292.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5683', 'Gisele Colaborador', 'cancelado', 316.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9945', 'Hugo Colaborador', 'pendente', 229.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a4dd906c71', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7143', 'Ana Valor', 'cancelado', 131.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5304', 'Bruno Valor', 'ativo', 53.04, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2158', 'Carla Valor', 'concluido', 21.58, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8349', 'Diego Valor', 'pendente', 273.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2904', 'Elena Valor', 'ativo', 449.04, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5060', 'Fábio Valor', 'ativo', 290.6, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3376', 'Gisele Valor', 'ativo', 33.76, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9604', 'Hugo Valor', 'ativo', 246.04, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a4dd906c71');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9314', 'Ana Centro', 'concluido', 133.14, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5677', 'Bruno Centro', 'pendente', 66.77, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6539', 'Carla Centro', 'cancelado', 285.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3356', 'Diego Centro', 'ativo', 83.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7739', 'Elena Centro', 'cancelado', 47.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2759', 'Fábio Centro', 'cancelado', 407.59, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4803', 'Gisele Centro', 'cancelado', 58.03, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a4dd906c71');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1638', 'Hugo Centro', 'concluido', 476.38, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a4dd906c71');
