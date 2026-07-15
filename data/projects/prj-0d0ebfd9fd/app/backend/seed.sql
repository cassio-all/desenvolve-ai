-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0d0ebfd9fd
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4493', 'Ana Nota', 'pendente', 84.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6355', 'Bruno Nota', 'cancelado', 153.55, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3417', 'Carla Nota', 'pendente', 474.17, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9855', 'Diego Nota', 'cancelado', 228.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8334', 'Elena Nota', 'concluido', 43.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7581', 'Fábio Nota', 'pendente', 195.81, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8735', 'Gisele Nota', 'cancelado', 507.35, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4343', 'Hugo Nota', 'cancelado', 493.43, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5011', 'Ana Colaborador', 'cancelado', 120.11, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1553', 'Bruno Colaborador', 'pendente', 435.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3634', 'Carla Colaborador', 'concluido', 146.34, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3102', 'Diego Colaborador', 'concluido', 281.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6091', 'Elena Colaborador', 'cancelado', 180.91, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7155', 'Fábio Colaborador', 'cancelado', 431.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9469', 'Gisele Colaborador', 'pendente', 434.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8418', 'Hugo Colaborador', 'concluido', 394.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2881', 'Ana Valor', 'pendente', 48.81, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8950', 'Bruno Valor', 'concluido', 139.5, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9384', 'Carla Valor', 'ativo', 123.84, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8403', 'Diego Valor', 'cancelado', 424.03, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6668', 'Elena Valor', 'ativo', 356.68, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6364', 'Fábio Valor', 'ativo', 393.64, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5641', 'Gisele Valor', 'pendente', 166.41, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7310', 'Hugo Valor', 'concluido', 173.1, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6675', 'Ana Centro', 'cancelado', 416.75, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9443', 'Bruno Centro', 'cancelado', 84.43, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8670', 'Carla Centro', 'concluido', 206.7, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3760', 'Diego Centro', 'ativo', 507.6, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6541', 'Elena Centro', 'pendente', 165.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4872', 'Fábio Centro', 'ativo', 408.72, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8749', 'Gisele Centro', 'pendente', 287.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7254', 'Hugo Centro', 'concluido', 232.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0d0ebfd9fd');
