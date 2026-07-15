-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3ba94bb8cf
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9935', 'Ana Nota', 'cancelado', 309.35, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4270', 'Bruno Nota', 'concluido', 432.7, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8388', 'Carla Nota', 'ativo', 393.88, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4487', 'Diego Nota', 'cancelado', 144.87, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8071', 'Elena Nota', 'cancelado', 70.71, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5238', 'Fábio Nota', 'concluido', 282.38, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2332', 'Gisele Nota', 'ativo', 313.32, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6980', 'Hugo Nota', 'ativo', 399.8, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9237', 'Ana Colaborador', 'pendente', 122.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4479', 'Bruno Colaborador', 'cancelado', 264.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8435', 'Carla Colaborador', 'cancelado', 154.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8965', 'Diego Colaborador', 'pendente', 469.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3158', 'Elena Colaborador', 'concluido', 371.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7808', 'Fábio Colaborador', 'ativo', 178.08, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9804', 'Gisele Colaborador', 'ativo', 348.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3543', 'Hugo Colaborador', 'cancelado', 275.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3ba94bb8cf', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9256', 'Ana Valor', 'ativo', 82.56, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7722', 'Bruno Valor', 'concluido', 227.22, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6494', 'Carla Valor', 'concluido', 184.94, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7000', 'Diego Valor', 'ativo', 160.0, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8793', 'Elena Valor', 'pendente', 417.93, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1549', 'Fábio Valor', 'pendente', 345.49, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5617', 'Gisele Valor', 'pendente', 486.17, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7802', 'Hugo Valor', 'concluido', 318.02, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4297', 'Ana Centro', 'pendente', 72.97, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8336', 'Bruno Centro', 'ativo', 213.36, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6708', 'Carla Centro', 'ativo', 317.08, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2663', 'Diego Centro', 'cancelado', 136.63, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9770', 'Elena Centro', 'concluido', 57.7, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3527', 'Fábio Centro', 'cancelado', 345.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7110', 'Gisele Centro', 'concluido', 161.1, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7806', 'Hugo Centro', 'concluido', 128.06, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3ba94bb8cf');
