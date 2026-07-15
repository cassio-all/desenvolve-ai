-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-91f5152562
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1807', 'Ana Nota', 'cancelado', 498.07, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5393', 'Bruno Nota', 'pendente', 373.93, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7111', 'Carla Nota', 'cancelado', 161.11, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6563', 'Diego Nota', 'cancelado', 185.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4932', 'Elena Nota', 'ativo', 259.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1318', 'Fábio Nota', 'concluido', 163.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9746', 'Gisele Nota', 'concluido', 147.46, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5607', 'Hugo Nota', 'cancelado', 416.07, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-91f5152562');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3071', 'Ana Colaborador', 'cancelado', 270.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-91f5152562', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5558', 'Bruno Colaborador', 'concluido', 265.58, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-91f5152562', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6485', 'Carla Colaborador', 'pendente', 194.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-91f5152562', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7617', 'Diego Colaborador', 'pendente', 146.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-91f5152562', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6156', 'Elena Colaborador', 'ativo', 21.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-91f5152562', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6794', 'Fábio Colaborador', 'concluido', 97.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-91f5152562', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7763', 'Gisele Colaborador', 'cancelado', 367.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-91f5152562', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1808', 'Hugo Colaborador', 'ativo', 48.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-91f5152562', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5709', 'Ana Valor', 'pendente', 347.09, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2355', 'Bruno Valor', 'cancelado', 343.55, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3633', 'Carla Valor', 'pendente', 216.33, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6993', 'Diego Valor', 'pendente', 289.93, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4531', 'Elena Valor', 'cancelado', 175.31, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3593', 'Fábio Valor', 'pendente', 495.93, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9948', 'Gisele Valor', 'ativo', 279.48, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4091', 'Hugo Valor', 'cancelado', 100.91, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-91f5152562');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7633', 'Ana Centro', 'pendente', 116.33, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2543', 'Bruno Centro', 'cancelado', 305.43, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4200', 'Carla Centro', 'ativo', 502.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4377', 'Diego Centro', 'pendente', 53.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7341', 'Elena Centro', 'pendente', 173.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8814', 'Fábio Centro', 'concluido', 28.14, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8850', 'Gisele Centro', 'concluido', 438.5, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-91f5152562');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9556', 'Hugo Centro', 'ativo', 85.56, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-91f5152562');
