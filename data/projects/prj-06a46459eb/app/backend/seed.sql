-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-06a46459eb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8690', 'Ana Nota', 'concluido', 486.9, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7652', 'Bruno Nota', 'ativo', 416.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6229', 'Carla Nota', 'pendente', 292.29, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6166', 'Diego Nota', 'concluido', 51.66, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9922', 'Elena Nota', 'concluido', 159.22, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5695', 'Fábio Nota', 'cancelado', 256.95, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1819', 'Gisele Nota', 'cancelado', 478.19, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4630', 'Hugo Nota', 'concluido', 466.3, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-06a46459eb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6869', 'Ana Colaborador', 'pendente', 308.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-06a46459eb', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4560', 'Bruno Colaborador', 'ativo', 385.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-06a46459eb', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3198', 'Carla Colaborador', 'concluido', 51.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-06a46459eb', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3331', 'Diego Colaborador', 'cancelado', 473.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-06a46459eb', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8622', 'Elena Colaborador', 'concluido', 146.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-06a46459eb', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4131', 'Fábio Colaborador', 'cancelado', 451.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-06a46459eb', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6639', 'Gisele Colaborador', 'cancelado', 236.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-06a46459eb', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8916', 'Hugo Colaborador', 'ativo', 489.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-06a46459eb', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7568', 'Ana Valor', 'ativo', 165.68, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1441', 'Bruno Valor', 'pendente', 244.41, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9877', 'Carla Valor', 'pendente', 188.77, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6703', 'Diego Valor', 'cancelado', 207.03, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3317', 'Elena Valor', 'pendente', 223.17, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5874', 'Fábio Valor', 'concluido', 78.74, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3035', 'Gisele Valor', 'cancelado', 160.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3223', 'Hugo Valor', 'cancelado', 392.23, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-06a46459eb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2452', 'Ana Centro', 'ativo', 154.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4851', 'Bruno Centro', 'cancelado', 478.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9034', 'Carla Centro', 'concluido', 460.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8998', 'Diego Centro', 'concluido', 139.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4822', 'Elena Centro', 'concluido', 438.22, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3279', 'Fábio Centro', 'cancelado', 132.79, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5696', 'Gisele Centro', 'ativo', 16.96, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-06a46459eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4130', 'Hugo Centro', 'concluido', 321.3, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-06a46459eb');
