-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c77e66fd80
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5578', 'Ana Nota', 'concluido', 305.78, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1950', 'Bruno Nota', 'concluido', 469.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2383', 'Carla Nota', 'cancelado', 243.83, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2654', 'Diego Nota', 'concluido', 156.54, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6874', 'Elena Nota', 'concluido', 188.74, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3278', 'Fábio Nota', 'concluido', 102.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4908', 'Gisele Nota', 'ativo', 79.08, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4519', 'Hugo Nota', 'cancelado', 135.19, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c77e66fd80');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1822', 'Ana Colaborador', 'concluido', 78.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3084', 'Bruno Colaborador', 'ativo', 250.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2885', 'Carla Colaborador', 'pendente', 488.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4694', 'Diego Colaborador', 'concluido', 306.94, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7022', 'Elena Colaborador', 'concluido', 210.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7296', 'Fábio Colaborador', 'ativo', 82.96, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5896', 'Gisele Colaborador', 'ativo', 468.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6123', 'Hugo Colaborador', 'cancelado', 391.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c77e66fd80', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9776', 'Ana Valor', 'ativo', 497.76, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7794', 'Bruno Valor', 'concluido', 97.94, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9662', 'Carla Valor', 'concluido', 226.62, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4468', 'Diego Valor', 'ativo', 164.68, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8133', 'Elena Valor', 'pendente', 271.33, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8238', 'Fábio Valor', 'concluido', 342.38, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4640', 'Gisele Valor', 'ativo', 56.4, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5242', 'Hugo Valor', 'concluido', 202.42, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c77e66fd80');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8237', 'Ana Centro', 'pendente', 72.37, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3919', 'Bruno Centro', 'cancelado', 59.19, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2574', 'Carla Centro', 'concluido', 195.74, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6022', 'Diego Centro', 'concluido', 490.22, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1717', 'Elena Centro', 'pendente', 177.17, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1957', 'Fábio Centro', 'pendente', 409.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7270', 'Gisele Centro', 'concluido', 42.7, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c77e66fd80');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1980', 'Hugo Centro', 'ativo', 479.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c77e66fd80');
