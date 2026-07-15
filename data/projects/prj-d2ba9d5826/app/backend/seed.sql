-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d2ba9d5826
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6678', 'Ana Nota', 'concluido', 426.78, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8349', 'Bruno Nota', 'pendente', 463.49, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5195', 'Carla Nota', 'cancelado', 221.95, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4549', 'Diego Nota', 'pendente', 235.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8833', 'Elena Nota', 'pendente', 418.33, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8733', 'Fábio Nota', 'pendente', 387.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2639', 'Gisele Nota', 'cancelado', 326.39, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9601', 'Hugo Nota', 'pendente', 186.01, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d2ba9d5826');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7204', 'Ana Colaborador', 'ativo', 212.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9995', 'Bruno Colaborador', 'cancelado', 419.95, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4241', 'Carla Colaborador', 'pendente', 332.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1751', 'Diego Colaborador', 'cancelado', 307.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2867', 'Elena Colaborador', 'cancelado', 438.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3448', 'Fábio Colaborador', 'ativo', 204.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7630', 'Gisele Colaborador', 'concluido', 156.3, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9331', 'Hugo Colaborador', 'cancelado', 163.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d2ba9d5826', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9998', 'Ana Valor', 'concluido', 429.98, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5032', 'Bruno Valor', 'ativo', 220.32, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9794', 'Carla Valor', 'concluido', 317.94, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5720', 'Diego Valor', 'ativo', 337.2, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7706', 'Elena Valor', 'concluido', 397.06, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2971', 'Fábio Valor', 'cancelado', 239.71, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6312', 'Gisele Valor', 'ativo', 253.12, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5355', 'Hugo Valor', 'cancelado', 313.55, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d2ba9d5826');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3605', 'Ana Centro', 'pendente', 266.05, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8011', 'Bruno Centro', 'cancelado', 360.11, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1313', 'Carla Centro', 'pendente', 423.13, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2134', 'Diego Centro', 'concluido', 351.34, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8773', 'Elena Centro', 'pendente', 267.73, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1544', 'Fábio Centro', 'ativo', 115.44, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4297', 'Gisele Centro', 'pendente', 252.97, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7668', 'Hugo Centro', 'ativo', 366.68, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d2ba9d5826');
