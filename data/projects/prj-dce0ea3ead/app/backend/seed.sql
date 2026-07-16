-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dce0ea3ead
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4085', 'Ana Nota', 'pendente', 430.85, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7901', 'Bruno Nota', 'pendente', 279.01, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7607', 'Carla Nota', 'cancelado', 406.07, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5715', 'Diego Nota', 'cancelado', 217.15, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4350', 'Elena Nota', 'concluido', 23.5, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9025', 'Fábio Nota', 'pendente', 110.25, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7711', 'Gisele Nota', 'cancelado', 207.11, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3809', 'Hugo Nota', 'pendente', 458.09, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dce0ea3ead');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1651', 'Ana Colaborador', 'cancelado', 246.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7575', 'Bruno Colaborador', 'cancelado', 155.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5337', 'Carla Colaborador', 'pendente', 263.37, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1627', 'Diego Colaborador', 'cancelado', 206.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4624', 'Elena Colaborador', 'ativo', 226.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3341', 'Fábio Colaborador', 'pendente', 203.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7246', 'Gisele Colaborador', 'concluido', 102.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7991', 'Hugo Colaborador', 'cancelado', 399.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dce0ea3ead', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7485', 'Ana Valor', 'pendente', 304.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1989', 'Bruno Valor', 'pendente', 509.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1483', 'Carla Valor', 'cancelado', 34.83, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1668', 'Diego Valor', 'ativo', 386.68, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5723', 'Elena Valor', 'cancelado', 207.23, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8206', 'Fábio Valor', 'concluido', 462.06, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7466', 'Gisele Valor', 'concluido', 244.66, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4771', 'Hugo Valor', 'cancelado', 67.71, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dce0ea3ead');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8563', 'Ana Centro', 'cancelado', 155.63, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4429', 'Bruno Centro', 'pendente', 314.29, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6613', 'Carla Centro', 'pendente', 46.13, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1004', 'Diego Centro', 'ativo', 130.04, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2543', 'Elena Centro', 'cancelado', 335.43, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2539', 'Fábio Centro', 'cancelado', 235.39, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3083', 'Gisele Centro', 'cancelado', 380.83, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1584', 'Hugo Centro', 'ativo', 295.84, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dce0ea3ead');
