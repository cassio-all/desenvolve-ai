-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-443ba3acbb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8602', 'Ana Nota', 'concluido', 216.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7107', 'Bruno Nota', 'cancelado', 461.07, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3718', 'Carla Nota', 'concluido', 187.18, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7943', 'Diego Nota', 'cancelado', 139.43, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8427', 'Elena Nota', 'cancelado', 474.27, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6401', 'Fábio Nota', 'pendente', 84.01, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1849', 'Gisele Nota', 'pendente', 138.49, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7088', 'Hugo Nota', 'ativo', 20.88, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-443ba3acbb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8441', 'Ana Colaborador', 'pendente', 424.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7505', 'Bruno Colaborador', 'pendente', 305.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1367', 'Carla Colaborador', 'cancelado', 463.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9141', 'Diego Colaborador', 'pendente', 171.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7987', 'Elena Colaborador', 'cancelado', 219.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6597', 'Fábio Colaborador', 'pendente', 355.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6625', 'Gisele Colaborador', 'pendente', 376.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5581', 'Hugo Colaborador', 'pendente', 135.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-443ba3acbb', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9278', 'Ana Valor', 'concluido', 312.78, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5699', 'Bruno Valor', 'cancelado', 196.99, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7640', 'Carla Valor', 'ativo', 196.4, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8899', 'Diego Valor', 'cancelado', 318.99, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3505', 'Elena Valor', 'pendente', 45.05, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6563', 'Fábio Valor', 'cancelado', 255.63, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9634', 'Gisele Valor', 'concluido', 76.34, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4093', 'Hugo Valor', 'pendente', 270.93, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-443ba3acbb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9830', 'Ana Centro', 'concluido', 248.3, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3282', 'Bruno Centro', 'concluido', 422.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9917', 'Carla Centro', 'pendente', 189.17, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7042', 'Diego Centro', 'concluido', 240.42, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1796', 'Elena Centro', 'ativo', 377.96, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5678', 'Fábio Centro', 'concluido', 76.78, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7588', 'Gisele Centro', 'ativo', 55.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-443ba3acbb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9746', 'Hugo Centro', 'concluido', 227.46, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-443ba3acbb');
