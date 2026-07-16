-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cc52fcce6c
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5386', 'Ana Nota', 'concluido', 183.86, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5346', 'Bruno Nota', 'concluido', 203.46, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8769', 'Carla Nota', 'pendente', 437.69, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2574', 'Diego Nota', 'concluido', 275.74, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1686', 'Elena Nota', 'concluido', 56.86, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8480', 'Fábio Nota', 'ativo', 314.8, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2599', 'Gisele Nota', 'cancelado', 285.99, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4835', 'Hugo Nota', 'cancelado', 248.35, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-cc52fcce6c');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9861', 'Ana Colaborador', 'pendente', 288.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2772', 'Bruno Colaborador', 'ativo', 267.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9965', 'Carla Colaborador', 'pendente', 359.65, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2836', 'Diego Colaborador', 'ativo', 148.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6240', 'Elena Colaborador', 'ativo', 482.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1892', 'Fábio Colaborador', 'ativo', 98.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8796', 'Gisele Colaborador', 'ativo', 207.96, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5123', 'Hugo Colaborador', 'cancelado', 491.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cc52fcce6c', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8679', 'Ana Valor', 'cancelado', 376.79, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8118', 'Bruno Valor', 'concluido', 101.18, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6379', 'Carla Valor', 'cancelado', 103.79, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2895', 'Diego Valor', 'cancelado', 378.95, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4972', 'Elena Valor', 'ativo', 239.72, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1318', 'Fábio Valor', 'concluido', 493.18, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6335', 'Gisele Valor', 'cancelado', 423.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5530', 'Hugo Valor', 'concluido', 415.3, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-cc52fcce6c');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1013', 'Ana Centro', 'pendente', 270.13, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3582', 'Bruno Centro', 'concluido', 205.82, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7902', 'Carla Centro', 'concluido', 339.02, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7330', 'Diego Centro', 'concluido', 133.3, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8690', 'Elena Centro', 'concluido', 446.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9083', 'Fábio Centro', 'cancelado', 350.83, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6165', 'Gisele Centro', 'pendente', 131.65, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8557', 'Hugo Centro', 'pendente', 335.57, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-cc52fcce6c');
