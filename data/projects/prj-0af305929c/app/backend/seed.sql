-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0af305929c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3554', 'Ana Nota', 'concluido', 95.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9536', 'Bruno Nota', 'ativo', 195.36, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8444', 'Carla Nota', 'ativo', 194.44, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4637', 'Diego Nota', 'pendente', 476.37, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1663', 'Elena Nota', 'cancelado', 136.63, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7716', 'Fábio Nota', 'ativo', 217.16, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9696', 'Gisele Nota', 'ativo', 316.96, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6193', 'Hugo Nota', 'pendente', 31.93, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0af305929c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2790', 'Ana Colaborador', 'concluido', 397.9, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0af305929c', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5885', 'Bruno Colaborador', 'pendente', 468.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0af305929c', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2931', 'Carla Colaborador', 'cancelado', 189.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0af305929c', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9961', 'Diego Colaborador', 'pendente', 339.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0af305929c', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1626', 'Elena Colaborador', 'concluido', 246.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0af305929c', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8829', 'Fábio Colaborador', 'pendente', 328.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0af305929c', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8286', 'Gisele Colaborador', 'concluido', 222.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0af305929c', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6121', 'Hugo Colaborador', 'pendente', 341.21, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0af305929c', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8100', 'Ana Valor', 'ativo', 351.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1561', 'Bruno Valor', 'pendente', 225.61, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7274', 'Carla Valor', 'concluido', 252.74, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4425', 'Diego Valor', 'pendente', 294.25, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6309', 'Elena Valor', 'pendente', 83.09, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6506', 'Fábio Valor', 'concluido', 295.06, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8903', 'Gisele Valor', 'cancelado', 99.03, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9960', 'Hugo Valor', 'ativo', 339.6, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0af305929c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6207', 'Ana Centro', 'cancelado', 392.07, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3243', 'Bruno Centro', 'cancelado', 362.43, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3077', 'Carla Centro', 'pendente', 360.77, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6533', 'Diego Centro', 'pendente', 245.33, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2949', 'Elena Centro', 'pendente', 169.49, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3242', 'Fábio Centro', 'concluido', 22.42, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3282', 'Gisele Centro', 'concluido', 262.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0af305929c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9895', 'Hugo Centro', 'cancelado', 138.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0af305929c');
