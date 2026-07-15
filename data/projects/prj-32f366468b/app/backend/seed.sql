-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-32f366468b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2027', 'Ana Nota', 'cancelado', 390.27, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2552', 'Bruno Nota', 'ativo', 165.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7383', 'Carla Nota', 'cancelado', 383.83, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9369', 'Diego Nota', 'pendente', 63.69, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2604', 'Elena Nota', 'ativo', 86.04, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6305', 'Fábio Nota', 'pendente', 493.05, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8973', 'Gisele Nota', 'pendente', 379.73, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2845', 'Hugo Nota', 'pendente', 128.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-32f366468b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8005', 'Ana Colaborador', 'pendente', 260.05, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-32f366468b', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4547', 'Bruno Colaborador', 'cancelado', 135.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-32f366468b', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7062', 'Carla Colaborador', 'concluido', 40.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-32f366468b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5851', 'Diego Colaborador', 'cancelado', 78.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-32f366468b', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4475', 'Elena Colaborador', 'cancelado', 384.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-32f366468b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6868', 'Fábio Colaborador', 'ativo', 88.68, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-32f366468b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9191', 'Gisele Colaborador', 'cancelado', 151.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-32f366468b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7165', 'Hugo Colaborador', 'pendente', 151.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-32f366468b', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4633', 'Ana Valor', 'pendente', 56.33, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1326', 'Bruno Valor', 'concluido', 503.26, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9156', 'Carla Valor', 'ativo', 41.56, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5220', 'Diego Valor', 'ativo', 182.2, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6980', 'Elena Valor', 'ativo', 119.8, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2720', 'Fábio Valor', 'ativo', 377.2, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6170', 'Gisele Valor', 'concluido', 311.7, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7805', 'Hugo Valor', 'pendente', 428.05, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-32f366468b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2703', 'Ana Centro', 'cancelado', 237.03, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7480', 'Bruno Centro', 'ativo', 414.8, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9023', 'Carla Centro', 'cancelado', 420.23, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6583', 'Diego Centro', 'cancelado', 75.83, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8695', 'Elena Centro', 'cancelado', 186.95, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2149', 'Fábio Centro', 'pendente', 51.49, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7083', 'Gisele Centro', 'cancelado', 220.83, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-32f366468b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3797', 'Hugo Centro', 'pendente', 287.97, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-32f366468b');
