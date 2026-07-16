-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7018daade9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1089', 'Ana Nota', 'pendente', 40.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2490', 'Bruno Nota', 'concluido', 264.9, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7019', 'Carla Nota', 'cancelado', 210.19, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2655', 'Diego Nota', 'cancelado', 256.55, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4352', 'Elena Nota', 'ativo', 63.52, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9770', 'Fábio Nota', 'concluido', 447.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9750', 'Gisele Nota', 'concluido', 57.5, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2499', 'Hugo Nota', 'cancelado', 164.99, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-7018daade9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9577', 'Ana Colaborador', 'pendente', 215.77, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7018daade9', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5535', 'Bruno Colaborador', 'cancelado', 65.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7018daade9', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9728', 'Carla Colaborador', 'ativo', 507.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7018daade9', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1105', 'Diego Colaborador', 'pendente', 271.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7018daade9', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4308', 'Elena Colaborador', 'ativo', 273.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7018daade9', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8695', 'Fábio Colaborador', 'cancelado', 16.95, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7018daade9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4257', 'Gisele Colaborador', 'pendente', 262.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7018daade9', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8966', 'Hugo Colaborador', 'concluido', 49.66, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7018daade9', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8236', 'Ana Valor', 'ativo', 112.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5935', 'Bruno Valor', 'cancelado', 409.35, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4135', 'Carla Valor', 'cancelado', 391.35, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1912', 'Diego Valor', 'ativo', 249.12, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3341', 'Elena Valor', 'pendente', 183.41, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5308', 'Fábio Valor', 'ativo', 223.08, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4631', 'Gisele Valor', 'cancelado', 106.31, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6861', 'Hugo Valor', 'pendente', 118.61, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-7018daade9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6005', 'Ana Centro', 'pendente', 490.05, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7004', 'Bruno Centro', 'ativo', 380.04, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1260', 'Carla Centro', 'ativo', 282.6, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1170', 'Diego Centro', 'concluido', 11.7, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2378', 'Elena Centro', 'concluido', 203.78, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9142', 'Fábio Centro', 'concluido', 191.42, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9032', 'Gisele Centro', 'ativo', 490.32, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-7018daade9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5817', 'Hugo Centro', 'pendente', 108.17, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-7018daade9');
