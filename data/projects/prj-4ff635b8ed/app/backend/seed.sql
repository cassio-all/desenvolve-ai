-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4ff635b8ed
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4658', 'Ana Nota', 'concluido', 326.58, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1297', 'Bruno Nota', 'pendente', 342.97, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1124', 'Carla Nota', 'ativo', 51.24, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5583', 'Diego Nota', 'cancelado', 95.83, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3187', 'Elena Nota', 'cancelado', 21.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4545', 'Fábio Nota', 'pendente', 195.45, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7006', 'Gisele Nota', 'concluido', 130.06, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5422', 'Hugo Nota', 'concluido', 204.22, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4ff635b8ed');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5087', 'Ana Colaborador', 'cancelado', 180.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9090', 'Bruno Colaborador', 'concluido', 420.9, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6244', 'Carla Colaborador', 'ativo', 392.44, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3022', 'Diego Colaborador', 'concluido', 70.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9098', 'Elena Colaborador', 'concluido', 180.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3189', 'Fábio Colaborador', 'pendente', 301.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5752', 'Gisele Colaborador', 'ativo', 497.52, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6445', 'Hugo Colaborador', 'pendente', 444.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4ff635b8ed', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3729', 'Ana Valor', 'pendente', 67.29, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7157', 'Bruno Valor', 'pendente', 481.57, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6092', 'Carla Valor', 'ativo', 10.92, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1163', 'Diego Valor', 'cancelado', 281.63, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9281', 'Elena Valor', 'pendente', 392.81, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3046', 'Fábio Valor', 'concluido', 40.46, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7095', 'Gisele Valor', 'cancelado', 310.95, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7465', 'Hugo Valor', 'pendente', 224.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4ff635b8ed');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2460', 'Ana Centro', 'ativo', 104.6, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5401', 'Bruno Centro', 'pendente', 284.01, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9389', 'Carla Centro', 'pendente', 63.89, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7513', 'Diego Centro', 'pendente', 275.13, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9386', 'Elena Centro', 'concluido', 233.86, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9656', 'Fábio Centro', 'ativo', 76.56, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7268', 'Gisele Centro', 'ativo', 482.68, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2770', 'Hugo Centro', 'concluido', 187.7, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4ff635b8ed');
