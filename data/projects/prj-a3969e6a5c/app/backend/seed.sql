-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a3969e6a5c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6784', 'Ana Nota', 'ativo', 57.84, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2539', 'Bruno Nota', 'cancelado', 415.39, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1107', 'Carla Nota', 'cancelado', 291.07, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9743', 'Diego Nota', 'cancelado', 457.43, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8467', 'Elena Nota', 'cancelado', 184.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6344', 'Fábio Nota', 'ativo', 363.44, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9312', 'Gisele Nota', 'ativo', 193.12, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3282', 'Hugo Nota', 'concluido', 372.82, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-a3969e6a5c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2789', 'Ana Colaborador', 'pendente', 357.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6711', 'Bruno Colaborador', 'cancelado', 67.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7169', 'Carla Colaborador', 'pendente', 111.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4062', 'Diego Colaborador', 'concluido', 90.62, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8157', 'Elena Colaborador', 'pendente', 231.57, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1238', 'Fábio Colaborador', 'concluido', 152.38, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9515', 'Gisele Colaborador', 'cancelado', 315.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4356', 'Hugo Colaborador', 'ativo', 93.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a3969e6a5c', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3958', 'Ana Valor', 'concluido', 459.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7970', 'Bruno Valor', 'concluido', 329.7, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7404', 'Carla Valor', 'ativo', 314.04, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9927', 'Diego Valor', 'cancelado', 159.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9108', 'Elena Valor', 'ativo', 501.08, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2352', 'Fábio Valor', 'ativo', 113.52, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1088', 'Gisele Valor', 'ativo', 270.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9108', 'Hugo Valor', 'ativo', 341.08, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-a3969e6a5c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8872', 'Ana Centro', 'ativo', 208.72, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5420', 'Bruno Centro', 'ativo', 234.2, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8490', 'Carla Centro', 'concluido', 294.9, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4231', 'Diego Centro', 'cancelado', 302.31, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8342', 'Elena Centro', 'concluido', 263.42, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4069', 'Fábio Centro', 'pendente', 480.69, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5290', 'Gisele Centro', 'concluido', 202.9, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2296', 'Hugo Centro', 'ativo', 452.96, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-a3969e6a5c');
