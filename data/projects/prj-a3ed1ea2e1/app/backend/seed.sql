-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a3ed1ea2e1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1765', 'Ana Nota', 'pendente', 37.65, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7575', 'Bruno Nota', 'cancelado', 295.75, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1974', 'Carla Nota', 'concluido', 349.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5147', 'Diego Nota', 'cancelado', 131.47, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1704', 'Elena Nota', 'ativo', 177.04, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6200', 'Fábio Nota', 'ativo', 412.0, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9544', 'Gisele Nota', 'ativo', 195.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8277', 'Hugo Nota', 'pendente', 92.77, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5195', 'Ana Colaborador', 'cancelado', 351.95, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4560', 'Bruno Colaborador', 'ativo', 45.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4193', 'Carla Colaborador', 'pendente', 271.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4336', 'Diego Colaborador', 'ativo', 403.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1817', 'Elena Colaborador', 'pendente', 208.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3016', 'Fábio Colaborador', 'ativo', 140.16, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6052', 'Gisele Colaborador', 'ativo', 240.52, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1731', 'Hugo Colaborador', 'cancelado', 87.31, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6431', 'Ana Valor', 'cancelado', 334.31, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1783', 'Bruno Valor', 'cancelado', 137.83, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4388', 'Carla Valor', 'ativo', 173.88, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6544', 'Diego Valor', 'ativo', 45.44, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7763', 'Elena Valor', 'cancelado', 447.63, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2404', 'Fábio Valor', 'ativo', 304.04, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4024', 'Gisele Valor', 'ativo', 100.24, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6887', 'Hugo Valor', 'cancelado', 378.87, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6825', 'Ana Centro', 'pendente', 408.25, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1038', 'Bruno Centro', 'concluido', 110.38, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6786', 'Carla Centro', 'concluido', 457.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6291', 'Diego Centro', 'cancelado', 372.91, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2589', 'Elena Centro', 'pendente', 465.89, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8442', 'Fábio Centro', 'concluido', 184.42, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6910', 'Gisele Centro', 'concluido', 399.1, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9148', 'Hugo Centro', 'ativo', 411.48, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a3ed1ea2e1');
