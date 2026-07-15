-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dd11ec9164
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6428', 'Ana Nota', 'ativo', 474.28, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7811', 'Bruno Nota', 'cancelado', 208.11, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9670', 'Carla Nota', 'concluido', 416.7, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8153', 'Diego Nota', 'pendente', 41.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4848', 'Elena Nota', 'ativo', 258.48, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7342', 'Fábio Nota', 'concluido', 123.42, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5981', 'Gisele Nota', 'pendente', 229.81, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8087', 'Hugo Nota', 'cancelado', 250.87, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dd11ec9164');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3309', 'Ana Colaborador', 'pendente', 193.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9106', 'Bruno Colaborador', 'concluido', 381.06, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6434', 'Carla Colaborador', 'concluido', 44.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6071', 'Diego Colaborador', 'cancelado', 60.71, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2651', 'Elena Colaborador', 'cancelado', 96.51, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6085', 'Fábio Colaborador', 'pendente', 150.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4918', 'Gisele Colaborador', 'concluido', 139.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5992', 'Hugo Colaborador', 'ativo', 249.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dd11ec9164', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5481', 'Ana Valor', 'pendente', 184.81, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3075', 'Bruno Valor', 'cancelado', 480.75, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2157', 'Carla Valor', 'pendente', 121.57, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4777', 'Diego Valor', 'pendente', 217.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3525', 'Elena Valor', 'pendente', 165.25, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9475', 'Fábio Valor', 'cancelado', 474.75, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9499', 'Gisele Valor', 'cancelado', 374.99, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1425', 'Hugo Valor', 'pendente', 194.25, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dd11ec9164');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1406', 'Ana Centro', 'concluido', 404.06, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8610', 'Bruno Centro', 'concluido', 276.1, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9125', 'Carla Centro', 'pendente', 291.25, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2533', 'Diego Centro', 'pendente', 465.33, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1429', 'Elena Centro', 'pendente', 64.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3008', 'Fábio Centro', 'ativo', 80.08, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3515', 'Gisele Centro', 'cancelado', 455.15, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dd11ec9164');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2075', 'Hugo Centro', 'cancelado', 490.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dd11ec9164');
