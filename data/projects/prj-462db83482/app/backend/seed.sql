-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-462db83482
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2893', 'Ana Nota', 'pendente', 418.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7415', 'Bruno Nota', 'cancelado', 384.15, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9998', 'Carla Nota', 'concluido', 59.98, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7781', 'Diego Nota', 'pendente', 507.81, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8678', 'Elena Nota', 'concluido', 286.78, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8936', 'Fábio Nota', 'ativo', 349.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7402', 'Gisele Nota', 'concluido', 494.02, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6865', 'Hugo Nota', 'pendente', 178.65, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-462db83482');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6351', 'Ana Colaborador', 'cancelado', 133.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-462db83482', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5214', 'Bruno Colaborador', 'concluido', 262.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-462db83482', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5118', 'Carla Colaborador', 'concluido', 261.18, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-462db83482', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5162', 'Diego Colaborador', 'concluido', 121.62, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-462db83482', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4170', 'Elena Colaborador', 'concluido', 81.7, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-462db83482', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3749', 'Fábio Colaborador', 'pendente', 507.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-462db83482', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6511', 'Gisele Colaborador', 'cancelado', 265.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-462db83482', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7532', 'Hugo Colaborador', 'ativo', 95.32, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-462db83482', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9772', 'Ana Valor', 'ativo', 267.72, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9901', 'Bruno Valor', 'pendente', 269.01, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4231', 'Carla Valor', 'cancelado', 62.31, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7685', 'Diego Valor', 'pendente', 456.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1998', 'Elena Valor', 'concluido', 249.98, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4865', 'Fábio Valor', 'pendente', 258.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2951', 'Gisele Valor', 'cancelado', 339.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2525', 'Hugo Valor', 'pendente', 105.25, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-462db83482');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7153', 'Ana Centro', 'pendente', 281.53, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5803', 'Bruno Centro', 'cancelado', 198.03, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1601', 'Carla Centro', 'pendente', 456.01, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2382', 'Diego Centro', 'concluido', 53.82, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2083', 'Elena Centro', 'cancelado', 380.83, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9343', 'Fábio Centro', 'cancelado', 153.43, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7365', 'Gisele Centro', 'pendente', 393.65, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-462db83482');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5589', 'Hugo Centro', 'pendente', 145.89, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-462db83482');
