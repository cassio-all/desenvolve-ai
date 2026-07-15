-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f604394db5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7248', 'Ana Nota', 'ativo', 112.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3967', 'Bruno Nota', 'cancelado', 449.67, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2233', 'Carla Nota', 'pendente', 282.33, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1437', 'Diego Nota', 'pendente', 174.37, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4890', 'Elena Nota', 'concluido', 138.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7108', 'Fábio Nota', 'ativo', 461.08, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2584', 'Gisele Nota', 'ativo', 395.84, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6442', 'Hugo Nota', 'concluido', 444.42, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-f604394db5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7660', 'Ana Colaborador', 'ativo', 276.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f604394db5', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3291', 'Bruno Colaborador', 'cancelado', 362.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f604394db5', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9364', 'Carla Colaborador', 'ativo', 473.64, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f604394db5', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4376', 'Diego Colaborador', 'ativo', 493.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f604394db5', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3799', 'Elena Colaborador', 'cancelado', 347.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f604394db5', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9570', 'Fábio Colaborador', 'concluido', 235.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f604394db5', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3750', 'Gisele Colaborador', 'concluido', 467.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f604394db5', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4153', 'Hugo Colaborador', 'pendente', 81.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f604394db5', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5977', 'Ana Valor', 'pendente', 39.77, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4497', 'Bruno Valor', 'pendente', 334.97, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4533', 'Carla Valor', 'pendente', 435.33, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4614', 'Diego Valor', 'concluido', 406.14, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7381', 'Elena Valor', 'pendente', 273.81, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4535', 'Fábio Valor', 'cancelado', 225.35, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3885', 'Gisele Valor', 'pendente', 88.85, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6458', 'Hugo Valor', 'concluido', 404.58, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-f604394db5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3296', 'Ana Centro', 'ativo', 12.96, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3129', 'Bruno Centro', 'pendente', 91.29, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4919', 'Carla Centro', 'cancelado', 79.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9935', 'Diego Centro', 'cancelado', 119.35, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3796', 'Elena Centro', 'ativo', 87.96, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2944', 'Fábio Centro', 'ativo', 129.44, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4424', 'Gisele Centro', 'ativo', 374.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f604394db5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5364', 'Hugo Centro', 'ativo', 293.64, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f604394db5');
