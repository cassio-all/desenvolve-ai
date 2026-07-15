-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f0eccfc8af
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6009', 'Ana Nota', 'pendente', 190.09, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6873', 'Bruno Nota', 'pendente', 388.73, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9970', 'Carla Nota', 'concluido', 249.7, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8055', 'Diego Nota', 'cancelado', 420.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6695', 'Elena Nota', 'cancelado', 106.95, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1456', 'Fábio Nota', 'ativo', 444.56, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9003', 'Gisele Nota', 'cancelado', 400.03, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8980', 'Hugo Nota', 'ativo', 359.8, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f0eccfc8af');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4375', 'Ana Colaborador', 'cancelado', 253.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3662', 'Bruno Colaborador', 'concluido', 386.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4725', 'Carla Colaborador', 'pendente', 197.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6892', 'Diego Colaborador', 'ativo', 88.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3934', 'Elena Colaborador', 'concluido', 309.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2248', 'Fábio Colaborador', 'ativo', 302.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9404', 'Gisele Colaborador', 'ativo', 154.04, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7029', 'Hugo Colaborador', 'pendente', 150.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f0eccfc8af', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9581', 'Ana Valor', 'pendente', 255.81, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9722', 'Bruno Valor', 'concluido', 367.22, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3294', 'Carla Valor', 'concluido', 212.94, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6328', 'Diego Valor', 'ativo', 143.28, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9915', 'Elena Valor', 'cancelado', 409.15, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6978', 'Fábio Valor', 'concluido', 209.78, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2977', 'Gisele Valor', 'pendente', 439.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9920', 'Hugo Valor', 'ativo', 189.2, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f0eccfc8af');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7505', 'Ana Centro', 'pendente', 245.05, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5749', 'Bruno Centro', 'pendente', 107.49, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8286', 'Carla Centro', 'concluido', 132.86, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2242', 'Diego Centro', 'concluido', 502.42, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7097', 'Elena Centro', 'pendente', 460.97, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1177', 'Fábio Centro', 'pendente', 191.77, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5062', 'Gisele Centro', 'concluido', 380.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7077', 'Hugo Centro', 'pendente', 500.77, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f0eccfc8af');
