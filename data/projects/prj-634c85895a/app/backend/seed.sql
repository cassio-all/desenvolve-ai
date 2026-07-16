-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-634c85895a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8618', 'Ana Nota', 'concluido', 446.18, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6272', 'Bruno Nota', 'ativo', 412.72, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5914', 'Carla Nota', 'concluido', 349.14, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3047', 'Diego Nota', 'cancelado', 30.47, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9532', 'Elena Nota', 'ativo', 185.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6001', 'Fábio Nota', 'pendente', 30.01, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1100', 'Gisele Nota', 'ativo', 251.0, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3579', 'Hugo Nota', 'cancelado', 445.79, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-634c85895a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2629', 'Ana Colaborador', 'pendente', 196.29, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-634c85895a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4520', 'Bruno Colaborador', 'ativo', 155.2, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-634c85895a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8781', 'Carla Colaborador', 'pendente', 17.81, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-634c85895a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1866', 'Diego Colaborador', 'concluido', 178.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-634c85895a', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5555', 'Elena Colaborador', 'cancelado', 35.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-634c85895a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9163', 'Fábio Colaborador', 'cancelado', 161.63, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-634c85895a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7146', 'Gisele Colaborador', 'concluido', 481.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-634c85895a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4306', 'Hugo Colaborador', 'concluido', 453.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-634c85895a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8805', 'Ana Valor', 'pendente', 398.05, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7826', 'Bruno Valor', 'concluido', 258.26, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2445', 'Carla Valor', 'pendente', 104.45, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2545', 'Diego Valor', 'pendente', 465.45, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6039', 'Elena Valor', 'cancelado', 160.39, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4311', 'Fábio Valor', 'cancelado', 43.11, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3554', 'Gisele Valor', 'concluido', 255.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4847', 'Hugo Valor', 'cancelado', 358.47, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-634c85895a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2792', 'Ana Centro', 'ativo', 227.92, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5202', 'Bruno Centro', 'concluido', 492.02, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5037', 'Carla Centro', 'pendente', 80.37, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6889', 'Diego Centro', 'pendente', 418.89, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9232', 'Elena Centro', 'ativo', 302.32, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4976', 'Fábio Centro', 'ativo', 489.76, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3801', 'Gisele Centro', 'pendente', 418.01, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-634c85895a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6659', 'Hugo Centro', 'cancelado', 26.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-634c85895a');
