-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e04f4368a7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8284', 'Ana Nota', 'ativo', 212.84, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8500', 'Bruno Nota', 'ativo', 365.0, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6772', 'Carla Nota', 'ativo', 197.72, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3556', 'Diego Nota', 'ativo', 35.56, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3964', 'Elena Nota', 'ativo', 19.64, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1960', 'Fábio Nota', 'ativo', 339.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3329', 'Gisele Nota', 'pendente', 423.29, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9945', 'Hugo Nota', 'pendente', 479.45, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e04f4368a7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7073', 'Ana Colaborador', 'pendente', 50.73, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9132', 'Bruno Colaborador', 'ativo', 381.32, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2137', 'Carla Colaborador', 'pendente', 181.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2962', 'Diego Colaborador', 'concluido', 229.62, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9153', 'Elena Colaborador', 'pendente', 21.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2952', 'Fábio Colaborador', 'ativo', 439.52, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9635', 'Gisele Colaborador', 'cancelado', 406.35, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6275', 'Hugo Colaborador', 'cancelado', 442.75, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e04f4368a7', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9366', 'Ana Valor', 'concluido', 463.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1579', 'Bruno Valor', 'cancelado', 505.79, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2644', 'Carla Valor', 'ativo', 406.44, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2792', 'Diego Valor', 'ativo', 167.92, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2847', 'Elena Valor', 'cancelado', 128.47, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8409', 'Fábio Valor', 'pendente', 374.09, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5632', 'Gisele Valor', 'ativo', 236.32, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4264', 'Hugo Valor', 'ativo', 92.64, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e04f4368a7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5723', 'Ana Centro', 'cancelado', 507.23, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1385', 'Bruno Centro', 'pendente', 393.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3723', 'Carla Centro', 'cancelado', 407.23, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1072', 'Diego Centro', 'ativo', 310.72, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3687', 'Elena Centro', 'cancelado', 246.87, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1094', 'Fábio Centro', 'concluido', 460.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5055', 'Gisele Centro', 'cancelado', 60.55, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e04f4368a7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5392', 'Hugo Centro', 'ativo', 243.92, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e04f4368a7');
