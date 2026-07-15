-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0d9f7468bb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6681', 'Ana Nota', 'pendente', 276.81, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9221', 'Bruno Nota', 'pendente', 282.21, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8497', 'Carla Nota', 'pendente', 504.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5955', 'Diego Nota', 'cancelado', 59.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7128', 'Elena Nota', 'ativo', 391.28, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8470', 'Fábio Nota', 'concluido', 164.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5354', 'Gisele Nota', 'concluido', 123.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2012', 'Hugo Nota', 'ativo', 280.12, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0d9f7468bb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9079', 'Ana Colaborador', 'cancelado', 280.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1792', 'Bruno Colaborador', 'ativo', 17.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5944', 'Carla Colaborador', 'ativo', 279.44, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8719', 'Diego Colaborador', 'cancelado', 267.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2039', 'Elena Colaborador', 'cancelado', 110.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5106', 'Fábio Colaborador', 'concluido', 311.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5139', 'Gisele Colaborador', 'cancelado', 21.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2397', 'Hugo Colaborador', 'pendente', 173.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0d9f7468bb', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1123', 'Ana Valor', 'cancelado', 31.23, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7419', 'Bruno Valor', 'cancelado', 234.19, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9091', 'Carla Valor', 'cancelado', 150.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8653', 'Diego Valor', 'pendente', 256.53, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8380', 'Elena Valor', 'ativo', 103.8, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7228', 'Fábio Valor', 'ativo', 492.28, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3009', 'Gisele Valor', 'pendente', 300.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1164', 'Hugo Valor', 'ativo', 451.64, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0d9f7468bb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6215', 'Ana Centro', 'cancelado', 402.15, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8701', 'Bruno Centro', 'pendente', 347.01, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3420', 'Carla Centro', 'ativo', 474.2, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4715', 'Diego Centro', 'cancelado', 357.15, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6088', 'Elena Centro', 'ativo', 90.88, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8043', 'Fábio Centro', 'cancelado', 400.43, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3614', 'Gisele Centro', 'concluido', 206.14, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2502', 'Hugo Centro', 'concluido', 105.02, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0d9f7468bb');
