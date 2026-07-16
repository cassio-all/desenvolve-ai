-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-800a203b4d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6821', 'Ana Nota', 'pendente', 118.21, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3080', 'Bruno Nota', 'ativo', 210.8, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4292', 'Carla Nota', 'ativo', 482.92, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4978', 'Diego Nota', 'concluido', 429.78, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5976', 'Elena Nota', 'ativo', 219.76, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6922', 'Fábio Nota', 'concluido', 219.22, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6014', 'Gisele Nota', 'concluido', 340.14, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1215', 'Hugo Nota', 'cancelado', 62.15, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-800a203b4d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6516', 'Ana Colaborador', 'ativo', 325.16, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-800a203b4d', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2192', 'Bruno Colaborador', 'ativo', 451.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-800a203b4d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7959', 'Carla Colaborador', 'cancelado', 449.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-800a203b4d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4186', 'Diego Colaborador', 'concluido', 201.86, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-800a203b4d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3663', 'Elena Colaborador', 'cancelado', 66.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-800a203b4d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2758', 'Fábio Colaborador', 'concluido', 297.58, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-800a203b4d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3899', 'Gisele Colaborador', 'cancelado', 208.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-800a203b4d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5053', 'Hugo Colaborador', 'pendente', 220.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-800a203b4d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7182', 'Ana Valor', 'concluido', 491.82, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2333', 'Bruno Valor', 'pendente', 133.33, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4584', 'Carla Valor', 'ativo', 55.84, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2531', 'Diego Valor', 'cancelado', 235.31, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5720', 'Elena Valor', 'ativo', 37.2, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1971', 'Fábio Valor', 'cancelado', 309.71, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8858', 'Gisele Valor', 'concluido', 338.58, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1101', 'Hugo Valor', 'pendente', 451.01, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-800a203b4d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6939', 'Ana Centro', 'cancelado', 459.39, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2129', 'Bruno Centro', 'pendente', 291.29, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9626', 'Carla Centro', 'concluido', 86.26, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4769', 'Diego Centro', 'pendente', 17.69, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6294', 'Elena Centro', 'concluido', 32.94, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2794', 'Fábio Centro', 'concluido', 207.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6293', 'Gisele Centro', 'pendente', 302.93, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-800a203b4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9227', 'Hugo Centro', 'cancelado', 182.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-800a203b4d');
