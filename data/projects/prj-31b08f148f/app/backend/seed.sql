-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-31b08f148f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8064', 'Ana Nota', 'ativo', 330.64, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3513', 'Bruno Nota', 'pendente', 255.13, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7000', 'Carla Nota', 'ativo', 130.0, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3520', 'Diego Nota', 'ativo', 235.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6024', 'Elena Nota', 'ativo', 390.24, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7949', 'Fábio Nota', 'pendente', 269.49, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5511', 'Gisele Nota', 'cancelado', 125.11, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1574', 'Hugo Nota', 'concluido', 435.74, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-31b08f148f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1582', 'Ana Colaborador', 'concluido', 305.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-31b08f148f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8808', 'Bruno Colaborador', 'ativo', 208.08, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-31b08f148f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2792', 'Carla Colaborador', 'ativo', 417.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-31b08f148f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3147', 'Diego Colaborador', 'cancelado', 21.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-31b08f148f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4869', 'Elena Colaborador', 'pendente', 158.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-31b08f148f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4455', 'Fábio Colaborador', 'cancelado', 374.55, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-31b08f148f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2595', 'Gisele Colaborador', 'cancelado', 495.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-31b08f148f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5783', 'Hugo Colaborador', 'cancelado', 377.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-31b08f148f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6639', 'Ana Valor', 'cancelado', 386.39, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2481', 'Bruno Valor', 'pendente', 284.81, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1882', 'Carla Valor', 'concluido', 178.82, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1744', 'Diego Valor', 'ativo', 307.44, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1269', 'Elena Valor', 'pendente', 232.69, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9872', 'Fábio Valor', 'ativo', 28.72, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2616', 'Gisele Valor', 'ativo', 136.16, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8550', 'Hugo Valor', 'concluido', 395.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-31b08f148f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3113', 'Ana Centro', 'pendente', 61.13, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2219', 'Bruno Centro', 'cancelado', 312.19, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2687', 'Carla Centro', 'cancelado', 456.87, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9771', 'Diego Centro', 'cancelado', 197.71, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6804', 'Elena Centro', 'ativo', 448.04, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3619', 'Fábio Centro', 'cancelado', 56.19, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1532', 'Gisele Centro', 'ativo', 75.32, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-31b08f148f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8234', 'Hugo Centro', 'concluido', 402.34, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-31b08f148f');
