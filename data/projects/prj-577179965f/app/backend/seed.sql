-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-577179965f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9517', 'Ana Nota', 'pendente', 15.17, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5115', 'Bruno Nota', 'cancelado', 311.15, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6726', 'Carla Nota', 'concluido', 187.26, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1514', 'Diego Nota', 'concluido', 285.14, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7567', 'Elena Nota', 'cancelado', 485.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3474', 'Fábio Nota', 'concluido', 394.74, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7590', 'Gisele Nota', 'concluido', 155.9, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5192', 'Hugo Nota', 'ativo', 171.92, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-577179965f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3957', 'Ana Colaborador', 'pendente', 319.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-577179965f', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7118', 'Bruno Colaborador', 'concluido', 61.18, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-577179965f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5479', 'Carla Colaborador', 'cancelado', 314.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-577179965f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8717', 'Diego Colaborador', 'pendente', 17.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-577179965f', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7729', 'Elena Colaborador', 'pendente', 347.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-577179965f', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6571', 'Fábio Colaborador', 'cancelado', 165.71, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-577179965f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8222', 'Gisele Colaborador', 'concluido', 342.22, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-577179965f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4913', 'Hugo Colaborador', 'pendente', 219.13, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-577179965f', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4139', 'Ana Valor', 'cancelado', 441.39, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1890', 'Bruno Valor', 'concluido', 508.9, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3896', 'Carla Valor', 'ativo', 308.96, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2795', 'Diego Valor', 'cancelado', 267.95, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3945', 'Elena Valor', 'pendente', 99.45, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4416', 'Fábio Valor', 'ativo', 64.16, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4000', 'Gisele Valor', 'ativo', 280.0, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5752', 'Hugo Valor', 'ativo', 147.52, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-577179965f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2594', 'Ana Centro', 'concluido', 445.94, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6274', 'Bruno Centro', 'concluido', 492.74, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4934', 'Carla Centro', 'concluido', 269.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2444', 'Diego Centro', 'ativo', 374.44, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5538', 'Elena Centro', 'concluido', 435.38, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2217', 'Fábio Centro', 'pendente', 482.17, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1098', 'Gisele Centro', 'concluido', 40.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-577179965f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1058', 'Hugo Centro', 'concluido', 260.58, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-577179965f');
