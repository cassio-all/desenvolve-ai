-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d9fc8c1096
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3939', 'Ana Nota', 'cancelado', 449.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5638', 'Bruno Nota', 'concluido', 446.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1659', 'Carla Nota', 'cancelado', 146.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8441', 'Diego Nota', 'pendente', 84.41, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4730', 'Elena Nota', 'concluido', 417.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8035', 'Fábio Nota', 'cancelado', 250.35, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2878', 'Gisele Nota', 'concluido', 208.78, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9039', 'Hugo Nota', 'cancelado', 350.39, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d9fc8c1096');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1571', 'Ana Colaborador', 'cancelado', 35.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7920', 'Bruno Colaborador', 'ativo', 429.2, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8677', 'Carla Colaborador', 'pendente', 96.77, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5674', 'Diego Colaborador', 'concluido', 276.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8415', 'Elena Colaborador', 'cancelado', 364.15, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1622', 'Fábio Colaborador', 'concluido', 76.22, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3836', 'Gisele Colaborador', 'ativo', 198.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6324', 'Hugo Colaborador', 'ativo', 213.24, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d9fc8c1096', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5876', 'Ana Valor', 'ativo', 368.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5507', 'Bruno Valor', 'cancelado', 495.07, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4617', 'Carla Valor', 'pendente', 216.17, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2090', 'Diego Valor', 'concluido', 130.9, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1119', 'Elena Valor', 'cancelado', 141.19, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1981', 'Fábio Valor', 'pendente', 19.81, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2718', 'Gisele Valor', 'concluido', 387.18, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5523', 'Hugo Valor', 'cancelado', 185.23, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d9fc8c1096');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1927', 'Ana Centro', 'cancelado', 489.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2132', 'Bruno Centro', 'ativo', 291.32, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7998', 'Carla Centro', 'concluido', 69.98, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1709', 'Diego Centro', 'pendente', 337.09, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2067', 'Elena Centro', 'cancelado', 440.67, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7166', 'Fábio Centro', 'concluido', 401.66, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2125', 'Gisele Centro', 'pendente', 191.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1396', 'Hugo Centro', 'ativo', 313.96, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d9fc8c1096');
