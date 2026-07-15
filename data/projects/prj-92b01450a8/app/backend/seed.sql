-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-92b01450a8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5569', 'Ana Nota', 'pendente', 125.69, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3222', 'Bruno Nota', 'concluido', 122.22, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3822', 'Carla Nota', 'concluido', 268.22, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2286', 'Diego Nota', 'concluido', 52.86, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2063', 'Elena Nota', 'cancelado', 190.63, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4250', 'Fábio Nota', 'concluido', 462.5, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8243', 'Gisele Nota', 'cancelado', 382.43, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7528', 'Hugo Nota', 'ativo', 95.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-92b01450a8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9813', 'Ana Colaborador', 'pendente', 158.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-92b01450a8', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3911', 'Bruno Colaborador', 'cancelado', 169.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-92b01450a8', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8964', 'Carla Colaborador', 'ativo', 469.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-92b01450a8', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6879', 'Diego Colaborador', 'cancelado', 258.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-92b01450a8', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9201', 'Elena Colaborador', 'pendente', 372.01, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-92b01450a8', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8721', 'Fábio Colaborador', 'pendente', 287.21, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-92b01450a8', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9831', 'Gisele Colaborador', 'cancelado', 38.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-92b01450a8', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2728', 'Hugo Colaborador', 'ativo', 27.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-92b01450a8', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8225', 'Ana Valor', 'pendente', 262.25, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3426', 'Bruno Valor', 'concluido', 484.26, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4187', 'Carla Valor', 'cancelado', 141.87, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6413', 'Diego Valor', 'pendente', 14.13, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5277', 'Elena Valor', 'pendente', 462.77, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6436', 'Fábio Valor', 'ativo', 174.36, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3647', 'Gisele Valor', 'cancelado', 136.47, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7374', 'Hugo Valor', 'concluido', 263.74, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-92b01450a8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7069', 'Ana Centro', 'pendente', 470.69, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5628', 'Bruno Centro', 'ativo', 396.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5116', 'Carla Centro', 'ativo', 131.16, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1114', 'Diego Centro', 'concluido', 361.14, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4567', 'Elena Centro', 'cancelado', 365.67, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7426', 'Fábio Centro', 'concluido', 184.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6888', 'Gisele Centro', 'ativo', 198.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-92b01450a8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7358', 'Hugo Centro', 'concluido', 273.58, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-92b01450a8');
