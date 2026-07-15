-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-89b4e52f05
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6089', 'Ana Nota', 'pendente', 340.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2034', 'Bruno Nota', 'concluido', 120.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9281', 'Carla Nota', 'pendente', 142.81, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4849', 'Diego Nota', 'pendente', 228.49, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3038', 'Elena Nota', 'concluido', 300.38, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8678', 'Fábio Nota', 'concluido', 306.78, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3336', 'Gisele Nota', 'ativo', 173.36, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1725', 'Hugo Nota', 'pendente', 217.25, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-89b4e52f05');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9740', 'Ana Colaborador', 'ativo', 257.4, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5785', 'Bruno Colaborador', 'pendente', 437.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9301', 'Carla Colaborador', 'pendente', 393.01, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9889', 'Diego Colaborador', 'pendente', 148.89, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2867', 'Elena Colaborador', 'cancelado', 408.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5829', 'Fábio Colaborador', 'pendente', 418.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2548', 'Gisele Colaborador', 'ativo', 35.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8941', 'Hugo Colaborador', 'pendente', 329.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-89b4e52f05', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3978', 'Ana Valor', 'concluido', 329.78, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2428', 'Bruno Valor', 'ativo', 64.28, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1249', 'Carla Valor', 'pendente', 352.49, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2071', 'Diego Valor', 'cancelado', 80.71, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9087', 'Elena Valor', 'cancelado', 150.87, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1833', 'Fábio Valor', 'pendente', 248.33, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7062', 'Gisele Valor', 'concluido', 320.62, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8669', 'Hugo Valor', 'pendente', 176.69, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-89b4e52f05');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9941', 'Ana Centro', 'pendente', 129.41, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9773', 'Bruno Centro', 'pendente', 457.73, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4281', 'Carla Centro', 'pendente', 72.81, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7251', 'Diego Centro', 'cancelado', 442.51, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8455', 'Elena Centro', 'cancelado', 364.55, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3529', 'Fábio Centro', 'pendente', 15.29, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1960', 'Gisele Centro', 'ativo', 429.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-89b4e52f05');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2917', 'Hugo Centro', 'pendente', 439.17, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-89b4e52f05');
