-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-54b03123e9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6379', 'Ana Nota', 'cancelado', 393.79, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2816', 'Bruno Nota', 'ativo', 218.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3931', 'Carla Nota', 'cancelado', 219.31, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7653', 'Diego Nota', 'pendente', 316.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3690', 'Elena Nota', 'concluido', 246.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7476', 'Fábio Nota', 'ativo', 424.76, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2804', 'Gisele Nota', 'ativo', 108.04, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4641', 'Hugo Nota', 'pendente', 346.41, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-54b03123e9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5863', 'Ana Colaborador', 'cancelado', 158.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-54b03123e9', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9253', 'Bruno Colaborador', 'pendente', 82.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-54b03123e9', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5648', 'Carla Colaborador', 'ativo', 26.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-54b03123e9', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8232', 'Diego Colaborador', 'ativo', 12.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-54b03123e9', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4995', 'Elena Colaborador', 'cancelado', 169.95, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-54b03123e9', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6249', 'Fábio Colaborador', 'pendente', 192.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-54b03123e9', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2451', 'Gisele Colaborador', 'cancelado', 454.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-54b03123e9', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9156', 'Hugo Colaborador', 'ativo', 231.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-54b03123e9', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3789', 'Ana Valor', 'pendente', 267.89, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5180', 'Bruno Valor', 'ativo', 481.8, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7779', 'Carla Valor', 'cancelado', 487.79, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9091', 'Diego Valor', 'cancelado', 130.91, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9739', 'Elena Valor', 'cancelado', 257.39, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2189', 'Fábio Valor', 'pendente', 371.89, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5682', 'Gisele Valor', 'concluido', 366.82, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8899', 'Hugo Valor', 'cancelado', 428.99, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-54b03123e9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8874', 'Ana Centro', 'concluido', 378.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4430', 'Bruno Centro', 'concluido', 164.3, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4939', 'Carla Centro', 'cancelado', 279.39, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5340', 'Diego Centro', 'ativo', 203.4, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6092', 'Elena Centro', 'ativo', 330.92, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5330', 'Fábio Centro', 'concluido', 353.3, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3233', 'Gisele Centro', 'pendente', 72.33, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-54b03123e9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1391', 'Hugo Centro', 'cancelado', 83.91, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-54b03123e9');
