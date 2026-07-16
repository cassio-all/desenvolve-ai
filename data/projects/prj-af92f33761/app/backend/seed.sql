-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-af92f33761
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5676', 'Ana Nota', 'ativo', 436.76, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5716', 'Bruno Nota', 'ativo', 107.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4703', 'Carla Nota', 'cancelado', 17.03, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2912', 'Diego Nota', 'ativo', 119.12, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4921', 'Elena Nota', 'pendente', 279.21, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2065', 'Fábio Nota', 'pendente', 430.65, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6866', 'Gisele Nota', 'concluido', 338.66, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2784', 'Hugo Nota', 'ativo', 437.84, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-af92f33761');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2146', 'Ana Colaborador', 'concluido', 231.46, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-af92f33761', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6681', 'Bruno Colaborador', 'pendente', 56.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-af92f33761', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5396', 'Carla Colaborador', 'ativo', 283.96, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-af92f33761', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2559', 'Diego Colaborador', 'cancelado', 365.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-af92f33761', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1341', 'Elena Colaborador', 'pendente', 283.41, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-af92f33761', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3299', 'Fábio Colaborador', 'cancelado', 172.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-af92f33761', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2545', 'Gisele Colaborador', 'pendente', 495.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-af92f33761', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4603', 'Hugo Colaborador', 'cancelado', 216.03, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-af92f33761', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4056', 'Ana Valor', 'ativo', 150.56, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9984', 'Bruno Valor', 'ativo', 459.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5225', 'Carla Valor', 'pendente', 32.25, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2491', 'Diego Valor', 'cancelado', 144.91, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3959', 'Elena Valor', 'cancelado', 349.59, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2183', 'Fábio Valor', 'cancelado', 151.83, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7724', 'Gisele Valor', 'ativo', 397.24, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2699', 'Hugo Valor', 'cancelado', 86.99, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-af92f33761');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6495', 'Ana Centro', 'cancelado', 364.95, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6481', 'Bruno Centro', 'pendente', 124.81, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9096', 'Carla Centro', 'ativo', 210.96, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4605', 'Diego Centro', 'pendente', 376.05, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6021', 'Elena Centro', 'pendente', 160.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3751', 'Fábio Centro', 'cancelado', 177.51, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3231', 'Gisele Centro', 'cancelado', 82.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-af92f33761');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5880', 'Hugo Centro', 'ativo', 68.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-af92f33761');
