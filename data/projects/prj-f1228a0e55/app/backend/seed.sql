-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f1228a0e55
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9546', 'Ana Nota', 'concluido', 155.46, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4334', 'Bruno Nota', 'concluido', 503.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2739', 'Carla Nota', 'cancelado', 437.39, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9061', 'Diego Nota', 'pendente', 330.61, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3930', 'Elena Nota', 'concluido', 369.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7670', 'Fábio Nota', 'concluido', 276.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9974', 'Gisele Nota', 'concluido', 309.74, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2307', 'Hugo Nota', 'cancelado', 213.07, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f1228a0e55');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5217', 'Ana Colaborador', 'pendente', 42.17, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9161', 'Bruno Colaborador', 'pendente', 331.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7829', 'Carla Colaborador', 'pendente', 428.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2476', 'Diego Colaborador', 'ativo', 94.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3225', 'Elena Colaborador', 'pendente', 72.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4828', 'Fábio Colaborador', 'ativo', 158.28, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8048', 'Gisele Colaborador', 'ativo', 50.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8468', 'Hugo Colaborador', 'ativo', 444.68, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f1228a0e55', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6206', 'Ana Valor', 'concluido', 282.06, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3299', 'Bruno Valor', 'cancelado', 62.99, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8945', 'Carla Valor', 'pendente', 169.45, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9328', 'Diego Valor', 'ativo', 323.28, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2670', 'Elena Valor', 'concluido', 486.7, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7770', 'Fábio Valor', 'concluido', 467.7, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5188', 'Gisele Valor', 'ativo', 11.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3305', 'Hugo Valor', 'pendente', 363.05, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f1228a0e55');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2962', 'Ana Centro', 'concluido', 109.62, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7932', 'Bruno Centro', 'ativo', 149.32, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8547', 'Carla Centro', 'cancelado', 345.47, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3710', 'Diego Centro', 'concluido', 327.1, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6433', 'Elena Centro', 'pendente', 434.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8297', 'Fábio Centro', 'pendente', 152.97, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5822', 'Gisele Centro', 'concluido', 308.22, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f1228a0e55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9153', 'Hugo Centro', 'pendente', 211.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f1228a0e55');
