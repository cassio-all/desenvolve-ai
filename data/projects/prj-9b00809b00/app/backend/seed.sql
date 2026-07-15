-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9b00809b00
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6934', 'Ana Nota', 'concluido', 499.34, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9684', 'Bruno Nota', 'ativo', 106.84, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4233', 'Carla Nota', 'pendente', 202.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7270', 'Diego Nota', 'concluido', 182.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6980', 'Elena Nota', 'ativo', 179.8, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6503', 'Fábio Nota', 'cancelado', 335.03, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7936', 'Gisele Nota', 'ativo', 329.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6871', 'Hugo Nota', 'cancelado', 138.71, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9b00809b00');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6313', 'Ana Colaborador', 'pendente', 153.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9b00809b00', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9468', 'Bruno Colaborador', 'ativo', 164.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9b00809b00', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2172', 'Carla Colaborador', 'ativo', 81.72, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9b00809b00', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9281', 'Diego Colaborador', 'pendente', 72.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9b00809b00', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8628', 'Elena Colaborador', 'ativo', 466.28, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9b00809b00', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2334', 'Fábio Colaborador', 'concluido', 23.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9b00809b00', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9964', 'Gisele Colaborador', 'ativo', 289.64, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9b00809b00', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6851', 'Hugo Colaborador', 'cancelado', 418.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9b00809b00', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4801', 'Ana Valor', 'pendente', 68.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6067', 'Bruno Valor', 'cancelado', 70.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8603', 'Carla Valor', 'cancelado', 426.03, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3975', 'Diego Valor', 'cancelado', 79.75, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4540', 'Elena Valor', 'ativo', 235.4, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2981', 'Fábio Valor', 'pendente', 449.81, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3418', 'Gisele Valor', 'concluido', 44.18, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4725', 'Hugo Valor', 'pendente', 67.25, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9b00809b00');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4874', 'Ana Centro', 'concluido', 268.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1351', 'Bruno Centro', 'cancelado', 133.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1100', 'Carla Centro', 'ativo', 191.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7944', 'Diego Centro', 'ativo', 69.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3028', 'Elena Centro', 'ativo', 370.28, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1322', 'Fábio Centro', 'concluido', 483.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2004', 'Gisele Centro', 'ativo', 310.04, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9b00809b00');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8621', 'Hugo Centro', 'pendente', 366.21, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9b00809b00');
