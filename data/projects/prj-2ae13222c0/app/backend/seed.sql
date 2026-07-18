-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2ae13222c0
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1374', 'Ana Nota', 'concluido', 293.74, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2183', 'Bruno Nota', 'cancelado', 111.83, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6581', 'Carla Nota', 'pendente', 125.81, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2422', 'Diego Nota', 'concluido', 344.22, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4650', 'Elena Nota', 'concluido', 196.5, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3078', 'Fábio Nota', 'concluido', 490.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1203', 'Gisele Nota', 'cancelado', 252.03, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2026', 'Hugo Nota', 'concluido', 440.26, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2ae13222c0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3742', 'Ana Colaborador', 'concluido', 257.42, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2391', 'Bruno Colaborador', 'cancelado', 383.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4208', 'Carla Colaborador', 'ativo', 392.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1868', 'Diego Colaborador', 'ativo', 318.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3056', 'Elena Colaborador', 'ativo', 440.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9967', 'Fábio Colaborador', 'cancelado', 179.67, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9773', 'Gisele Colaborador', 'pendente', 487.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1905', 'Hugo Colaborador', 'pendente', 379.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2ae13222c0', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5484', 'Ana Valor', 'ativo', 394.84, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7069', 'Bruno Valor', 'pendente', 20.69, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9340', 'Carla Valor', 'ativo', 123.4, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4014', 'Diego Valor', 'concluido', 50.14, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6012', 'Elena Valor', 'ativo', 360.12, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1914', 'Fábio Valor', 'concluido', 379.14, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3205', 'Gisele Valor', 'pendente', 472.05, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2858', 'Hugo Valor', 'concluido', 58.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2ae13222c0');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3543', 'Ana Centro', 'cancelado', 445.43, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1753', 'Bruno Centro', 'pendente', 437.53, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9054', 'Carla Centro', 'concluido', 290.54, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5730', 'Diego Centro', 'concluido', 127.3, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1099', 'Elena Centro', 'cancelado', 50.99, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2948', 'Fábio Centro', 'ativo', 109.48, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6692', 'Gisele Centro', 'ativo', 266.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2ae13222c0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2737', 'Hugo Centro', 'pendente', 267.37, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2ae13222c0');
