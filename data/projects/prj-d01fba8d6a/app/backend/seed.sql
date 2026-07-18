-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d01fba8d6a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9114', 'Ana Nota', 'concluido', 321.14, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9046', 'Bruno Nota', 'concluido', 200.46, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9048', 'Carla Nota', 'ativo', 430.48, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7492', 'Diego Nota', 'ativo', 34.92, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5484', 'Elena Nota', 'ativo', 474.84, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6679', 'Fábio Nota', 'cancelado', 186.79, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6194', 'Gisele Nota', 'concluido', 411.94, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4072', 'Hugo Nota', 'ativo', 150.72, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d01fba8d6a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3043', 'Ana Colaborador', 'cancelado', 20.43, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4722', 'Bruno Colaborador', 'concluido', 457.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6426', 'Carla Colaborador', 'concluido', 234.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1163', 'Diego Colaborador', 'cancelado', 331.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1024', 'Elena Colaborador', 'ativo', 160.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7120', 'Fábio Colaborador', 'ativo', 321.2, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8234', 'Gisele Colaborador', 'concluido', 292.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7734', 'Hugo Colaborador', 'concluido', 217.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d01fba8d6a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8922', 'Ana Valor', 'concluido', 269.22, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9445', 'Bruno Valor', 'pendente', 494.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4037', 'Carla Valor', 'pendente', 470.37, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4040', 'Diego Valor', 'ativo', 230.4, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4849', 'Elena Valor', 'pendente', 478.49, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2783', 'Fábio Valor', 'cancelado', 377.83, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3572', 'Gisele Valor', 'ativo', 95.72, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9022', 'Hugo Valor', 'concluido', 210.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d01fba8d6a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8627', 'Ana Centro', 'cancelado', 346.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5500', 'Bruno Centro', 'ativo', 45.0, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7979', 'Carla Centro', 'cancelado', 149.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8089', 'Diego Centro', 'pendente', 310.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8631', 'Elena Centro', 'cancelado', 46.31, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7847', 'Fábio Centro', 'cancelado', 468.47, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6025', 'Gisele Centro', 'pendente', 50.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6527', 'Hugo Centro', 'cancelado', 365.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d01fba8d6a');
