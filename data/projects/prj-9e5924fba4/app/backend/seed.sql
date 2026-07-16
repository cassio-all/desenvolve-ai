-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9e5924fba4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7257', 'Ana Nota', 'pendente', 302.57, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3878', 'Bruno Nota', 'concluido', 188.78, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6113', 'Carla Nota', 'pendente', 121.13, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5436', 'Diego Nota', 'ativo', 284.36, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8287', 'Elena Nota', 'cancelado', 222.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3872', 'Fábio Nota', 'ativo', 248.72, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5816', 'Gisele Nota', 'ativo', 248.16, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6383', 'Hugo Nota', 'cancelado', 73.83, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9e5924fba4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8800', 'Ana Colaborador', 'ativo', 248.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6866', 'Bruno Colaborador', 'concluido', 58.66, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3225', 'Carla Colaborador', 'pendente', 102.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8864', 'Diego Colaborador', 'ativo', 488.64, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8711', 'Elena Colaborador', 'cancelado', 197.11, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4817', 'Fábio Colaborador', 'pendente', 18.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1966', 'Gisele Colaborador', 'concluido', 249.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2189', 'Hugo Colaborador', 'pendente', 41.89, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9e5924fba4', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2168', 'Ana Valor', 'ativo', 181.68, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7671', 'Bruno Valor', 'cancelado', 466.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8281', 'Carla Valor', 'pendente', 52.81, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6027', 'Diego Valor', 'cancelado', 40.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1585', 'Elena Valor', 'pendente', 65.85, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7868', 'Fábio Valor', 'ativo', 178.68, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5868', 'Gisele Valor', 'ativo', 108.68, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6498', 'Hugo Valor', 'concluido', 434.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9e5924fba4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2914', 'Ana Centro', 'concluido', 329.14, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7182', 'Bruno Centro', 'concluido', 31.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1472', 'Carla Centro', 'ativo', 334.72, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6036', 'Diego Centro', 'ativo', 400.36, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3251', 'Elena Centro', 'cancelado', 252.51, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8115', 'Fábio Centro', 'cancelado', 451.15, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6732', 'Gisele Centro', 'ativo', 217.32, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9e5924fba4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4259', 'Hugo Centro', 'cancelado', 492.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9e5924fba4');
