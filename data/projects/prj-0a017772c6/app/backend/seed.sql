-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0a017772c6
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8095', 'Ana Nota', 'cancelado', 150.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7757', 'Bruno Nota', 'pendente', 227.57, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2434', 'Carla Nota', 'concluido', 24.34, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7950', 'Diego Nota', 'concluido', 159.5, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5436', 'Elena Nota', 'ativo', 14.36, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4341', 'Fábio Nota', 'pendente', 273.41, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9813', 'Gisele Nota', 'pendente', 38.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4605', 'Hugo Nota', 'pendente', 386.05, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0a017772c6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7272', 'Ana Colaborador', 'ativo', 52.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0a017772c6', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1812', 'Bruno Colaborador', 'ativo', 78.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0a017772c6', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3237', 'Carla Colaborador', 'pendente', 412.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0a017772c6', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4857', 'Diego Colaborador', 'pendente', 348.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0a017772c6', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6651', 'Elena Colaborador', 'cancelado', 496.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0a017772c6', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7570', 'Fábio Colaborador', 'concluido', 125.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0a017772c6', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5725', 'Gisele Colaborador', 'pendente', 497.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0a017772c6', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2603', 'Hugo Colaborador', 'cancelado', 346.03, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0a017772c6', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7161', 'Ana Valor', 'pendente', 81.61, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2280', 'Bruno Valor', 'ativo', 102.8, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3880', 'Carla Valor', 'ativo', 308.8, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4339', 'Diego Valor', 'cancelado', 93.39, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8170', 'Elena Valor', 'concluido', 331.7, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5825', 'Fábio Valor', 'pendente', 378.25, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8058', 'Gisele Valor', 'concluido', 190.58, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3391', 'Hugo Valor', 'cancelado', 193.91, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0a017772c6');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2519', 'Ana Centro', 'cancelado', 495.19, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9973', 'Bruno Centro', 'pendente', 509.73, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5212', 'Carla Centro', 'ativo', 492.12, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3817', 'Diego Centro', 'pendente', 148.17, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3039', 'Elena Centro', 'cancelado', 30.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3346', 'Fábio Centro', 'concluido', 353.46, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7984', 'Gisele Centro', 'ativo', 289.84, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0a017772c6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3812', 'Hugo Centro', 'ativo', 278.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0a017772c6');
