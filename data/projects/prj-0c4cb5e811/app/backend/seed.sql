-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0c4cb5e811
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8492', 'Ana Nota', 'ativo', 294.92, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1547', 'Bruno Nota', 'cancelado', 295.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9813', 'Carla Nota', 'pendente', 248.13, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4929', 'Diego Nota', 'pendente', 509.29, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2278', 'Elena Nota', 'concluido', 12.78, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7523', 'Fábio Nota', 'cancelado', 505.23, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4572', 'Gisele Nota', 'ativo', 335.72, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7355', 'Hugo Nota', 'cancelado', 263.55, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0c4cb5e811');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4344', 'Ana Colaborador', 'ativo', 203.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5459', 'Bruno Colaborador', 'cancelado', 474.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4273', 'Carla Colaborador', 'pendente', 272.73, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8508', 'Diego Colaborador', 'ativo', 105.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1413', 'Elena Colaborador', 'pendente', 374.13, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4556', 'Fábio Colaborador', 'ativo', 15.56, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6655', 'Gisele Colaborador', 'cancelado', 256.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6236', 'Hugo Colaborador', 'ativo', 212.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0c4cb5e811', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5322', 'Ana Valor', 'concluido', 83.22, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7777', 'Bruno Valor', 'pendente', 87.77, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4757', 'Carla Valor', 'pendente', 47.57, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4011', 'Diego Valor', 'cancelado', 370.11, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7624', 'Elena Valor', 'ativo', 326.24, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3772', 'Fábio Valor', 'ativo', 117.72, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7732', 'Gisele Valor', 'ativo', 167.32, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8138', 'Hugo Valor', 'concluido', 181.38, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0c4cb5e811');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8616', 'Ana Centro', 'ativo', 496.16, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5751', 'Bruno Centro', 'cancelado', 247.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6574', 'Carla Centro', 'concluido', 125.74, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5852', 'Diego Centro', 'ativo', 148.52, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2210', 'Elena Centro', 'concluido', 442.1, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2151', 'Fábio Centro', 'cancelado', 221.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5291', 'Gisele Centro', 'cancelado', 52.91, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8043', 'Hugo Centro', 'cancelado', 340.43, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0c4cb5e811');
