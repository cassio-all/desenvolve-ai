-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d4a3e2803a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7403', 'Ana Nota', 'cancelado', 184.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4611', 'Bruno Nota', 'cancelado', 476.11, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8949', 'Carla Nota', 'pendente', 419.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8584', 'Diego Nota', 'ativo', 345.84, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3507', 'Elena Nota', 'cancelado', 335.07, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6987', 'Fábio Nota', 'cancelado', 329.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2080', 'Gisele Nota', 'ativo', 440.8, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3643', 'Hugo Nota', 'cancelado', 36.43, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d4a3e2803a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3222', 'Ana Colaborador', 'concluido', 342.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7014', 'Bruno Colaborador', 'concluido', 150.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1111', 'Carla Colaborador', 'cancelado', 331.11, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9907', 'Diego Colaborador', 'cancelado', 249.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6054', 'Elena Colaborador', 'concluido', 150.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3962', 'Fábio Colaborador', 'concluido', 319.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9514', 'Gisele Colaborador', 'concluido', 75.14, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1223', 'Hugo Colaborador', 'cancelado', 232.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d4a3e2803a', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9468', 'Ana Valor', 'ativo', 24.68, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2907', 'Bruno Valor', 'cancelado', 459.07, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1947', 'Carla Valor', 'cancelado', 379.47, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6949', 'Diego Valor', 'pendente', 219.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3704', 'Elena Valor', 'ativo', 327.04, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3973', 'Fábio Valor', 'pendente', 339.73, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8065', 'Gisele Valor', 'pendente', 280.65, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5440', 'Hugo Valor', 'ativo', 314.4, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d4a3e2803a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9231', 'Ana Centro', 'cancelado', 432.31, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8822', 'Bruno Centro', 'concluido', 398.22, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1328', 'Carla Centro', 'ativo', 503.28, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5054', 'Diego Centro', 'concluido', 490.54, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5197', 'Elena Centro', 'pendente', 291.97, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4286', 'Fábio Centro', 'concluido', 492.86, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2476', 'Gisele Centro', 'ativo', 424.76, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6729', 'Hugo Centro', 'pendente', 267.29, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d4a3e2803a');
