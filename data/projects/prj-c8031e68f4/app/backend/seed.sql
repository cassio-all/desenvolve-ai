-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c8031e68f4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5956', 'Ana Nota', 'ativo', 69.56, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3416', 'Bruno Nota', 'ativo', 124.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5023', 'Carla Nota', 'cancelado', 450.23, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5049', 'Diego Nota', 'pendente', 470.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9080', 'Elena Nota', 'ativo', 150.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7513', 'Fábio Nota', 'pendente', 435.13, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9015', 'Gisele Nota', 'cancelado', 380.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3256', 'Hugo Nota', 'ativo', 402.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c8031e68f4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9164', 'Ana Colaborador', 'ativo', 451.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7273', 'Bruno Colaborador', 'pendente', 42.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5111', 'Carla Colaborador', 'cancelado', 191.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3481', 'Diego Colaborador', 'pendente', 294.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8043', 'Elena Colaborador', 'cancelado', 250.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6479', 'Fábio Colaborador', 'cancelado', 494.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2653', 'Gisele Colaborador', 'pendente', 246.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4573', 'Hugo Colaborador', 'pendente', 215.73, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c8031e68f4', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2555', 'Ana Valor', 'cancelado', 405.55, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2578', 'Bruno Valor', 'concluido', 335.78, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4850', 'Carla Valor', 'concluido', 358.5, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6716', 'Diego Valor', 'ativo', 37.16, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3851', 'Elena Valor', 'cancelado', 288.51, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1115', 'Fábio Valor', 'cancelado', 461.15, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3581', 'Gisele Valor', 'pendente', 455.81, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5885', 'Hugo Valor', 'pendente', 488.85, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c8031e68f4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1412', 'Ana Centro', 'ativo', 264.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3484', 'Bruno Centro', 'ativo', 204.84, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4750', 'Carla Centro', 'concluido', 97.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6117', 'Diego Centro', 'pendente', 221.17, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8442', 'Elena Centro', 'concluido', 174.42, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1517', 'Fábio Centro', 'pendente', 315.17, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1594', 'Gisele Centro', 'concluido', 305.94, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c8031e68f4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3534', 'Hugo Centro', 'concluido', 175.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c8031e68f4');
