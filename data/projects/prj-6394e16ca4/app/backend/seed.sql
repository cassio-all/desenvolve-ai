-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6394e16ca4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8265', 'Ana Nota', 'pendente', 282.65, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9519', 'Bruno Nota', 'cancelado', 235.19, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6037', 'Carla Nota', 'pendente', 400.37, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7800', 'Diego Nota', 'ativo', 108.0, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6410', 'Elena Nota', 'concluido', 24.1, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3331', 'Fábio Nota', 'cancelado', 483.31, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7938', 'Gisele Nota', 'concluido', 209.38, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5270', 'Hugo Nota', 'concluido', 212.7, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6394e16ca4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5838', 'Ana Colaborador', 'concluido', 238.38, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9759', 'Bruno Colaborador', 'cancelado', 477.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4142', 'Carla Colaborador', 'concluido', 171.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9268', 'Diego Colaborador', 'ativo', 52.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9198', 'Elena Colaborador', 'concluido', 161.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6136', 'Fábio Colaborador', 'ativo', 381.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5303', 'Gisele Colaborador', 'cancelado', 453.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4699', 'Hugo Colaborador', 'cancelado', 246.99, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6394e16ca4', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8454', 'Ana Valor', 'concluido', 14.54, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6469', 'Bruno Valor', 'pendente', 354.69, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8334', 'Carla Valor', 'concluido', 493.34, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6640', 'Diego Valor', 'ativo', 96.4, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9466', 'Elena Valor', 'concluido', 144.66, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2811', 'Fábio Valor', 'cancelado', 28.11, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2873', 'Gisele Valor', 'pendente', 198.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3097', 'Hugo Valor', 'pendente', 250.97, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6394e16ca4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1132', 'Ana Centro', 'ativo', 111.32, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7546', 'Bruno Centro', 'concluido', 35.46, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7832', 'Carla Centro', 'ativo', 318.32, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6176', 'Diego Centro', 'ativo', 281.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4023', 'Elena Centro', 'cancelado', 450.23, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5172', 'Fábio Centro', 'ativo', 141.72, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6915', 'Gisele Centro', 'cancelado', 239.15, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6394e16ca4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1998', 'Hugo Centro', 'concluido', 319.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6394e16ca4');
