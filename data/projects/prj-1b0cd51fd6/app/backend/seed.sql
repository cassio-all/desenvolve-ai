-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1b0cd51fd6
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9611', 'Ana Nota', 'cancelado', 366.11, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7914', 'Bruno Nota', 'concluido', 79.14, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5960', 'Carla Nota', 'ativo', 509.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7567', 'Diego Nota', 'cancelado', 125.67, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6242', 'Elena Nota', 'concluido', 402.42, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5830', 'Fábio Nota', 'concluido', 308.3, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3390', 'Gisele Nota', 'concluido', 93.9, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9421', 'Hugo Nota', 'pendente', 454.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1634', 'Ana Colaborador', 'concluido', 306.34, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6900', 'Bruno Colaborador', 'ativo', 129.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5706', 'Carla Colaborador', 'concluido', 67.06, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6553', 'Diego Colaborador', 'pendente', 105.53, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5066', 'Elena Colaborador', 'concluido', 460.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6955', 'Fábio Colaborador', 'cancelado', 19.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2227', 'Gisele Colaborador', 'cancelado', 442.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7648', 'Hugo Colaborador', 'ativo', 336.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1b0cd51fd6', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4948', 'Ana Valor', 'ativo', 399.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9137', 'Bruno Valor', 'pendente', 141.37, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7337', 'Carla Valor', 'pendente', 83.37, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5322', 'Diego Valor', 'concluido', 233.22, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1477', 'Elena Valor', 'pendente', 224.77, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1015', 'Fábio Valor', 'cancelado', 120.15, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2189', 'Gisele Valor', 'pendente', 81.89, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4935', 'Hugo Valor', 'cancelado', 169.35, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7840', 'Ana Centro', 'ativo', 308.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9445', 'Bruno Centro', 'pendente', 404.45, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4609', 'Carla Centro', 'pendente', 326.09, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8053', 'Diego Centro', 'pendente', 320.53, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4526', 'Elena Centro', 'concluido', 315.26, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6872', 'Fábio Centro', 'ativo', 368.72, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2619', 'Gisele Centro', 'cancelado', 406.19, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7365', 'Hugo Centro', 'pendente', 233.65, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-1b0cd51fd6');
