-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-058dca4da5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4817', 'Ana Nota', 'pendente', 148.17, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3683', 'Bruno Nota', 'cancelado', 76.83, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6104', 'Carla Nota', 'ativo', 91.04, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7500', 'Diego Nota', 'ativo', 175.0, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7977', 'Elena Nota', 'pendente', 239.77, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7160', 'Fábio Nota', 'ativo', 451.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2360', 'Gisele Nota', 'ativo', 73.6, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1187', 'Hugo Nota', 'cancelado', 291.87, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-058dca4da5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6462', 'Ana Colaborador', 'concluido', 454.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-058dca4da5', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9804', 'Bruno Colaborador', 'ativo', 298.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-058dca4da5', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2931', 'Carla Colaborador', 'cancelado', 429.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-058dca4da5', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4159', 'Diego Colaborador', 'cancelado', 271.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-058dca4da5', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5523', 'Elena Colaborador', 'cancelado', 255.23, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-058dca4da5', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5404', 'Fábio Colaborador', 'ativo', 404.04, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-058dca4da5', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5757', 'Gisele Colaborador', 'pendente', 487.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-058dca4da5', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2756', 'Hugo Colaborador', 'ativo', 217.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-058dca4da5', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8754', 'Ana Valor', 'concluido', 227.54, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6913', 'Bruno Valor', 'pendente', 479.13, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1745', 'Carla Valor', 'pendente', 337.45, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6728', 'Diego Valor', 'ativo', 247.28, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8379', 'Elena Valor', 'cancelado', 323.79, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5301', 'Fábio Valor', 'pendente', 263.01, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5816', 'Gisele Valor', 'ativo', 278.16, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3784', 'Hugo Valor', 'ativo', 177.84, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-058dca4da5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2648', 'Ana Centro', 'ativo', 346.48, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9325', 'Bruno Centro', 'pendente', 263.25, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1483', 'Carla Centro', 'cancelado', 394.83, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1259', 'Diego Centro', 'cancelado', 142.59, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4243', 'Elena Centro', 'cancelado', 192.43, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6879', 'Fábio Centro', 'cancelado', 88.79, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7418', 'Gisele Centro', 'concluido', 164.18, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-058dca4da5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6848', 'Hugo Centro', 'ativo', 178.48, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-058dca4da5');
