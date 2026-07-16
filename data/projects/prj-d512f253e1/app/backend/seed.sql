-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d512f253e1
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3143', 'Ana Nota', 'cancelado', 451.43, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4252', 'Bruno Nota', 'ativo', 372.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9797', 'Carla Nota', 'pendente', 17.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1559', 'Diego Nota', 'cancelado', 105.59, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7811', 'Elena Nota', 'cancelado', 508.11, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6401', 'Fábio Nota', 'pendente', 164.01, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3156', 'Gisele Nota', 'ativo', 501.56, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8091', 'Hugo Nota', 'cancelado', 140.91, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d512f253e1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9700', 'Ana Colaborador', 'ativo', 177.0, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d512f253e1', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8985', 'Bruno Colaborador', 'pendente', 149.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d512f253e1', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1839', 'Carla Colaborador', 'cancelado', 248.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d512f253e1', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5606', 'Diego Colaborador', 'concluido', 366.06, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d512f253e1', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8022', 'Elena Colaborador', 'concluido', 390.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d512f253e1', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2751', 'Fábio Colaborador', 'cancelado', 167.51, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d512f253e1', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5115', 'Gisele Colaborador', 'cancelado', 271.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d512f253e1', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6263', 'Hugo Colaborador', 'cancelado', 252.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d512f253e1', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4215', 'Ana Valor', 'cancelado', 242.15, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4194', 'Bruno Valor', 'concluido', 251.94, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2440', 'Carla Valor', 'ativo', 64.4, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2574', 'Diego Valor', 'concluido', 35.74, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1514', 'Elena Valor', 'concluido', 445.14, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9761', 'Fábio Valor', 'pendente', 467.61, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8935', 'Gisele Valor', 'cancelado', 459.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3739', 'Hugo Valor', 'cancelado', 197.39, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d512f253e1');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7783', 'Ana Centro', 'cancelado', 507.83, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7322', 'Bruno Centro', 'concluido', 53.22, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6881', 'Carla Centro', 'pendente', 18.81, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2120', 'Diego Centro', 'ativo', 351.2, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6441', 'Elena Centro', 'pendente', 344.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1299', 'Fábio Centro', 'cancelado', 182.99, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9848', 'Gisele Centro', 'ativo', 338.48, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d512f253e1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7474', 'Hugo Centro', 'concluido', 394.74, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d512f253e1');
