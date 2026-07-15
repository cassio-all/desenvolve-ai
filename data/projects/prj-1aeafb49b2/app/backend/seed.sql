-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1aeafb49b2
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1142', 'Ana Nota', 'concluido', 261.42, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5298', 'Bruno Nota', 'concluido', 402.98, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5701', 'Carla Nota', 'pendente', 387.01, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9020', 'Diego Nota', 'ativo', 430.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6617', 'Elena Nota', 'pendente', 66.17, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8532', 'Fábio Nota', 'ativo', 465.32, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7026', 'Gisele Nota', 'concluido', 310.26, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8977', 'Hugo Nota', 'pendente', 159.77, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1aeafb49b2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5000', 'Ana Colaborador', 'ativo', 240.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9546', 'Bruno Colaborador', 'concluido', 15.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8799', 'Carla Colaborador', 'cancelado', 197.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1301', 'Diego Colaborador', 'pendente', 103.01, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1589', 'Elena Colaborador', 'pendente', 95.89, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9152', 'Fábio Colaborador', 'ativo', 171.52, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6139', 'Gisele Colaborador', 'cancelado', 111.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5578', 'Hugo Colaborador', 'concluido', 365.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1aeafb49b2', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9194', 'Ana Valor', 'concluido', 481.94, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1603', 'Bruno Valor', 'cancelado', 366.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3001', 'Carla Valor', 'pendente', 410.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8741', 'Diego Valor', 'pendente', 167.41, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6924', 'Elena Valor', 'ativo', 419.24, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7187', 'Fábio Valor', 'cancelado', 331.87, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1964', 'Gisele Valor', 'ativo', 479.64, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9048', 'Hugo Valor', 'ativo', 380.48, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1aeafb49b2');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1144', 'Ana Centro', 'ativo', 121.44, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4485', 'Bruno Centro', 'pendente', 64.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2476', 'Carla Centro', 'ativo', 354.76, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1864', 'Diego Centro', 'ativo', 268.64, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1083', 'Elena Centro', 'cancelado', 200.83, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7000', 'Fábio Centro', 'ativo', 290.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2224', 'Gisele Centro', 'ativo', 122.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6556', 'Hugo Centro', 'ativo', 495.56, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1aeafb49b2');
