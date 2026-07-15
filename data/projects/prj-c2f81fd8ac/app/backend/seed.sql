-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c2f81fd8ac
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5401', 'Ana Nota', 'pendente', 454.01, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2470', 'Bruno Nota', 'concluido', 134.7, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9090', 'Carla Nota', 'concluido', 400.9, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2352', 'Diego Nota', 'ativo', 393.52, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8519', 'Elena Nota', 'cancelado', 185.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5597', 'Fábio Nota', 'pendente', 445.97, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6299', 'Gisele Nota', 'cancelado', 192.99, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3229', 'Hugo Nota', 'pendente', 62.29, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6561', 'Ana Colaborador', 'pendente', 295.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4189', 'Bruno Colaborador', 'pendente', 121.89, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4933', 'Carla Colaborador', 'pendente', 329.33, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4930', 'Diego Colaborador', 'concluido', 259.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2120', 'Elena Colaborador', 'ativo', 171.2, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5723', 'Fábio Colaborador', 'cancelado', 327.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7963', 'Gisele Colaborador', 'cancelado', 219.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8148', 'Hugo Colaborador', 'ativo', 491.48, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c2f81fd8ac', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2601', 'Ana Valor', 'pendente', 506.01, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6595', 'Bruno Valor', 'cancelado', 325.95, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8091', 'Carla Valor', 'cancelado', 390.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1267', 'Diego Valor', 'cancelado', 12.67, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3206', 'Elena Valor', 'concluido', 112.06, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1002', 'Fábio Valor', 'concluido', 40.02, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2670', 'Gisele Valor', 'concluido', 156.7, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9872', 'Hugo Valor', 'ativo', 338.72, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6122', 'Ana Centro', 'concluido', 31.22, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8751', 'Bruno Centro', 'cancelado', 187.51, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1283', 'Carla Centro', 'cancelado', 492.83, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3166', 'Diego Centro', 'concluido', 441.66, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5268', 'Elena Centro', 'ativo', 422.68, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9507', 'Fábio Centro', 'cancelado', 185.07, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6659', 'Gisele Centro', 'cancelado', 426.59, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1169', 'Hugo Centro', 'pendente', 101.69, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c2f81fd8ac');
