-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-35886b731d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6811', 'Ana Nota', 'cancelado', 348.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6826', 'Bruno Nota', 'concluido', 498.26, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9943', 'Carla Nota', 'cancelado', 249.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3049', 'Diego Nota', 'pendente', 440.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8937', 'Elena Nota', 'pendente', 99.37, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3413', 'Fábio Nota', 'pendente', 314.13, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7264', 'Gisele Nota', 'ativo', 52.64, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2851', 'Hugo Nota', 'cancelado', 48.51, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-35886b731d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1069', 'Ana Colaborador', 'pendente', 490.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-35886b731d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4107', 'Bruno Colaborador', 'cancelado', 321.07, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-35886b731d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7915', 'Carla Colaborador', 'cancelado', 249.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-35886b731d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8487', 'Diego Colaborador', 'cancelado', 334.87, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-35886b731d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8508', 'Elena Colaborador', 'ativo', 255.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-35886b731d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2675', 'Fábio Colaborador', 'cancelado', 136.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-35886b731d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4827', 'Gisele Colaborador', 'cancelado', 168.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-35886b731d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7605', 'Hugo Colaborador', 'pendente', 306.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-35886b731d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2130', 'Ana Valor', 'concluido', 151.3, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8729', 'Bruno Valor', 'pendente', 37.29, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5476', 'Carla Valor', 'ativo', 144.76, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7845', 'Diego Valor', 'pendente', 28.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4698', 'Elena Valor', 'concluido', 326.98, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8912', 'Fábio Valor', 'ativo', 19.12, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5771', 'Gisele Valor', 'cancelado', 377.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1145', 'Hugo Valor', 'pendente', 241.45, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-35886b731d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9075', 'Ana Centro', 'cancelado', 170.75, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3115', 'Bruno Centro', 'cancelado', 81.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6149', 'Carla Centro', 'pendente', 41.49, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1538', 'Diego Centro', 'concluido', 465.38, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6073', 'Elena Centro', 'pendente', 200.73, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7228', 'Fábio Centro', 'ativo', 272.28, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7197', 'Gisele Centro', 'pendente', 71.97, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-35886b731d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6246', 'Hugo Centro', 'concluido', 162.46, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-35886b731d');
