-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b14aed887a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5608', 'Ana Nota', 'ativo', 16.08, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8844', 'Bruno Nota', 'ativo', 488.44, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5654', 'Carla Nota', 'concluido', 66.54, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5493', 'Diego Nota', 'pendente', 384.93, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5987', 'Elena Nota', 'cancelado', 499.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2345', 'Fábio Nota', 'pendente', 193.45, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4067', 'Gisele Nota', 'cancelado', 350.67, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2081', 'Hugo Nota', 'pendente', 420.81, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b14aed887a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3009', 'Ana Colaborador', 'pendente', 240.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b14aed887a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6777', 'Bruno Colaborador', 'pendente', 327.77, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b14aed887a', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8241', 'Carla Colaborador', 'pendente', 272.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b14aed887a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1333', 'Diego Colaborador', 'pendente', 23.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b14aed887a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9448', 'Elena Colaborador', 'ativo', 454.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b14aed887a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1963', 'Fábio Colaborador', 'cancelado', 379.63, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b14aed887a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8761', 'Gisele Colaborador', 'pendente', 27.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b14aed887a', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5654', 'Hugo Colaborador', 'concluido', 336.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b14aed887a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1243', 'Ana Valor', 'cancelado', 362.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2806', 'Bruno Valor', 'concluido', 58.06, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5674', 'Carla Valor', 'concluido', 416.74, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4361', 'Diego Valor', 'pendente', 213.61, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6997', 'Elena Valor', 'pendente', 179.97, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7079', 'Fábio Valor', 'cancelado', 170.79, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7321', 'Gisele Valor', 'pendente', 253.21, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3166', 'Hugo Valor', 'concluido', 181.66, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b14aed887a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5209', 'Ana Centro', 'pendente', 92.09, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4442', 'Bruno Centro', 'concluido', 244.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7970', 'Carla Centro', 'concluido', 399.7, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1550', 'Diego Centro', 'concluido', 365.5, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5753', 'Elena Centro', 'pendente', 237.53, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7227', 'Fábio Centro', 'cancelado', 452.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4404', 'Gisele Centro', 'ativo', 454.04, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b14aed887a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4557', 'Hugo Centro', 'pendente', 205.57, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b14aed887a');
