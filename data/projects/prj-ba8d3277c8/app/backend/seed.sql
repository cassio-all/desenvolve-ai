-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ba8d3277c8
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8693', 'Ana Nota', 'pendente', 176.93, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8438', 'Bruno Nota', 'concluido', 454.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1592', 'Carla Nota', 'ativo', 145.92, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4915', 'Diego Nota', 'cancelado', 389.15, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4724', 'Elena Nota', 'ativo', 477.24, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4612', 'Fábio Nota', 'ativo', 296.12, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6767', 'Gisele Nota', 'cancelado', 57.67, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2246', 'Hugo Nota', 'concluido', 422.46, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ba8d3277c8');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8360', 'Ana Colaborador', 'ativo', 473.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7236', 'Bruno Colaborador', 'ativo', 242.36, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5339', 'Carla Colaborador', 'cancelado', 193.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9807', 'Diego Colaborador', 'cancelado', 498.07, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5787', 'Elena Colaborador', 'cancelado', 197.87, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1297', 'Fábio Colaborador', 'pendente', 142.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7258', 'Gisele Colaborador', 'concluido', 112.58, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7712', 'Hugo Colaborador', 'ativo', 147.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ba8d3277c8', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2817', 'Ana Valor', 'pendente', 338.17, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4184', 'Bruno Valor', 'ativo', 131.84, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2839', 'Carla Valor', 'cancelado', 178.39, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7741', 'Diego Valor', 'pendente', 267.41, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7371', 'Elena Valor', 'cancelado', 143.71, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2430', 'Fábio Valor', 'concluido', 34.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7116', 'Gisele Valor', 'ativo', 111.16, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3305', 'Hugo Valor', 'pendente', 243.05, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ba8d3277c8');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3452', 'Ana Centro', 'ativo', 324.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4756', 'Bruno Centro', 'ativo', 457.56, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5416', 'Carla Centro', 'ativo', 454.16, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1444', 'Diego Centro', 'ativo', 54.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6303', 'Elena Centro', 'cancelado', 23.03, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1367', 'Fábio Centro', 'cancelado', 373.67, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6346', 'Gisele Centro', 'concluido', 213.46, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8510', 'Hugo Centro', 'concluido', 295.1, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ba8d3277c8');
