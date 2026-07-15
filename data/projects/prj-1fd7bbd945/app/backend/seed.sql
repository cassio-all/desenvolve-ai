-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1fd7bbd945
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9303', 'Ana Nota', 'cancelado', 143.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6242', 'Bruno Nota', 'concluido', 482.42, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1528', 'Carla Nota', 'ativo', 495.28, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2321', 'Diego Nota', 'pendente', 203.21, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2203', 'Elena Nota', 'cancelado', 412.03, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5782', 'Fábio Nota', 'concluido', 257.82, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6679', 'Gisele Nota', 'cancelado', 246.79, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3300', 'Hugo Nota', 'ativo', 503.0, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1fd7bbd945');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6555', 'Ana Colaborador', 'cancelado', 295.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4226', 'Bruno Colaborador', 'concluido', 182.26, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1450', 'Carla Colaborador', 'concluido', 394.5, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7022', 'Diego Colaborador', 'concluido', 90.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1006', 'Elena Colaborador', 'concluido', 310.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5384', 'Fábio Colaborador', 'ativo', 323.84, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3355', 'Gisele Colaborador', 'cancelado', 173.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2841', 'Hugo Colaborador', 'pendente', 468.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1fd7bbd945', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6736', 'Ana Valor', 'ativo', 337.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6366', 'Bruno Valor', 'concluido', 103.66, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9803', 'Carla Valor', 'cancelado', 148.03, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8082', 'Diego Valor', 'concluido', 470.82, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9966', 'Elena Valor', 'concluido', 149.66, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2135', 'Fábio Valor', 'cancelado', 241.35, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8488', 'Gisele Valor', 'ativo', 104.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2353', 'Hugo Valor', 'pendente', 103.53, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1fd7bbd945');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1722', 'Ana Centro', 'concluido', 457.22, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8576', 'Bruno Centro', 'ativo', 95.76, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2534', 'Carla Centro', 'concluido', 365.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5307', 'Diego Centro', 'cancelado', 183.07, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2787', 'Elena Centro', 'cancelado', 127.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6046', 'Fábio Centro', 'concluido', 450.46, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5155', 'Gisele Centro', 'cancelado', 351.55, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3926', 'Hugo Centro', 'concluido', 459.26, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1fd7bbd945');
