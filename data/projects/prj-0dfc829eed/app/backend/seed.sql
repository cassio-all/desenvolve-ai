-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0dfc829eed
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4063', 'Ana Nota', 'cancelado', 30.63, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5452', 'Bruno Nota', 'ativo', 374.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6263', 'Carla Nota', 'cancelado', 202.63, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2305', 'Diego Nota', 'pendente', 423.05, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7737', 'Elena Nota', 'pendente', 497.37, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7057', 'Fábio Nota', 'pendente', 70.57, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4633', 'Gisele Nota', 'pendente', 36.33, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4994', 'Hugo Nota', 'concluido', 339.94, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0dfc829eed');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1698', 'Ana Colaborador', 'concluido', 416.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8757', 'Bruno Colaborador', 'pendente', 457.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4020', 'Carla Colaborador', 'ativo', 30.2, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1017', 'Diego Colaborador', 'pendente', 300.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7734', 'Elena Colaborador', 'concluido', 317.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2145', 'Fábio Colaborador', 'pendente', 11.45, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6030', 'Gisele Colaborador', 'concluido', 260.3, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6123', 'Hugo Colaborador', 'cancelado', 441.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0dfc829eed', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5422', 'Ana Valor', 'concluido', 484.22, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5723', 'Bruno Valor', 'cancelado', 197.23, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2415', 'Carla Valor', 'cancelado', 154.15, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8513', 'Diego Valor', 'pendente', 365.13, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7986', 'Elena Valor', 'concluido', 469.86, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3851', 'Fábio Valor', 'cancelado', 38.51, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3684', 'Gisele Valor', 'ativo', 136.84, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5875', 'Hugo Valor', 'cancelado', 428.75, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0dfc829eed');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2203', 'Ana Centro', 'cancelado', 342.03, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6183', 'Bruno Centro', 'cancelado', 311.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6224', 'Carla Centro', 'ativo', 332.24, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7937', 'Diego Centro', 'pendente', 39.37, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9144', 'Elena Centro', 'ativo', 301.44, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4634', 'Fábio Centro', 'concluido', 106.34, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4992', 'Gisele Centro', 'ativo', 239.92, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0dfc829eed');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8009', 'Hugo Centro', 'pendente', 310.09, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0dfc829eed');
