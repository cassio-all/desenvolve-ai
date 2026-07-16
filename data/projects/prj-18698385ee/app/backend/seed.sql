-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-18698385ee
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7322', 'Ana Nota', 'concluido', 193.22, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3852', 'Bruno Nota', 'ativo', 288.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6610', 'Carla Nota', 'concluido', 426.1, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6651', 'Diego Nota', 'cancelado', 96.51, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8505', 'Elena Nota', 'pendente', 395.05, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6382', 'Fábio Nota', 'concluido', 283.82, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-6254', 'Gisele Nota', 'concluido', 12.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5978', 'Hugo Nota', 'concluido', 109.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-18698385ee');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7867', 'Ana Colaborador', 'cancelado', 118.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-18698385ee', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9919', 'Bruno Colaborador', 'cancelado', 149.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-18698385ee', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4891', 'Carla Colaborador', 'cancelado', 378.91, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-18698385ee', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2619', 'Diego Colaborador', 'cancelado', 16.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-18698385ee', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6879', 'Elena Colaborador', 'cancelado', 108.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-18698385ee', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9011', 'Fábio Colaborador', 'cancelado', 440.11, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-18698385ee', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2731', 'Gisele Colaborador', 'cancelado', 77.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-18698385ee', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9202', 'Hugo Colaborador', 'concluido', 452.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-18698385ee', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3816', 'Ana Valor', 'ativo', 288.16, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9097', 'Bruno Valor', 'pendente', 360.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5726', 'Carla Valor', 'concluido', 457.26, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8018', 'Diego Valor', 'concluido', 500.18, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2058', 'Elena Valor', 'concluido', 50.58, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7990', 'Fábio Valor', 'concluido', 369.9, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5971', 'Gisele Valor', 'cancelado', 289.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9326', 'Hugo Valor', 'concluido', 123.26, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-18698385ee');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9768', 'Ana Centro', 'ativo', 117.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2365', 'Bruno Centro', 'pendente', 263.65, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8446', 'Carla Centro', 'concluido', 374.46, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2308', 'Diego Centro', 'ativo', 123.08, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3783', 'Elena Centro', 'cancelado', 37.83, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9057', 'Fábio Centro', 'pendente', 150.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2748', 'Gisele Centro', 'ativo', 447.48, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-18698385ee');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2174', 'Hugo Centro', 'concluido', 181.74, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-18698385ee');
