-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-01733f0b39
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7873', 'Ana Nota', 'pendente', 378.73, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9250', 'Bruno Nota', 'concluido', 492.5, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8563', 'Carla Nota', 'cancelado', 415.63, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5389', 'Diego Nota', 'pendente', 433.89, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5767', 'Elena Nota', 'cancelado', 207.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2251', 'Fábio Nota', 'cancelado', 52.51, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5075', 'Gisele Nota', 'cancelado', 310.75, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8804', 'Hugo Nota', 'ativo', 298.04, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-01733f0b39');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3427', 'Ana Colaborador', 'cancelado', 74.27, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-01733f0b39', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9468', 'Bruno Colaborador', 'ativo', 504.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-01733f0b39', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6578', 'Carla Colaborador', 'concluido', 205.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-01733f0b39', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1529', 'Diego Colaborador', 'pendente', 375.29, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-01733f0b39', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7254', 'Elena Colaborador', 'concluido', 302.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-01733f0b39', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7741', 'Fábio Colaborador', 'pendente', 267.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-01733f0b39', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4094', 'Gisele Colaborador', 'concluido', 130.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-01733f0b39', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1100', 'Hugo Colaborador', 'ativo', 361.0, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-01733f0b39', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3532', 'Ana Valor', 'ativo', 475.32, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2022', 'Bruno Valor', 'concluido', 420.22, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7023', 'Carla Valor', 'cancelado', 400.23, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5613', 'Diego Valor', 'pendente', 196.13, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8923', 'Elena Valor', 'cancelado', 429.23, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2285', 'Fábio Valor', 'pendente', 442.85, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1794', 'Gisele Valor', 'concluido', 367.94, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9382', 'Hugo Valor', 'concluido', 383.82, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-01733f0b39');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1970', 'Ana Centro', 'concluido', 219.7, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5159', 'Bruno Centro', 'cancelado', 51.59, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8473', 'Carla Centro', 'pendente', 234.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6283', 'Diego Centro', 'cancelado', 422.83, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1377', 'Elena Centro', 'pendente', 473.77, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8031', 'Fábio Centro', 'cancelado', 230.31, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2827', 'Gisele Centro', 'cancelado', 488.27, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-01733f0b39');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3487', 'Hugo Centro', 'cancelado', 144.87, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-01733f0b39');
