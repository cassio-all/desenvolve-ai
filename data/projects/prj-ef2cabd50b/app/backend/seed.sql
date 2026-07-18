-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ef2cabd50b
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2037', 'Ana Nota', 'pendente', 200.37, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9324', 'Bruno Nota', 'ativo', 383.24, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4474', 'Carla Nota', 'concluido', 184.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4653', 'Diego Nota', 'pendente', 156.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5420', 'Elena Nota', 'ativo', 134.2, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4485', 'Fábio Nota', 'pendente', 34.85, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3957', 'Gisele Nota', 'pendente', 399.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1569', 'Hugo Nota', 'pendente', 45.69, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ef2cabd50b');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8986', 'Ana Colaborador', 'concluido', 169.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7994', 'Bruno Colaborador', 'concluido', 489.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1852', 'Carla Colaborador', 'ativo', 158.52, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2804', 'Diego Colaborador', 'ativo', 428.04, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7102', 'Elena Colaborador', 'concluido', 251.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1434', 'Fábio Colaborador', 'concluido', 164.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5995', 'Gisele Colaborador', 'cancelado', 369.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3154', 'Hugo Colaborador', 'concluido', 281.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ef2cabd50b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4058', 'Ana Valor', 'concluido', 320.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1806', 'Bruno Valor', 'concluido', 258.06, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1809', 'Carla Valor', 'pendente', 178.09, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5127', 'Diego Valor', 'cancelado', 151.27, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8829', 'Elena Valor', 'pendente', 478.29, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3194', 'Fábio Valor', 'concluido', 381.94, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5386', 'Gisele Valor', 'concluido', 403.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5196', 'Hugo Valor', 'ativo', 71.96, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ef2cabd50b');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2909', 'Ana Centro', 'pendente', 169.09, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2085', 'Bruno Centro', 'pendente', 240.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9089', 'Carla Centro', 'pendente', 70.89, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1916', 'Diego Centro', 'ativo', 279.16, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4733', 'Elena Centro', 'pendente', 147.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2958', 'Fábio Centro', 'concluido', 349.58, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7649', 'Gisele Centro', 'pendente', 326.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6871', 'Hugo Centro', 'cancelado', 358.71, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ef2cabd50b');
