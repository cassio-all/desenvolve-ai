-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-73d6a5a221
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5302', 'Ana Nota', 'concluido', 243.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7473', 'Bruno Nota', 'pendente', 234.73, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5060', 'Carla Nota', 'ativo', 410.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8742', 'Diego Nota', 'concluido', 157.42, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4430', 'Elena Nota', 'concluido', 134.3, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9407', 'Fábio Nota', 'cancelado', 444.07, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9446', 'Gisele Nota', 'concluido', 244.46, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4769', 'Hugo Nota', 'pendente', 507.69, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-73d6a5a221');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3366', 'Ana Colaborador', 'concluido', 413.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3887', 'Bruno Colaborador', 'cancelado', 68.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1552', 'Carla Colaborador', 'ativo', 225.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2179', 'Diego Colaborador', 'cancelado', 171.79, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6466', 'Elena Colaborador', 'concluido', 164.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2419', 'Fábio Colaborador', 'cancelado', 204.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4259', 'Gisele Colaborador', 'cancelado', 362.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9167', 'Hugo Colaborador', 'cancelado', 231.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-73d6a5a221', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4202', 'Ana Valor', 'concluido', 342.02, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3731', 'Bruno Valor', 'cancelado', 357.31, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7088', 'Carla Valor', 'ativo', 70.88, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1736', 'Diego Valor', 'ativo', 457.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7725', 'Elena Valor', 'pendente', 337.25, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4243', 'Fábio Valor', 'cancelado', 112.43, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4754', 'Gisele Valor', 'concluido', 407.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5628', 'Hugo Valor', 'ativo', 486.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-73d6a5a221');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3627', 'Ana Centro', 'cancelado', 276.27, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6975', 'Bruno Centro', 'cancelado', 279.75, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8037', 'Carla Centro', 'pendente', 80.37, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3798', 'Diego Centro', 'concluido', 367.98, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2648', 'Elena Centro', 'ativo', 446.48, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4991', 'Fábio Centro', 'cancelado', 439.91, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6533', 'Gisele Centro', 'pendente', 55.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-73d6a5a221');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1259', 'Hugo Centro', 'cancelado', 12.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-73d6a5a221');
