-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bf018f3a32
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1646', 'Ana Nota', 'concluido', 216.46, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4581', 'Bruno Nota', 'pendente', 435.81, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3649', 'Carla Nota', 'pendente', 396.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9581', 'Diego Nota', 'pendente', 245.81, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2772', 'Elena Nota', 'ativo', 367.72, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9476', 'Fábio Nota', 'ativo', 494.76, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1368', 'Gisele Nota', 'ativo', 453.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6892', 'Hugo Nota', 'ativo', 468.92, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-bf018f3a32');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6284', 'Ana Colaborador', 'ativo', 142.84, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2905', 'Bruno Colaborador', 'pendente', 489.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2700', 'Carla Colaborador', 'ativo', 357.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6925', 'Diego Colaborador', 'pendente', 89.25, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3866', 'Elena Colaborador', 'concluido', 458.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3593', 'Fábio Colaborador', 'pendente', 215.93, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2213', 'Gisele Colaborador', 'pendente', 182.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2340', 'Hugo Colaborador', 'ativo', 483.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bf018f3a32', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3481', 'Ana Valor', 'pendente', 114.81, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9860', 'Bruno Valor', 'ativo', 208.6, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4411', 'Carla Valor', 'cancelado', 354.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8745', 'Diego Valor', 'pendente', 347.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5550', 'Elena Valor', 'concluido', 185.5, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7403', 'Fábio Valor', 'cancelado', 164.03, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1456', 'Gisele Valor', 'ativo', 14.56, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6997', 'Hugo Valor', 'pendente', 259.97, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-bf018f3a32');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8675', 'Ana Centro', 'cancelado', 256.75, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1378', 'Bruno Centro', 'concluido', 133.78, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4675', 'Carla Centro', 'cancelado', 126.75, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6941', 'Diego Centro', 'pendente', 309.41, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4412', 'Elena Centro', 'ativo', 164.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6497', 'Fábio Centro', 'pendente', 244.97, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9831', 'Gisele Centro', 'cancelado', 288.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-bf018f3a32');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3065', 'Hugo Centro', 'pendente', 210.65, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-bf018f3a32');
