-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-361b1d4dca
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3072', 'Ana Nota', 'ativo', 260.72, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8117', 'Bruno Nota', 'pendente', 451.17, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5591', 'Carla Nota', 'cancelado', 165.91, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1105', 'Diego Nota', 'pendente', 181.05, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6006', 'Elena Nota', 'concluido', 190.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3446', 'Fábio Nota', 'concluido', 184.46, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7030', 'Gisele Nota', 'concluido', 320.3, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1302', 'Hugo Nota', 'concluido', 433.02, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-361b1d4dca');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3260', 'Ana Colaborador', 'ativo', 112.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5360', 'Bruno Colaborador', 'ativo', 173.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5100', 'Carla Colaborador', 'ativo', 411.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8488', 'Diego Colaborador', 'ativo', 284.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8803', 'Elena Colaborador', 'cancelado', 218.03, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6281', 'Fábio Colaborador', 'pendente', 422.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7247', 'Gisele Colaborador', 'cancelado', 492.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8723', 'Hugo Colaborador', 'cancelado', 287.23, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-361b1d4dca', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4697', 'Ana Valor', 'pendente', 496.97, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7808', 'Bruno Valor', 'ativo', 28.08, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1270', 'Carla Valor', 'concluido', 322.7, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2313', 'Diego Valor', 'pendente', 443.13, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9500', 'Elena Valor', 'ativo', 285.0, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9225', 'Fábio Valor', 'pendente', 262.25, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1036', 'Gisele Valor', 'ativo', 300.36, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7737', 'Hugo Valor', 'pendente', 457.37, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-361b1d4dca');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5156', 'Ana Centro', 'ativo', 401.56, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2664', 'Bruno Centro', 'ativo', 26.64, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6679', 'Carla Centro', 'cancelado', 86.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1833', 'Diego Centro', 'pendente', 28.33, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4629', 'Elena Centro', 'pendente', 336.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2057', 'Fábio Centro', 'pendente', 370.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4177', 'Gisele Centro', 'pendente', 241.77, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-361b1d4dca');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4145', 'Hugo Centro', 'pendente', 211.45, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-361b1d4dca');
