-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6fef1b3915
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7697', 'Ana Nota', 'pendente', 156.97, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8142', 'Bruno Nota', 'concluido', 241.42, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2229', 'Carla Nota', 'pendente', 162.29, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6940', 'Diego Nota', 'ativo', 269.4, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5932', 'Elena Nota', 'ativo', 229.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2912', 'Fábio Nota', 'ativo', 459.12, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9002', 'Gisele Nota', 'concluido', 440.02, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2037', 'Hugo Nota', 'pendente', 190.37, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6fef1b3915');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1102', 'Ana Colaborador', 'concluido', 251.02, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9910', 'Bruno Colaborador', 'concluido', 79.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5581', 'Carla Colaborador', 'pendente', 495.81, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8116', 'Diego Colaborador', 'ativo', 431.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6426', 'Elena Colaborador', 'concluido', 284.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1016', 'Fábio Colaborador', 'ativo', 320.16, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2237', 'Gisele Colaborador', 'pendente', 282.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6284', 'Hugo Colaborador', 'ativo', 252.84, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6fef1b3915', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5063', 'Ana Valor', 'cancelado', 170.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6222', 'Bruno Valor', 'concluido', 122.22, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7538', 'Carla Valor', 'concluido', 465.38, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3170', 'Diego Valor', 'concluido', 101.7, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1609', 'Elena Valor', 'pendente', 186.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1481', 'Fábio Valor', 'pendente', 384.81, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4892', 'Gisele Valor', 'ativo', 378.92, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4166', 'Hugo Valor', 'concluido', 241.66, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6fef1b3915');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8652', 'Ana Centro', 'ativo', 146.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7614', 'Bruno Centro', 'concluido', 496.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2929', 'Carla Centro', 'pendente', 319.29, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7786', 'Diego Centro', 'concluido', 327.86, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8305', 'Elena Centro', 'pendente', 113.05, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2206', 'Fábio Centro', 'concluido', 162.06, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2407', 'Gisele Centro', 'cancelado', 104.07, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6fef1b3915');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6499', 'Hugo Centro', 'cancelado', 364.99, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6fef1b3915');
