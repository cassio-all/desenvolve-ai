-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6e0b229c2f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9367', 'Ana Nota', 'cancelado', 143.67, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7388', 'Bruno Nota', 'ativo', 203.88, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1247', 'Carla Nota', 'cancelado', 112.47, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9848', 'Diego Nota', 'ativo', 328.48, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8501', 'Elena Nota', 'pendente', 285.01, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3516', 'Fábio Nota', 'ativo', 345.16, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3853', 'Gisele Nota', 'pendente', 48.53, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9132', 'Hugo Nota', 'ativo', 131.32, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6e0b229c2f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2255', 'Ana Colaborador', 'cancelado', 32.55, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5677', 'Bruno Colaborador', 'pendente', 86.77, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3164', 'Carla Colaborador', 'ativo', 151.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7336', 'Diego Colaborador', 'ativo', 363.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6953', 'Elena Colaborador', 'pendente', 19.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7846', 'Fábio Colaborador', 'concluido', 258.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1467', 'Gisele Colaborador', 'cancelado', 424.67, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6318', 'Hugo Colaborador', 'concluido', 123.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6e0b229c2f', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2153', 'Ana Valor', 'pendente', 281.53, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8240', 'Bruno Valor', 'ativo', 332.4, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4406', 'Carla Valor', 'concluido', 174.06, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6508', 'Diego Valor', 'ativo', 435.08, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4652', 'Elena Valor', 'ativo', 356.52, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2761', 'Fábio Valor', 'pendente', 197.61, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9214', 'Gisele Valor', 'concluido', 122.14, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2826', 'Hugo Valor', 'concluido', 428.26, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6e0b229c2f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8254', 'Ana Centro', 'concluido', 402.54, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5218', 'Bruno Centro', 'concluido', 222.18, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5723', 'Carla Centro', 'cancelado', 67.23, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7386', 'Diego Centro', 'concluido', 283.86, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3309', 'Elena Centro', 'pendente', 83.09, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9337', 'Fábio Centro', 'pendente', 103.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7556', 'Gisele Centro', 'ativo', 255.56, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6631', 'Hugo Centro', 'cancelado', 206.31, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6e0b229c2f');
