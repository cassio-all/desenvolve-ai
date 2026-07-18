-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-66d0326281
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9110', 'Ana Nota', 'concluido', 241.1, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2283', 'Bruno Nota', 'cancelado', 142.83, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9589', 'Carla Nota', 'pendente', 505.89, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9763', 'Diego Nota', 'cancelado', 197.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6627', 'Elena Nota', 'cancelado', 336.27, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2981', 'Fábio Nota', 'pendente', 389.81, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6184', 'Gisele Nota', 'ativo', 361.84, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8660', 'Hugo Nota', 'ativo', 56.6, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-66d0326281');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8276', 'Ana Colaborador', 'ativo', 92.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-66d0326281', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2520', 'Bruno Colaborador', 'ativo', 175.2, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-66d0326281', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1930', 'Carla Colaborador', 'concluido', 89.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-66d0326281', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2142', 'Diego Colaborador', 'concluido', 461.42, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-66d0326281', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5913', 'Elena Colaborador', 'pendente', 219.13, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-66d0326281', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3485', 'Fábio Colaborador', 'pendente', 394.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-66d0326281', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7091', 'Gisele Colaborador', 'cancelado', 330.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-66d0326281', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9534', 'Hugo Colaborador', 'concluido', 345.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-66d0326281', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8164', 'Ana Valor', 'ativo', 31.64, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5214', 'Bruno Valor', 'concluido', 332.14, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4726', 'Carla Valor', 'concluido', 327.26, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1322', 'Diego Valor', 'concluido', 473.22, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2439', 'Elena Valor', 'cancelado', 414.39, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9779', 'Fábio Valor', 'cancelado', 347.79, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7043', 'Gisele Valor', 'cancelado', 400.43, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4139', 'Hugo Valor', 'cancelado', 161.39, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-66d0326281');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6459', 'Ana Centro', 'cancelado', 14.59, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2802', 'Bruno Centro', 'concluido', 448.02, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9861', 'Carla Centro', 'pendente', 118.61, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2756', 'Diego Centro', 'ativo', 497.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9333', 'Elena Centro', 'pendente', 283.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4393', 'Fábio Centro', 'pendente', 113.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5983', 'Gisele Centro', 'cancelado', 479.83, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-66d0326281');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2445', 'Hugo Centro', 'pendente', 184.45, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-66d0326281');
