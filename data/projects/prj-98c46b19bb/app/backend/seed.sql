-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-98c46b19bb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1888', 'Ana Nota', 'ativo', 428.88, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2108', 'Bruno Nota', 'ativo', 251.08, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3799', 'Carla Nota', 'cancelado', 417.99, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3545', 'Diego Nota', 'pendente', 115.45, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4733', 'Elena Nota', 'pendente', 257.33, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6305', 'Fábio Nota', 'pendente', 443.05, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8052', 'Gisele Nota', 'ativo', 290.52, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3728', 'Hugo Nota', 'ativo', 197.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-98c46b19bb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3956', 'Ana Colaborador', 'ativo', 319.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5093', 'Bruno Colaborador', 'pendente', 30.93, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8642', 'Carla Colaborador', 'concluido', 256.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3535', 'Diego Colaborador', 'cancelado', 205.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7634', 'Elena Colaborador', 'concluido', 206.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8889', 'Fábio Colaborador', 'pendente', 28.89, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3094', 'Gisele Colaborador', 'concluido', 190.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4630', 'Hugo Colaborador', 'concluido', 56.3, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-98c46b19bb', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7195', 'Ana Valor', 'cancelado', 431.95, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4915', 'Bruno Valor', 'cancelado', 259.15, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4093', 'Carla Valor', 'pendente', 120.93, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3595', 'Diego Valor', 'cancelado', 265.95, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9908', 'Elena Valor', 'ativo', 189.08, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2934', 'Fábio Valor', 'concluido', 399.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9291', 'Gisele Valor', 'cancelado', 342.91, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7743', 'Hugo Valor', 'cancelado', 347.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-98c46b19bb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8108', 'Ana Centro', 'ativo', 251.08, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3215', 'Bruno Centro', 'cancelado', 162.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5669', 'Carla Centro', 'pendente', 196.69, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8769', 'Diego Centro', 'pendente', 347.69, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4365', 'Elena Centro', 'pendente', 143.65, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1632', 'Fábio Centro', 'ativo', 486.32, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2900', 'Gisele Centro', 'ativo', 319.0, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-98c46b19bb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2563', 'Hugo Centro', 'cancelado', 225.63, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-98c46b19bb');
