-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a6a9cae516
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7705', 'Ana Nota', 'pendente', 247.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1916', 'Bruno Nota', 'ativo', 269.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9802', 'Carla Nota', 'concluido', 298.02, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7259', 'Diego Nota', 'cancelado', 372.59, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7707', 'Elena Nota', 'cancelado', 77.07, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5868', 'Fábio Nota', 'ativo', 108.68, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7194', 'Gisele Nota', 'concluido', 271.94, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2475', 'Hugo Nota', 'cancelado', 24.75, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a6a9cae516');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6308', 'Ana Colaborador', 'ativo', 83.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8420', 'Bruno Colaborador', 'ativo', 414.2, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4185', 'Carla Colaborador', 'pendente', 401.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9965', 'Diego Colaborador', 'pendente', 89.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5890', 'Elena Colaborador', 'concluido', 438.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2120', 'Fábio Colaborador', 'ativo', 281.2, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7953', 'Gisele Colaborador', 'pendente', 469.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5243', 'Hugo Colaborador', 'cancelado', 82.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a6a9cae516', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1036', 'Ana Valor', 'ativo', 310.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9022', 'Bruno Valor', 'concluido', 400.22, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7647', 'Carla Valor', 'cancelado', 166.47, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3123', 'Diego Valor', 'cancelado', 391.23, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1052', 'Elena Valor', 'ativo', 180.52, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1588', 'Fábio Valor', 'ativo', 455.88, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6815', 'Gisele Valor', 'cancelado', 398.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1939', 'Hugo Valor', 'cancelado', 159.39, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a6a9cae516');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8118', 'Ana Centro', 'concluido', 41.18, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5327', 'Bruno Centro', 'cancelado', 363.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6502', 'Carla Centro', 'concluido', 45.02, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5303', 'Diego Centro', 'cancelado', 223.03, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9054', 'Elena Centro', 'concluido', 470.54, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3709', 'Fábio Centro', 'pendente', 467.09, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1504', 'Gisele Centro', 'ativo', 285.04, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a6a9cae516');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9425', 'Hugo Centro', 'pendente', 454.25, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a6a9cae516');
