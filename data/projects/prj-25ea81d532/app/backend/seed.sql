-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-25ea81d532
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7183', 'Ana Nota', 'cancelado', 271.83, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6354', 'Bruno Nota', 'concluido', 473.54, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4018', 'Carla Nota', 'concluido', 390.18, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8292', 'Diego Nota', 'ativo', 212.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5295', 'Elena Nota', 'cancelado', 132.95, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2131', 'Fábio Nota', 'cancelado', 501.31, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6951', 'Gisele Nota', 'cancelado', 119.51, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6293', 'Hugo Nota', 'pendente', 192.93, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-25ea81d532');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8741', 'Ana Colaborador', 'pendente', 117.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-25ea81d532', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5144', 'Bruno Colaborador', 'ativo', 231.44, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-25ea81d532', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5192', 'Carla Colaborador', 'ativo', 331.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-25ea81d532', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6930', 'Diego Colaborador', 'concluido', 319.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-25ea81d532', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6516', 'Elena Colaborador', 'ativo', 225.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-25ea81d532', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4675', 'Fábio Colaborador', 'cancelado', 206.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-25ea81d532', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6951', 'Gisele Colaborador', 'cancelado', 309.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-25ea81d532', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6412', 'Hugo Colaborador', 'ativo', 344.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-25ea81d532', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4256', 'Ana Valor', 'ativo', 352.56, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4168', 'Bruno Valor', 'ativo', 431.68, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4013', 'Carla Valor', 'pendente', 110.13, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6683', 'Diego Valor', 'cancelado', 106.83, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3466', 'Elena Valor', 'concluido', 164.66, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3725', 'Fábio Valor', 'pendente', 117.25, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5577', 'Gisele Valor', 'pendente', 275.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8930', 'Hugo Valor', 'concluido', 19.3, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-25ea81d532');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9911', 'Ana Centro', 'cancelado', 479.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2363', 'Bruno Centro', 'cancelado', 133.63, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6319', 'Carla Centro', 'cancelado', 193.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4191', 'Diego Centro', 'cancelado', 111.91, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1411', 'Elena Centro', 'cancelado', 174.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7279', 'Fábio Centro', 'cancelado', 272.79, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9224', 'Gisele Centro', 'ativo', 42.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-25ea81d532');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7124', 'Hugo Centro', 'ativo', 361.24, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-25ea81d532');
