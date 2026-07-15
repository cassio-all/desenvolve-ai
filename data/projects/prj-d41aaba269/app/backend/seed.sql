-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d41aaba269
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5573', 'Ana Nota', 'pendente', 355.73, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9996', 'Bruno Nota', 'ativo', 489.96, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7709', 'Carla Nota', 'pendente', 217.09, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5709', 'Diego Nota', 'pendente', 197.09, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7832', 'Elena Nota', 'ativo', 78.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9690', 'Fábio Nota', 'concluido', 186.9, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8695', 'Gisele Nota', 'cancelado', 456.95, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3340', 'Hugo Nota', 'ativo', 23.4, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d41aaba269');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5891', 'Ana Colaborador', 'cancelado', 348.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d41aaba269', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2345', 'Bruno Colaborador', 'pendente', 383.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d41aaba269', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5478', 'Carla Colaborador', 'concluido', 284.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d41aaba269', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7251', 'Diego Colaborador', 'cancelado', 102.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d41aaba269', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7387', 'Elena Colaborador', 'cancelado', 443.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d41aaba269', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7571', 'Fábio Colaborador', 'cancelado', 235.71, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d41aaba269', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9815', 'Gisele Colaborador', 'cancelado', 48.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d41aaba269', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6870', 'Hugo Colaborador', 'concluido', 318.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d41aaba269', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9718', 'Ana Valor', 'concluido', 257.18, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6612', 'Bruno Valor', 'ativo', 86.12, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1776', 'Carla Valor', 'ativo', 477.76, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5953', 'Diego Valor', 'pendente', 509.53, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3664', 'Elena Valor', 'ativo', 456.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5853', 'Fábio Valor', 'pendente', 148.53, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5179', 'Gisele Valor', 'cancelado', 321.79, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9368', 'Hugo Valor', 'ativo', 33.68, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d41aaba269');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7893', 'Ana Centro', 'pendente', 18.93, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4770', 'Bruno Centro', 'concluido', 97.7, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8570', 'Carla Centro', 'concluido', 165.7, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5697', 'Diego Centro', 'pendente', 316.97, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7743', 'Elena Centro', 'cancelado', 17.43, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5386', 'Fábio Centro', 'concluido', 23.86, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6913', 'Gisele Centro', 'pendente', 99.13, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d41aaba269');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1820', 'Hugo Centro', 'ativo', 78.2, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d41aaba269');
