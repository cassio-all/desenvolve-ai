-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d900da1021
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5785', 'Ana Nota', 'pendente', 267.85, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9292', 'Bruno Nota', 'ativo', 452.92, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7063', 'Carla Nota', 'cancelado', 20.63, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4816', 'Diego Nota', 'ativo', 298.16, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5121', 'Elena Nota', 'pendente', 321.21, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1574', 'Fábio Nota', 'concluido', 365.74, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7302', 'Gisele Nota', 'concluido', 243.02, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6732', 'Hugo Nota', 'ativo', 447.32, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d900da1021');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5924', 'Ana Colaborador', 'ativo', 189.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d900da1021', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3552', 'Bruno Colaborador', 'ativo', 465.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d900da1021', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4874', 'Carla Colaborador', 'concluido', 448.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d900da1021', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4499', 'Diego Colaborador', 'cancelado', 204.99, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d900da1021', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3996', 'Elena Colaborador', 'ativo', 349.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d900da1021', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9879', 'Fábio Colaborador', 'cancelado', 128.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d900da1021', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1573', 'Gisele Colaborador', 'pendente', 65.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d900da1021', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2612', 'Hugo Colaborador', 'ativo', 146.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d900da1021', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3406', 'Ana Valor', 'concluido', 54.06, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3067', 'Bruno Valor', 'cancelado', 300.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5267', 'Carla Valor', 'cancelado', 222.67, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8377', 'Diego Valor', 'pendente', 503.77, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8609', 'Elena Valor', 'pendente', 36.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4751', 'Fábio Valor', 'cancelado', 167.51, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7230', 'Gisele Valor', 'concluido', 272.3, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8451', 'Hugo Valor', 'cancelado', 44.51, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d900da1021');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9606', 'Ana Centro', 'concluido', 16.06, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1294', 'Bruno Centro', 'concluido', 322.94, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9420', 'Carla Centro', 'ativo', 304.2, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9397', 'Diego Centro', 'pendente', 343.97, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6155', 'Elena Centro', 'cancelado', 451.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5019', 'Fábio Centro', 'cancelado', 200.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3025', 'Gisele Centro', 'pendente', 40.25, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d900da1021');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6504', 'Hugo Centro', 'ativo', 125.04, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d900da1021');
