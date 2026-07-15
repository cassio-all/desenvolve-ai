-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b0b2497909
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4689', 'Ana Nota', 'pendente', 256.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4435', 'Bruno Nota', 'cancelado', 134.35, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2608', 'Carla Nota', 'ativo', 206.08, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2292', 'Diego Nota', 'ativo', 22.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9672', 'Elena Nota', 'ativo', 36.72, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3342', 'Fábio Nota', 'concluido', 493.42, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2779', 'Gisele Nota', 'cancelado', 267.79, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8074', 'Hugo Nota', 'concluido', 420.74, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b0b2497909');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5940', 'Ana Colaborador', 'ativo', 259.4, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b0b2497909', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2254', 'Bruno Colaborador', 'concluido', 242.54, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b0b2497909', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3692', 'Carla Colaborador', 'ativo', 146.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b0b2497909', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1891', 'Diego Colaborador', 'cancelado', 338.91, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b0b2497909', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1680', 'Elena Colaborador', 'ativo', 496.8, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b0b2497909', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5742', 'Fábio Colaborador', 'concluido', 327.42, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b0b2497909', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9508', 'Gisele Colaborador', 'ativo', 395.08, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b0b2497909', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8611', 'Hugo Colaborador', 'cancelado', 286.11, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b0b2497909', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2941', 'Ana Valor', 'pendente', 499.41, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8017', 'Bruno Valor', 'pendente', 500.17, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4811', 'Carla Valor', 'cancelado', 458.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9498', 'Diego Valor', 'concluido', 244.98, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3702', 'Elena Valor', 'concluido', 507.02, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2748', 'Fábio Valor', 'ativo', 467.48, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7330', 'Gisele Valor', 'concluido', 183.3, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6149', 'Hugo Valor', 'pendente', 141.49, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b0b2497909');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6993', 'Ana Centro', 'pendente', 349.93, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2011', 'Bruno Centro', 'cancelado', 400.11, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4517', 'Carla Centro', 'pendente', 145.17, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4518', 'Diego Centro', 'concluido', 435.18, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5115', 'Elena Centro', 'cancelado', 271.15, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3651', 'Fábio Centro', 'cancelado', 506.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3286', 'Gisele Centro', 'concluido', 82.86, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b0b2497909');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9700', 'Hugo Centro', 'ativo', 207.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b0b2497909');
