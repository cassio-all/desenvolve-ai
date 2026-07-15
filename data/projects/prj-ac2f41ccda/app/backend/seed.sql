-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ac2f41ccda
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2897', 'Ana Nota', 'pendente', 78.97, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9341', 'Bruno Nota', 'pendente', 373.41, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5394', 'Carla Nota', 'concluido', 373.94, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5904', 'Diego Nota', 'ativo', 359.04, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9138', 'Elena Nota', 'concluido', 461.38, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5506', 'Fábio Nota', 'concluido', 345.06, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6867', 'Gisele Nota', 'cancelado', 498.67, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5793', 'Hugo Nota', 'pendente', 497.93, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ac2f41ccda');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9701', 'Ana Colaborador', 'pendente', 437.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6435', 'Bruno Colaborador', 'cancelado', 34.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8710', 'Carla Colaborador', 'concluido', 477.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8722', 'Diego Colaborador', 'concluido', 237.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1993', 'Elena Colaborador', 'pendente', 169.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7664', 'Fábio Colaborador', 'ativo', 56.64, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2173', 'Gisele Colaborador', 'pendente', 191.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1658', 'Hugo Colaborador', 'concluido', 396.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ac2f41ccda', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4924', 'Ana Valor', 'ativo', 289.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2214', 'Bruno Valor', 'concluido', 162.14, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6762', 'Carla Valor', 'concluido', 447.62, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9321', 'Diego Valor', 'pendente', 263.21, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4263', 'Elena Valor', 'cancelado', 42.63, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7783', 'Fábio Valor', 'cancelado', 247.83, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4110', 'Gisele Valor', 'concluido', 71.1, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8403', 'Hugo Valor', 'cancelado', 64.03, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ac2f41ccda');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9474', 'Ana Centro', 'concluido', 504.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8194', 'Bruno Centro', 'concluido', 411.94, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6875', 'Carla Centro', 'cancelado', 378.75, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5237', 'Diego Centro', 'pendente', 222.37, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3519', 'Elena Centro', 'cancelado', 345.19, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1993', 'Fábio Centro', 'pendente', 169.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6977', 'Gisele Centro', 'pendente', 329.77, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4913', 'Hugo Centro', 'pendente', 169.13, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ac2f41ccda');
