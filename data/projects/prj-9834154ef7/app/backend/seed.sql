-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9834154ef7
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7603', 'Ana Nota', 'cancelado', 266.03, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1423', 'Bruno Nota', 'cancelado', 454.23, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3382', 'Carla Nota', 'concluido', 473.82, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2975', 'Diego Nota', 'cancelado', 239.75, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2003', 'Elena Nota', 'cancelado', 490.03, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6940', 'Fábio Nota', 'ativo', 449.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9655', 'Gisele Nota', 'cancelado', 256.55, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5668', 'Hugo Nota', 'ativo', 156.68, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9834154ef7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4382', 'Ana Colaborador', 'concluido', 493.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9834154ef7', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7858', 'Bruno Colaborador', 'concluido', 458.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9834154ef7', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3462', 'Carla Colaborador', 'concluido', 434.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9834154ef7', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6993', 'Diego Colaborador', 'pendente', 309.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9834154ef7', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1218', 'Elena Colaborador', 'concluido', 372.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9834154ef7', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7577', 'Fábio Colaborador', 'pendente', 365.77, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9834154ef7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9676', 'Gisele Colaborador', 'ativo', 16.76, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9834154ef7', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1794', 'Hugo Colaborador', 'concluido', 157.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9834154ef7', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1348', 'Ana Valor', 'ativo', 353.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5567', 'Bruno Valor', 'cancelado', 485.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2936', 'Carla Valor', 'ativo', 49.36, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6062', 'Diego Valor', 'concluido', 340.62, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7877', 'Elena Valor', 'pendente', 218.77, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4848', 'Fábio Valor', 'ativo', 208.48, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9535', 'Gisele Valor', 'cancelado', 305.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6498', 'Hugo Valor', 'concluido', 484.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9834154ef7');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9084', 'Ana Centro', 'ativo', 170.84, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9508', 'Bruno Centro', 'ativo', 395.08, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7132', 'Carla Centro', 'ativo', 311.32, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9976', 'Diego Centro', 'ativo', 139.76, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4989', 'Elena Centro', 'pendente', 149.89, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4590', 'Fábio Centro', 'concluido', 155.9, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1351', 'Gisele Centro', 'cancelado', 23.51, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9834154ef7');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8822', 'Hugo Centro', 'concluido', 58.22, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9834154ef7');
