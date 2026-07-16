-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6252fdc3de
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1497', 'Ana Nota', 'pendente', 474.97, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6406', 'Bruno Nota', 'concluido', 254.06, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3696', 'Carla Nota', 'ativo', 476.96, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7578', 'Diego Nota', 'concluido', 375.78, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4779', 'Elena Nota', 'cancelado', 407.79, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9318', 'Fábio Nota', 'concluido', 123.18, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1792', 'Gisele Nota', 'ativo', 17.92, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3643', 'Hugo Nota', 'cancelado', 256.43, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-6252fdc3de');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9362', 'Ana Colaborador', 'concluido', 313.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4870', 'Bruno Colaborador', 'concluido', 118.7, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6732', 'Carla Colaborador', 'ativo', 427.32, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4980', 'Diego Colaborador', 'ativo', 209.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5512', 'Elena Colaborador', 'ativo', 505.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2249', 'Fábio Colaborador', 'pendente', 22.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6970', 'Gisele Colaborador', 'concluido', 299.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6680', 'Hugo Colaborador', 'ativo', 336.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6252fdc3de', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4900', 'Ana Valor', 'ativo', 429.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7549', 'Bruno Valor', 'pendente', 325.49, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8428', 'Carla Valor', 'ativo', 364.28, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1373', 'Diego Valor', 'pendente', 33.73, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6001', 'Elena Valor', 'pendente', 90.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4333', 'Fábio Valor', 'pendente', 353.33, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4151', 'Gisele Valor', 'cancelado', 61.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9741', 'Hugo Valor', 'pendente', 417.41, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-6252fdc3de');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9129', 'Ana Centro', 'pendente', 411.29, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2091', 'Bruno Centro', 'cancelado', 310.91, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5847', 'Carla Centro', 'cancelado', 478.47, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7347', 'Diego Centro', 'cancelado', 413.47, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3296', 'Elena Centro', 'ativo', 302.96, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1391', 'Fábio Centro', 'cancelado', 353.91, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2537', 'Gisele Centro', 'pendente', 205.37, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-6252fdc3de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9980', 'Hugo Centro', 'ativo', 149.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-6252fdc3de');
