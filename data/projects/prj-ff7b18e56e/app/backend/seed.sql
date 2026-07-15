-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ff7b18e56e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6974', 'Ana Nota', 'concluido', 19.74, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5670', 'Bruno Nota', 'concluido', 46.7, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9355', 'Carla Nota', 'cancelado', 283.55, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6961', 'Diego Nota', 'pendente', 119.61, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3847', 'Elena Nota', 'cancelado', 268.47, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8189', 'Fábio Nota', 'pendente', 21.89, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5910', 'Gisele Nota', 'concluido', 189.1, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9913', 'Hugo Nota', 'pendente', 359.13, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ff7b18e56e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7503', 'Ana Colaborador', 'cancelado', 285.03, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4941', 'Bruno Colaborador', 'pendente', 79.41, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2965', 'Carla Colaborador', 'pendente', 329.65, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5637', 'Diego Colaborador', 'pendente', 406.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6507', 'Elena Colaborador', 'cancelado', 225.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9659', 'Fábio Colaborador', 'cancelado', 146.59, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9547', 'Gisele Colaborador', 'cancelado', 465.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2286', 'Hugo Colaborador', 'concluido', 222.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ff7b18e56e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8238', 'Ana Valor', 'concluido', 492.38, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6917', 'Bruno Valor', 'pendente', 249.17, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5091', 'Carla Valor', 'cancelado', 130.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4974', 'Diego Valor', 'concluido', 489.74, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1702', 'Elena Valor', 'concluido', 437.02, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9675', 'Fábio Valor', 'cancelado', 136.75, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1671', 'Gisele Valor', 'cancelado', 96.71, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4796', 'Hugo Valor', 'ativo', 307.96, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ff7b18e56e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1069', 'Ana Centro', 'pendente', 490.69, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5257', 'Bruno Centro', 'pendente', 292.57, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3540', 'Carla Centro', 'ativo', 105.4, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4756', 'Diego Centro', 'ativo', 417.56, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6750', 'Elena Centro', 'concluido', 127.5, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9796', 'Fábio Centro', 'ativo', 447.96, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3170', 'Gisele Centro', 'concluido', 221.7, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8954', 'Hugo Centro', 'concluido', 249.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ff7b18e56e');
