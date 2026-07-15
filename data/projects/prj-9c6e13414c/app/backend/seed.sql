-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9c6e13414c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1319', 'Ana Nota', 'cancelado', 323.19, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4769', 'Bruno Nota', 'pendente', 187.69, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1350', 'Carla Nota', 'concluido', 163.5, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4151', 'Diego Nota', 'cancelado', 351.51, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4011', 'Elena Nota', 'cancelado', 220.11, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6751', 'Fábio Nota', 'cancelado', 387.51, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1838', 'Gisele Nota', 'concluido', 188.38, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1096', 'Hugo Nota', 'ativo', 410.96, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9c6e13414c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9272', 'Ana Colaborador', 'ativo', 192.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9189', 'Bruno Colaborador', 'pendente', 111.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6693', 'Carla Colaborador', 'pendente', 396.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3283', 'Diego Colaborador', 'cancelado', 362.83, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2825', 'Elena Colaborador', 'pendente', 388.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7019', 'Fábio Colaborador', 'cancelado', 360.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4229', 'Gisele Colaborador', 'pendente', 132.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3070', 'Hugo Colaborador', 'concluido', 230.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9c6e13414c', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3172', 'Ana Valor', 'ativo', 491.72, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1917', 'Bruno Valor', 'pendente', 79.17, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9382', 'Carla Valor', 'concluido', 83.82, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6066', 'Diego Valor', 'concluido', 90.66, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4468', 'Elena Valor', 'ativo', 434.68, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2455', 'Fábio Valor', 'cancelado', 224.55, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5654', 'Gisele Valor', 'concluido', 506.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3789', 'Hugo Valor', 'pendente', 447.89, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9c6e13414c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2382', 'Ana Centro', 'concluido', 283.82, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9598', 'Bruno Centro', 'concluido', 425.98, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4179', 'Carla Centro', 'cancelado', 421.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4054', 'Diego Centro', 'concluido', 350.54, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7123', 'Elena Centro', 'cancelado', 71.23, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8416', 'Fábio Centro', 'ativo', 364.16, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7736', 'Gisele Centro', 'ativo', 357.36, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9c6e13414c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9308', 'Hugo Centro', 'ativo', 343.08, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9c6e13414c');
