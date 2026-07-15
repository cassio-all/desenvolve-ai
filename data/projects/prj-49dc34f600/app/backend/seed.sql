-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-49dc34f600
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2048', 'Ana Nota', 'ativo', 160.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4097', 'Bruno Nota', 'pendente', 470.97, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6230', 'Carla Nota', 'concluido', 352.3, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3097', 'Diego Nota', 'pendente', 140.97, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6119', 'Elena Nota', 'cancelado', 11.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6120', 'Fábio Nota', 'ativo', 271.2, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9254', 'Gisele Nota', 'concluido', 232.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8317', 'Hugo Nota', 'pendente', 263.17, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-49dc34f600');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6667', 'Ana Colaborador', 'cancelado', 36.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-49dc34f600', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1132', 'Bruno Colaborador', 'ativo', 471.32, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-49dc34f600', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5019', 'Carla Colaborador', 'cancelado', 120.19, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-49dc34f600', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9022', 'Diego Colaborador', 'concluido', 350.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-49dc34f600', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4932', 'Elena Colaborador', 'ativo', 489.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-49dc34f600', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4776', 'Fábio Colaborador', 'ativo', 327.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-49dc34f600', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5197', 'Gisele Colaborador', 'pendente', 91.97, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-49dc34f600', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4851', 'Hugo Colaborador', 'cancelado', 488.51, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-49dc34f600', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8105', 'Ana Valor', 'pendente', 211.05, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9201', 'Bruno Valor', 'pendente', 122.01, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3527', 'Carla Valor', 'cancelado', 355.27, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6850', 'Diego Valor', 'concluido', 228.5, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7309', 'Elena Valor', 'pendente', 263.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7228', 'Fábio Valor', 'ativo', 462.28, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9249', 'Gisele Valor', 'pendente', 62.49, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4965', 'Hugo Valor', 'pendente', 349.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-49dc34f600');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1472', 'Ana Centro', 'ativo', 144.72, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5206', 'Bruno Centro', 'concluido', 332.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8350', 'Carla Centro', 'concluido', 183.5, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6041', 'Diego Centro', 'pendente', 500.41, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6701', 'Elena Centro', 'pendente', 277.01, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4870', 'Fábio Centro', 'concluido', 358.7, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4860', 'Gisele Centro', 'ativo', 118.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-49dc34f600');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4104', 'Hugo Centro', 'ativo', 301.04, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-49dc34f600');
