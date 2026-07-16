-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7eebed4125
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5257', 'Ana Nota', 'pendente', 112.57, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4964', 'Bruno Nota', 'ativo', 269.64, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4343', 'Carla Nota', 'cancelado', 353.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2548', 'Diego Nota', 'ativo', 495.48, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2321', 'Elena Nota', 'pendente', 443.21, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5541', 'Fábio Nota', 'pendente', 425.41, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8172', 'Gisele Nota', 'ativo', 61.72, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5027', 'Hugo Nota', 'cancelado', 110.27, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7eebed4125');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4010', 'Ana Colaborador', 'concluido', 490.1, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7eebed4125', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6438', 'Bruno Colaborador', 'concluido', 124.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7eebed4125', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3327', 'Carla Colaborador', 'cancelado', 333.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7eebed4125', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1535', 'Diego Colaborador', 'cancelado', 195.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7eebed4125', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8414', 'Elena Colaborador', 'concluido', 344.14, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7eebed4125', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9027', 'Fábio Colaborador', 'cancelado', 500.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7eebed4125', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1955', 'Gisele Colaborador', 'cancelado', 379.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7eebed4125', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4980', 'Hugo Colaborador', 'ativo', 69.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7eebed4125', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6522', 'Ana Valor', 'concluido', 175.22, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6583', 'Bruno Valor', 'cancelado', 15.83, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1556', 'Carla Valor', 'ativo', 15.56, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4437', 'Diego Valor', 'pendente', 24.37, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6860', 'Elena Valor', 'ativo', 188.6, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8112', 'Fábio Valor', 'ativo', 471.12, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6322', 'Gisele Valor', 'concluido', 23.22, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6587', 'Hugo Valor', 'cancelado', 455.87, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7eebed4125');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6531', 'Ana Centro', 'cancelado', 125.31, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2347', 'Bruno Centro', 'cancelado', 293.47, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7661', 'Carla Centro', 'pendente', 296.61, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8335', 'Diego Centro', 'cancelado', 53.35, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9223', 'Elena Centro', 'cancelado', 82.23, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9075', 'Fábio Centro', 'cancelado', 310.75, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7570', 'Gisele Centro', 'concluido', 65.7, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7eebed4125');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8769', 'Hugo Centro', 'pendente', 107.69, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7eebed4125');
