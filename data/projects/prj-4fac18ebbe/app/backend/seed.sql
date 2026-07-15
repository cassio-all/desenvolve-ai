-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4fac18ebbe
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3498', 'Ana Nota', 'concluido', 484.98, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2956', 'Bruno Nota', 'ativo', 489.56, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1927', 'Carla Nota', 'cancelado', 289.27, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4454', 'Diego Nota', 'concluido', 34.54, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3342', 'Elena Nota', 'concluido', 83.42, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1441', 'Fábio Nota', 'pendente', 474.41, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3254', 'Gisele Nota', 'concluido', 272.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8306', 'Hugo Nota', 'concluido', 223.06, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4fac18ebbe');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1587', 'Ana Colaborador', 'cancelado', 105.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2878', 'Bruno Colaborador', 'concluido', 418.78, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6985', 'Carla Colaborador', 'pendente', 149.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9311', 'Diego Colaborador', 'cancelado', 333.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1397', 'Elena Colaborador', 'pendente', 483.97, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6567', 'Fábio Colaborador', 'cancelado', 435.67, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9836', 'Gisele Colaborador', 'ativo', 158.36, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8317', 'Hugo Colaborador', 'pendente', 413.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4fac18ebbe', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6768', 'Ana Valor', 'ativo', 367.68, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5696', 'Bruno Valor', 'ativo', 186.96, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9782', 'Carla Valor', 'concluido', 177.82, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9985', 'Diego Valor', 'pendente', 129.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3340', 'Elena Valor', 'ativo', 93.4, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5427', 'Fábio Valor', 'cancelado', 484.27, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2116', 'Gisele Valor', 'ativo', 351.16, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6665', 'Hugo Valor', 'pendente', 276.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4fac18ebbe');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2682', 'Ana Centro', 'concluido', 436.82, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5561', 'Bruno Centro', 'pendente', 255.61, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1170', 'Carla Centro', 'concluido', 81.7, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1744', 'Diego Centro', 'ativo', 107.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7258', 'Elena Centro', 'concluido', 142.58, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3720', 'Fábio Centro', 'ativo', 477.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8789', 'Gisele Centro', 'pendente', 287.89, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7112', 'Hugo Centro', 'ativo', 501.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4fac18ebbe');
