-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-eadd7250a1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4933', 'Ana Nota', 'pendente', 329.33, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4924', 'Bruno Nota', 'ativo', 59.24, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5768', 'Carla Nota', 'ativo', 317.68, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2095', 'Diego Nota', 'cancelado', 470.95, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7892', 'Elena Nota', 'ativo', 388.92, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3836', 'Fábio Nota', 'ativo', 48.36, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1485', 'Gisele Nota', 'pendente', 344.85, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4181', 'Hugo Nota', 'pendente', 501.81, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-eadd7250a1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1963', 'Ana Colaborador', 'cancelado', 279.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6811', 'Bruno Colaborador', 'cancelado', 468.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9710', 'Carla Colaborador', 'concluido', 227.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6110', 'Diego Colaborador', 'concluido', 21.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1954', 'Elena Colaborador', 'concluido', 239.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7137', 'Fábio Colaborador', 'pendente', 401.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9208', 'Gisele Colaborador', 'ativo', 472.08, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3627', 'Hugo Colaborador', 'cancelado', 186.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-eadd7250a1', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2685', 'Ana Valor', 'pendente', 466.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9876', 'Bruno Valor', 'ativo', 198.76, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5606', 'Carla Valor', 'concluido', 336.06, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2948', 'Diego Valor', 'ativo', 329.48, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3593', 'Elena Valor', 'pendente', 405.93, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2311', 'Fábio Valor', 'cancelado', 103.11, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7579', 'Gisele Valor', 'cancelado', 485.79, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2455', 'Hugo Valor', 'cancelado', 194.55, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-eadd7250a1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6845', 'Ana Centro', 'pendente', 148.45, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3669', 'Bruno Centro', 'pendente', 416.69, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5806', 'Carla Centro', 'concluido', 278.06, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2744', 'Diego Centro', 'ativo', 487.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6965', 'Elena Centro', 'pendente', 209.65, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5672', 'Fábio Centro', 'ativo', 196.72, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6473', 'Gisele Centro', 'pendente', 54.73, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-eadd7250a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4842', 'Hugo Centro', 'concluido', 408.42, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-eadd7250a1');
