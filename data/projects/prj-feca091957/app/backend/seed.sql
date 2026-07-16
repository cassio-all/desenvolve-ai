-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-feca091957
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7990', 'Ana Nota', 'concluido', 189.9, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7612', 'Bruno Nota', 'ativo', 276.12, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9305', 'Carla Nota', 'pendente', 323.05, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7719', 'Diego Nota', 'cancelado', 137.19, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6236', 'Elena Nota', 'ativo', 162.36, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9414', 'Fábio Nota', 'concluido', 474.14, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9248', 'Gisele Nota', 'ativo', 162.48, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7033', 'Hugo Nota', 'pendente', 230.33, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-feca091957');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6877', 'Ana Colaborador', 'pendente', 118.77, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-feca091957', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7673', 'Bruno Colaborador', 'pendente', 426.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-feca091957', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3862', 'Carla Colaborador', 'concluido', 448.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-feca091957', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5565', 'Diego Colaborador', 'pendente', 135.65, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-feca091957', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9384', 'Elena Colaborador', 'ativo', 463.84, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-feca091957', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8917', 'Fábio Colaborador', 'pendente', 189.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-feca091957', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6763', 'Gisele Colaborador', 'cancelado', 107.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-feca091957', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1848', 'Hugo Colaborador', 'ativo', 208.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-feca091957', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7766', 'Ana Valor', 'concluido', 287.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9067', 'Bruno Valor', 'cancelado', 260.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9676', 'Carla Valor', 'ativo', 496.76, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5966', 'Diego Valor', 'concluido', 49.66, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2065', 'Elena Valor', 'pendente', 380.65, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1865', 'Fábio Valor', 'pendente', 308.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4348', 'Gisele Valor', 'ativo', 283.48, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1034', 'Hugo Valor', 'concluido', 220.34, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-feca091957');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1240', 'Ana Centro', 'ativo', 22.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3535', 'Bruno Centro', 'cancelado', 155.35, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1279', 'Carla Centro', 'cancelado', 112.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8221', 'Diego Centro', 'pendente', 442.21, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8739', 'Elena Centro', 'cancelado', 327.39, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1058', 'Fábio Centro', 'concluido', 250.58, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9772', 'Gisele Centro', 'ativo', 227.72, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-feca091957');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2094', 'Hugo Centro', 'concluido', 360.94, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-feca091957');
