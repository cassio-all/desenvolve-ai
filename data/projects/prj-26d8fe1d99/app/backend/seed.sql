-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-26d8fe1d99
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7845', 'Ana Nota', 'pendente', 228.45, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7850', 'Bruno Nota', 'concluido', 488.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3577', 'Carla Nota', 'pendente', 305.77, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7411', 'Diego Nota', 'cancelado', 244.11, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7180', 'Elena Nota', 'ativo', 291.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2698', 'Fábio Nota', 'concluido', 186.98, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5756', 'Gisele Nota', 'ativo', 277.56, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1195', 'Hugo Nota', 'cancelado', 301.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-26d8fe1d99');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2302', 'Ana Colaborador', 'concluido', 133.02, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6836', 'Bruno Colaborador', 'ativo', 388.36, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2590', 'Carla Colaborador', 'concluido', 35.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6156', 'Diego Colaborador', 'ativo', 81.56, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2585', 'Elena Colaborador', 'pendente', 175.85, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2026', 'Fábio Colaborador', 'concluido', 140.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8298', 'Gisele Colaborador', 'concluido', 382.98, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9370', 'Hugo Colaborador', 'concluido', 173.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-26d8fe1d99', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8165', 'Ana Valor', 'pendente', 201.65, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2215', 'Bruno Valor', 'cancelado', 382.15, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9303', 'Carla Valor', 'cancelado', 373.03, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3114', 'Diego Valor', 'concluido', 201.14, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7517', 'Elena Valor', 'pendente', 265.17, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2203', 'Fábio Valor', 'cancelado', 92.03, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4461', 'Gisele Valor', 'pendente', 164.61, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9974', 'Hugo Valor', 'concluido', 209.74, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-26d8fe1d99');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7122', 'Ana Centro', 'concluido', 231.22, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2642', 'Bruno Centro', 'concluido', 406.42, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6071', 'Carla Centro', 'cancelado', 390.71, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1827', 'Diego Centro', 'cancelado', 188.27, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5360', 'Elena Centro', 'ativo', 483.6, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3713', 'Fábio Centro', 'pendente', 457.13, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3849', 'Gisele Centro', 'pendente', 398.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7083', 'Hugo Centro', 'cancelado', 10.83, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-26d8fe1d99');
