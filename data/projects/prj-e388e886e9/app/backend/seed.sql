-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e388e886e9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4777', 'Ana Nota', 'pendente', 377.77, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2089', 'Bruno Nota', 'pendente', 160.89, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6135', 'Carla Nota', 'cancelado', 321.35, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9925', 'Diego Nota', 'pendente', 379.25, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3395', 'Elena Nota', 'cancelado', 133.95, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1894', 'Fábio Nota', 'concluido', 378.94, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9536', 'Gisele Nota', 'ativo', 135.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3518', 'Hugo Nota', 'concluido', 375.18, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e388e886e9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2427', 'Ana Colaborador', 'cancelado', 424.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e388e886e9', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7889', 'Bruno Colaborador', 'pendente', 388.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e388e886e9', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6842', 'Carla Colaborador', 'concluido', 78.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e388e886e9', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5515', 'Diego Colaborador', 'cancelado', 125.15, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e388e886e9', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9093', 'Elena Colaborador', 'pendente', 290.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e388e886e9', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5503', 'Fábio Colaborador', 'cancelado', 395.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e388e886e9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7350', 'Gisele Colaborador', 'concluido', 83.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e388e886e9', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9354', 'Hugo Colaborador', 'concluido', 343.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e388e886e9', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3115', 'Ana Valor', 'cancelado', 391.15, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7521', 'Bruno Valor', 'pendente', 215.21, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3348', 'Carla Valor', 'ativo', 233.48, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7212', 'Diego Valor', 'ativo', 182.12, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7304', 'Elena Valor', 'ativo', 93.04, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6536', 'Fábio Valor', 'ativo', 85.36, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9977', 'Gisele Valor', 'pendente', 509.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4945', 'Hugo Valor', 'pendente', 179.45, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e388e886e9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1512', 'Ana Centro', 'ativo', 105.12, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6255', 'Bruno Centro', 'cancelado', 492.55, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7197', 'Carla Centro', 'pendente', 281.97, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4793', 'Diego Centro', 'pendente', 167.93, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5560', 'Elena Centro', 'ativo', 505.6, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6578', 'Fábio Centro', 'concluido', 205.78, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6360', 'Gisele Centro', 'ativo', 463.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e388e886e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9075', 'Hugo Centro', 'cancelado', 400.75, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e388e886e9');
