-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-68bd460f4f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7514', 'Ana Nota', 'concluido', 235.14, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7067', 'Bruno Nota', 'cancelado', 50.67, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4504', 'Carla Nota', 'ativo', 115.04, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2733', 'Diego Nota', 'pendente', 237.33, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5140', 'Elena Nota', 'ativo', 231.4, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5914', 'Fábio Nota', 'concluido', 259.14, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8749', 'Gisele Nota', 'pendente', 507.49, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7833', 'Hugo Nota', 'pendente', 478.33, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-68bd460f4f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5531', 'Ana Colaborador', 'cancelado', 385.31, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4776', 'Bruno Colaborador', 'ativo', 367.76, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3330', 'Carla Colaborador', 'concluido', 413.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8704', 'Diego Colaborador', 'ativo', 337.04, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8298', 'Elena Colaborador', 'concluido', 12.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8446', 'Fábio Colaborador', 'concluido', 204.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2754', 'Gisele Colaborador', 'concluido', 497.54, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1753', 'Hugo Colaborador', 'pendente', 467.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-68bd460f4f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5497', 'Ana Valor', 'pendente', 284.97, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3962', 'Bruno Valor', 'concluido', 449.62, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3826', 'Carla Valor', 'concluido', 198.26, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6324', 'Diego Valor', 'ativo', 343.24, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8370', 'Elena Valor', 'concluido', 163.7, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9367', 'Fábio Valor', 'cancelado', 443.67, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8535', 'Gisele Valor', 'cancelado', 265.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4644', 'Hugo Valor', 'ativo', 26.44, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-68bd460f4f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1929', 'Ana Centro', 'pendente', 479.29, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5148', 'Bruno Centro', 'ativo', 411.48, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9515', 'Carla Centro', 'cancelado', 385.15, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7190', 'Diego Centro', 'concluido', 61.9, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2816', 'Elena Centro', 'ativo', 278.16, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9968', 'Fábio Centro', 'ativo', 499.68, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4698', 'Gisele Centro', 'concluido', 66.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-68bd460f4f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9598', 'Hugo Centro', 'concluido', 235.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-68bd460f4f');
