-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-aa32af79c3
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6287', 'Ana Nota', 'cancelado', 392.87, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5791', 'Bruno Nota', 'cancelado', 177.91, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7533', 'Carla Nota', 'pendente', 335.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3553', 'Diego Nota', 'pendente', 395.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5017', 'Elena Nota', 'pendente', 230.17, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8845', 'Fábio Nota', 'pendente', 38.45, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6768', 'Gisele Nota', 'ativo', 87.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6646', 'Hugo Nota', 'concluido', 316.46, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-aa32af79c3');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1151', 'Ana Colaborador', 'cancelado', 461.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6652', 'Bruno Colaborador', 'ativo', 356.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5982', 'Carla Colaborador', 'concluido', 79.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5586', 'Diego Colaborador', 'concluido', 125.86, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9802', 'Elena Colaborador', 'concluido', 18.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8042', 'Fábio Colaborador', 'concluido', 90.42, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6096', 'Gisele Colaborador', 'ativo', 210.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1992', 'Hugo Colaborador', 'ativo', 119.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-aa32af79c3', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6143', 'Ana Valor', 'cancelado', 141.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3061', 'Bruno Valor', 'pendente', 310.61, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4850', 'Carla Valor', 'concluido', 148.5, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3315', 'Diego Valor', 'cancelado', 433.15, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1269', 'Elena Valor', 'pendente', 442.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3819', 'Fábio Valor', 'cancelado', 408.19, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8112', 'Gisele Valor', 'ativo', 71.12, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9248', 'Hugo Valor', 'ativo', 422.48, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-aa32af79c3');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5095', 'Ana Centro', 'cancelado', 320.95, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6233', 'Bruno Centro', 'pendente', 32.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3653', 'Carla Centro', 'pendente', 76.53, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3652', 'Diego Centro', 'ativo', 166.52, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7279', 'Elena Centro', 'cancelado', 22.79, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6926', 'Fábio Centro', 'concluido', 109.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5825', 'Gisele Centro', 'pendente', 168.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-aa32af79c3');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2764', 'Hugo Centro', 'ativo', 327.64, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-aa32af79c3');
