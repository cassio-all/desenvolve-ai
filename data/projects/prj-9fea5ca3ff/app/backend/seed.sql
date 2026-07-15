-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9fea5ca3ff
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5793', 'Ana Nota', 'pendente', 217.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2349', 'Bruno Nota', 'pendente', 403.49, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5053', 'Carla Nota', 'pendente', 250.53, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6773', 'Diego Nota', 'pendente', 277.73, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1941', 'Elena Nota', 'pendente', 139.41, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9017', 'Fábio Nota', 'pendente', 170.17, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9531', 'Gisele Nota', 'cancelado', 365.31, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2494', 'Hugo Nota', 'concluido', 304.94, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8365', 'Ana Colaborador', 'pendente', 463.65, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8502', 'Bruno Colaborador', 'concluido', 115.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7569', 'Carla Colaborador', 'pendente', 365.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2008', 'Diego Colaborador', 'ativo', 280.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4297', 'Elena Colaborador', 'pendente', 322.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3377', 'Fábio Colaborador', 'pendente', 293.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2219', 'Gisele Colaborador', 'cancelado', 382.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2052', 'Hugo Colaborador', 'ativo', 210.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9fea5ca3ff', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3041', 'Ana Valor', 'pendente', 210.41, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8085', 'Bruno Valor', 'pendente', 200.85, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5067', 'Carla Valor', 'cancelado', 130.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2682', 'Diego Valor', 'concluido', 256.82, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4711', 'Elena Valor', 'cancelado', 427.11, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6362', 'Fábio Valor', 'concluido', 313.62, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2693', 'Gisele Valor', 'pendente', 76.93, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1260', 'Hugo Valor', 'ativo', 12.6, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4865', 'Ana Centro', 'pendente', 38.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8949', 'Bruno Centro', 'pendente', 459.49, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2623', 'Carla Centro', 'cancelado', 336.23, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1229', 'Diego Centro', 'pendente', 52.29, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9395', 'Elena Centro', 'cancelado', 443.95, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2500', 'Fábio Centro', 'ativo', 395.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7202', 'Gisele Centro', 'concluido', 462.02, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6336', 'Hugo Centro', 'ativo', 503.36, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9fea5ca3ff');
