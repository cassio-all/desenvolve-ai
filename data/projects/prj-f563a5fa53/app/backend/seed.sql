-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f563a5fa53
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3330', 'Ana Nota', 'concluido', 203.3, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4006', 'Bruno Nota', 'concluido', 450.06, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7149', 'Carla Nota', 'pendente', 411.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6435', 'Diego Nota', 'cancelado', 44.35, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5419', 'Elena Nota', 'cancelado', 264.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7522', 'Fábio Nota', 'concluido', 145.22, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8076', 'Gisele Nota', 'ativo', 50.76, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1430', 'Hugo Nota', 'concluido', 324.3, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f563a5fa53');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8479', 'Ana Colaborador', 'cancelado', 374.79, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7839', 'Bruno Colaborador', 'cancelado', 288.39, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1021', 'Carla Colaborador', 'pendente', 380.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7626', 'Diego Colaborador', 'concluido', 86.26, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4353', 'Elena Colaborador', 'pendente', 453.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7887', 'Fábio Colaborador', 'cancelado', 258.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7317', 'Gisele Colaborador', 'pendente', 343.17, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7213', 'Hugo Colaborador', 'pendente', 282.13, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f563a5fa53', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1457', 'Ana Valor', 'pendente', 174.57, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6543', 'Bruno Valor', 'cancelado', 445.43, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3464', 'Carla Valor', 'ativo', 214.64, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3634', 'Diego Valor', 'concluido', 176.34, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5669', 'Elena Valor', 'pendente', 456.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3732', 'Fábio Valor', 'ativo', 77.32, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1860', 'Gisele Valor', 'ativo', 498.6, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7392', 'Hugo Valor', 'ativo', 93.92, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f563a5fa53');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2584', 'Ana Centro', 'ativo', 235.84, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7764', 'Bruno Centro', 'ativo', 367.64, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6062', 'Carla Centro', 'concluido', 300.62, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2794', 'Diego Centro', 'concluido', 487.94, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1348', 'Elena Centro', 'ativo', 163.48, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5358', 'Fábio Centro', 'concluido', 503.58, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1204', 'Gisele Centro', 'ativo', 92.04, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f563a5fa53');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3816', 'Hugo Centro', 'ativo', 178.16, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f563a5fa53');
