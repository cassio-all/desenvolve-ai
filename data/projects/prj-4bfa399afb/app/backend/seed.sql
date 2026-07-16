-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4bfa399afb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4107', 'Ana Nota', 'cancelado', 361.07, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9794', 'Bruno Nota', 'concluido', 247.94, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5851', 'Carla Nota', 'cancelado', 58.51, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7195', 'Diego Nota', 'cancelado', 181.95, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7443', 'Elena Nota', 'cancelado', 424.43, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5118', 'Fábio Nota', 'concluido', 201.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2164', 'Gisele Nota', 'ativo', 261.64, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7831', 'Hugo Nota', 'cancelado', 328.31, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4bfa399afb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6735', 'Ana Colaborador', 'cancelado', 447.35, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4731', 'Bruno Colaborador', 'cancelado', 317.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9336', 'Carla Colaborador', 'ativo', 83.36, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7660', 'Diego Colaborador', 'ativo', 416.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8433', 'Elena Colaborador', 'pendente', 234.33, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3079', 'Fábio Colaborador', 'cancelado', 40.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6141', 'Gisele Colaborador', 'pendente', 411.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2163', 'Hugo Colaborador', 'cancelado', 181.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4bfa399afb', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2912', 'Ana Valor', 'ativo', 59.12, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5557', 'Bruno Valor', 'pendente', 485.57, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7079', 'Carla Valor', 'cancelado', 420.79, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7063', 'Diego Valor', 'cancelado', 330.63, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5839', 'Elena Valor', 'cancelado', 478.39, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7587', 'Fábio Valor', 'cancelado', 365.87, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6732', 'Gisele Valor', 'ativo', 437.32, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4189', 'Hugo Valor', 'pendente', 241.89, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4bfa399afb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4358', 'Ana Centro', 'concluido', 383.58, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7071', 'Bruno Centro', 'cancelado', 60.71, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5970', 'Carla Centro', 'concluido', 369.7, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3583', 'Diego Centro', 'cancelado', 355.83, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8577', 'Elena Centro', 'pendente', 325.77, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2916', 'Fábio Centro', 'ativo', 109.16, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8167', 'Gisele Centro', 'cancelado', 111.67, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4bfa399afb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6342', 'Hugo Centro', 'concluido', 323.42, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4bfa399afb');
