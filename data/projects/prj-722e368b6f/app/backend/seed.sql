-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-722e368b6f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2895', 'Ana Nota', 'cancelado', 298.95, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4452', 'Bruno Nota', 'ativo', 114.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4835', 'Carla Nota', 'cancelado', 498.35, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3840', 'Diego Nota', 'ativo', 58.4, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2540', 'Elena Nota', 'ativo', 195.4, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9319', 'Fábio Nota', 'cancelado', 333.19, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9620', 'Gisele Nota', 'ativo', 476.2, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1731', 'Hugo Nota', 'cancelado', 277.31, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-722e368b6f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5864', 'Ana Colaborador', 'ativo', 188.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-722e368b6f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7680', 'Bruno Colaborador', 'ativo', 446.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-722e368b6f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7668', 'Carla Colaborador', 'ativo', 336.68, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-722e368b6f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3137', 'Diego Colaborador', 'pendente', 131.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-722e368b6f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2752', 'Elena Colaborador', 'ativo', 247.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-722e368b6f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9666', 'Fábio Colaborador', 'concluido', 16.66, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-722e368b6f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8967', 'Gisele Colaborador', 'cancelado', 299.67, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-722e368b6f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9285', 'Hugo Colaborador', 'pendente', 362.85, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-722e368b6f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8837', 'Ana Valor', 'pendente', 98.37, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9325', 'Bruno Valor', 'pendente', 403.25, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2242', 'Carla Valor', 'concluido', 352.42, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9679', 'Diego Valor', 'cancelado', 106.79, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9595', 'Elena Valor', 'cancelado', 105.95, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1587', 'Fábio Valor', 'cancelado', 25.87, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4594', 'Gisele Valor', 'concluido', 415.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1662', 'Hugo Valor', 'concluido', 166.62, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-722e368b6f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2407', 'Ana Centro', 'cancelado', 444.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6131', 'Bruno Centro', 'cancelado', 431.31, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6367', 'Carla Centro', 'cancelado', 63.67, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4911', 'Diego Centro', 'cancelado', 159.11, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7294', 'Elena Centro', 'concluido', 22.94, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4600', 'Fábio Centro', 'ativo', 86.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7666', 'Gisele Centro', 'concluido', 26.66, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-722e368b6f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8107', 'Hugo Centro', 'cancelado', 221.07, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-722e368b6f');
