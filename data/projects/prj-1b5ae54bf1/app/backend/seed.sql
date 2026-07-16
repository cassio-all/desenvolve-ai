-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1b5ae54bf1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5224', 'Ana Nota', 'ativo', 82.24, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4464', 'Bruno Nota', 'ativo', 454.64, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2947', 'Carla Nota', 'cancelado', 309.47, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9094', 'Diego Nota', 'concluido', 210.94, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1709', 'Elena Nota', 'pendente', 97.09, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9095', 'Fábio Nota', 'cancelado', 270.95, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5534', 'Gisele Nota', 'concluido', 285.34, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8077', 'Hugo Nota', 'pendente', 280.77, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6540', 'Ana Colaborador', 'ativo', 435.4, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4237', 'Bruno Colaborador', 'pendente', 392.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7215', 'Carla Colaborador', 'cancelado', 322.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3402', 'Diego Colaborador', 'concluido', 104.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3967', 'Elena Colaborador', 'cancelado', 129.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9269', 'Fábio Colaborador', 'pendente', 162.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1057', 'Gisele Colaborador', 'pendente', 40.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9004', 'Hugo Colaborador', 'ativo', 340.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1b5ae54bf1', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6143', 'Ana Valor', 'cancelado', 141.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9811', 'Bruno Valor', 'cancelado', 78.11, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6293', 'Carla Valor', 'pendente', 232.93, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6873', 'Diego Valor', 'pendente', 168.73, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3335', 'Elena Valor', 'cancelado', 103.35, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2010', 'Fábio Valor', 'concluido', 380.1, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8909', 'Gisele Valor', 'pendente', 409.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9387', 'Hugo Valor', 'cancelado', 403.87, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2573', 'Ana Centro', 'pendente', 345.73, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7068', 'Bruno Centro', 'ativo', 500.68, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8306', 'Carla Centro', 'concluido', 443.06, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1017', 'Diego Centro', 'pendente', 140.17, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8486', 'Elena Centro', 'concluido', 104.86, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6375', 'Fábio Centro', 'cancelado', 73.75, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6433', 'Gisele Centro', 'pendente', 104.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7846', 'Hugo Centro', 'concluido', 188.46, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1b5ae54bf1');
