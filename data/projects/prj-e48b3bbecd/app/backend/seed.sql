-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e48b3bbecd
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2998', 'Ana Nota', 'concluido', 29.98, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1712', 'Bruno Nota', 'ativo', 217.12, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6706', 'Carla Nota', 'concluido', 507.06, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5628', 'Diego Nota', 'ativo', 176.28, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2339', 'Elena Nota', 'cancelado', 353.39, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3810', 'Fábio Nota', 'concluido', 138.1, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5916', 'Gisele Nota', 'ativo', 489.16, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3234', 'Hugo Nota', 'concluido', 342.34, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e48b3bbecd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5750', 'Ana Colaborador', 'concluido', 67.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6023', 'Bruno Colaborador', 'cancelado', 180.23, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7411', 'Carla Colaborador', 'cancelado', 444.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6428', 'Diego Colaborador', 'ativo', 104.28, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3240', 'Elena Colaborador', 'ativo', 112.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3647', 'Fábio Colaborador', 'cancelado', 506.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3205', 'Gisele Colaborador', 'pendente', 42.05, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5601', 'Hugo Colaborador', 'pendente', 406.01, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e48b3bbecd', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3445', 'Ana Valor', 'pendente', 404.45, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7888', 'Bruno Valor', 'ativo', 278.88, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7667', 'Carla Valor', 'cancelado', 286.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8787', 'Diego Valor', 'cancelado', 77.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1630', 'Elena Valor', 'concluido', 236.3, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5950', 'Fábio Valor', 'concluido', 509.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1702', 'Gisele Valor', 'concluido', 87.02, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7765', 'Hugo Valor', 'pendente', 457.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e48b3bbecd');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6699', 'Ana Centro', 'cancelado', 296.99, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7034', 'Bruno Centro', 'concluido', 470.34, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5251', 'Carla Centro', 'cancelado', 372.51, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6339', 'Diego Centro', 'cancelado', 353.39, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8405', 'Elena Centro', 'pendente', 304.05, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2927', 'Fábio Centro', 'cancelado', 259.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6869', 'Gisele Centro', 'pendente', 358.69, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8919', 'Hugo Centro', 'cancelado', 19.19, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e48b3bbecd');
