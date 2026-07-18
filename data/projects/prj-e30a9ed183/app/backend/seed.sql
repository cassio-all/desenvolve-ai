-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e30a9ed183
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1163', 'Ana Nota', 'cancelado', 441.63, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9391', 'Bruno Nota', 'cancelado', 203.91, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2256', 'Carla Nota', 'ativo', 312.56, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9473', 'Diego Nota', 'pendente', 364.73, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2012', 'Elena Nota', 'ativo', 50.12, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9494', 'Fábio Nota', 'concluido', 394.94, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4844', 'Gisele Nota', 'ativo', 368.44, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7390', 'Hugo Nota', 'concluido', 243.9, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-e30a9ed183');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7614', 'Ana Colaborador', 'concluido', 396.14, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7456', 'Bruno Colaborador', 'ativo', 414.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4239', 'Carla Colaborador', 'cancelado', 212.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4131', 'Diego Colaborador', 'cancelado', 291.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8201', 'Elena Colaborador', 'pendente', 282.01, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2696', 'Fábio Colaborador', 'ativo', 456.96, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5742', 'Gisele Colaborador', 'concluido', 267.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8052', 'Hugo Colaborador', 'ativo', 350.52, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e30a9ed183', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9606', 'Ana Valor', 'concluido', 416.06, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9217', 'Bruno Valor', 'pendente', 392.17, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1349', 'Carla Valor', 'pendente', 123.49, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1721', 'Diego Valor', 'pendente', 207.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9721', 'Elena Valor', 'pendente', 317.21, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4892', 'Fábio Valor', 'ativo', 438.92, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2886', 'Gisele Valor', 'concluido', 458.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6999', 'Hugo Valor', 'cancelado', 229.99, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-e30a9ed183');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9431', 'Ana Centro', 'cancelado', 84.31, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6276', 'Bruno Centro', 'ativo', 132.76, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4898', 'Carla Centro', 'concluido', 88.98, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6076', 'Diego Centro', 'ativo', 420.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9226', 'Elena Centro', 'concluido', 242.26, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6433', 'Fábio Centro', 'pendente', 264.33, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6794', 'Gisele Centro', 'concluido', 267.94, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-e30a9ed183');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1363', 'Hugo Centro', 'cancelado', 13.63, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-e30a9ed183');
