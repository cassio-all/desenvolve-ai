-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-744e58efb5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3499', 'Ana Nota', 'cancelado', 454.99, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6088', 'Bruno Nota', 'ativo', 150.88, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5712', 'Carla Nota', 'ativo', 57.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9946', 'Diego Nota', 'concluido', 369.46, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7341', 'Elena Nota', 'pendente', 463.41, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8070', 'Fábio Nota', 'concluido', 230.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9270', 'Gisele Nota', 'concluido', 362.7, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4458', 'Hugo Nota', 'concluido', 324.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-744e58efb5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4993', 'Ana Colaborador', 'pendente', 299.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-744e58efb5', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2198', 'Bruno Colaborador', 'concluido', 401.98, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-744e58efb5', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9342', 'Carla Colaborador', 'concluido', 263.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-744e58efb5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1446', 'Diego Colaborador', 'concluido', 144.46, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-744e58efb5', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5201', 'Elena Colaborador', 'pendente', 322.01, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-744e58efb5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4703', 'Fábio Colaborador', 'cancelado', 17.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-744e58efb5', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3109', 'Gisele Colaborador', 'pendente', 151.09, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-744e58efb5', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8689', 'Hugo Colaborador', 'pendente', 26.89, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-744e58efb5', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5046', 'Ana Valor', 'concluido', 60.46, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8496', 'Bruno Valor', 'ativo', 504.96, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6688', 'Carla Valor', 'ativo', 286.88, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3780', 'Diego Valor', 'ativo', 477.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2277', 'Elena Valor', 'pendente', 362.77, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6526', 'Fábio Valor', 'concluido', 365.26, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3792', 'Gisele Valor', 'ativo', 127.92, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8152', 'Hugo Valor', 'ativo', 61.52, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-744e58efb5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4463', 'Ana Centro', 'cancelado', 54.63, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8545', 'Bruno Centro', 'pendente', 295.45, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4330', 'Carla Centro', 'concluido', 73.3, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9994', 'Diego Centro', 'concluido', 309.94, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6558', 'Elena Centro', 'concluido', 195.58, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5104', 'Fábio Centro', 'ativo', 21.04, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4056', 'Gisele Centro', 'ativo', 150.56, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-744e58efb5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4356', 'Hugo Centro', 'ativo', 153.56, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-744e58efb5');
