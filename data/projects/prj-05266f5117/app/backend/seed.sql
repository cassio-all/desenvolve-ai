-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-05266f5117
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4990', 'Ana Nota', 'concluido', 389.9, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1217', 'Bruno Nota', 'pendente', 232.17, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9306', 'Carla Nota', 'concluido', 263.06, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2843', 'Diego Nota', 'cancelado', 338.43, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4773', 'Elena Nota', 'pendente', 417.73, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4376', 'Fábio Nota', 'ativo', 403.76, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9315', 'Gisele Nota', 'cancelado', 253.15, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2556', 'Hugo Nota', 'ativo', 435.56, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-05266f5117');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2313', 'Ana Colaborador', 'pendente', 463.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-05266f5117', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8563', 'Bruno Colaborador', 'cancelado', 305.63, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-05266f5117', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8076', 'Carla Colaborador', 'ativo', 320.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-05266f5117', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8957', 'Diego Colaborador', 'pendente', 319.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-05266f5117', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3076', 'Elena Colaborador', 'ativo', 370.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-05266f5117', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5723', 'Fábio Colaborador', 'cancelado', 337.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-05266f5117', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9027', 'Gisele Colaborador', 'cancelado', 290.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-05266f5117', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3136', 'Hugo Colaborador', 'ativo', 331.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-05266f5117', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2885', 'Ana Valor', 'pendente', 408.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5104', 'Bruno Valor', 'ativo', 131.04, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6673', 'Carla Valor', 'pendente', 406.73, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9941', 'Diego Valor', 'pendente', 159.41, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4132', 'Elena Valor', 'ativo', 41.32, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6281', 'Fábio Valor', 'pendente', 412.81, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5652', 'Gisele Valor', 'ativo', 506.52, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1825', 'Hugo Valor', 'pendente', 378.25, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-05266f5117');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3913', 'Ana Centro', 'pendente', 459.13, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6214', 'Bruno Centro', 'concluido', 112.14, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9142', 'Carla Centro', 'concluido', 261.42, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5779', 'Diego Centro', 'cancelado', 137.79, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4021', 'Elena Centro', 'pendente', 310.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7972', 'Fábio Centro', 'ativo', 209.72, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6788', 'Gisele Centro', 'ativo', 427.88, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-05266f5117');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5249', 'Hugo Centro', 'pendente', 32.49, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-05266f5117');
