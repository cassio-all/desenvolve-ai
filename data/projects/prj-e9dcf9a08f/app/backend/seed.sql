-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e9dcf9a08f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9718', 'Ana Nota', 'concluido', 357.18, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5293', 'Bruno Nota', 'pendente', 122.93, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2072', 'Carla Nota', 'ativo', 150.72, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4870', 'Diego Nota', 'concluido', 68.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2816', 'Elena Nota', 'ativo', 358.16, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3039', 'Fábio Nota', 'cancelado', 420.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8558', 'Gisele Nota', 'concluido', 195.58, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5456', 'Hugo Nota', 'ativo', 54.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7112', 'Ana Colaborador', 'ativo', 451.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3490', 'Bruno Colaborador', 'concluido', 54.9, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9902', 'Carla Colaborador', 'concluido', 209.02, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1193', 'Diego Colaborador', 'pendente', 151.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6139', 'Elena Colaborador', 'cancelado', 421.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9311', 'Fábio Colaborador', 'cancelado', 93.11, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9994', 'Gisele Colaborador', 'concluido', 109.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5295', 'Hugo Colaborador', 'cancelado', 492.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e9dcf9a08f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1863', 'Ana Valor', 'cancelado', 288.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9783', 'Bruno Valor', 'cancelado', 507.83, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8351', 'Carla Valor', 'cancelado', 103.51, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3380', 'Diego Valor', 'ativo', 193.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2044', 'Elena Valor', 'ativo', 480.44, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5998', 'Fábio Valor', 'concluido', 139.98, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7020', 'Gisele Valor', 'ativo', 180.2, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9784', 'Hugo Valor', 'ativo', 457.84, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9952', 'Ana Centro', 'ativo', 209.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6568', 'Bruno Centro', 'ativo', 145.68, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4753', 'Carla Centro', 'pendente', 107.53, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1865', 'Diego Centro', 'pendente', 398.65, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6939', 'Elena Centro', 'cancelado', 449.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5744', 'Fábio Centro', 'ativo', 497.44, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8653', 'Gisele Centro', 'pendente', 166.53, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7494', 'Hugo Centro', 'concluido', 34.94, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e9dcf9a08f');
