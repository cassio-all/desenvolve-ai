-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-39329ffdfb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7748', 'Ana Nota', 'ativo', 17.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6640', 'Bruno Nota', 'ativo', 376.4, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9495', 'Carla Nota', 'cancelado', 284.95, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1264', 'Diego Nota', 'ativo', 392.64, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4500', 'Elena Nota', 'ativo', 25.0, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6823', 'Fábio Nota', 'cancelado', 458.23, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3566', 'Gisele Nota', 'concluido', 395.66, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8608', 'Hugo Nota', 'ativo', 326.08, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-39329ffdfb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2348', 'Ana Colaborador', 'ativo', 283.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4801', 'Bruno Colaborador', 'pendente', 408.01, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2835', 'Carla Colaborador', 'cancelado', 28.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5682', 'Diego Colaborador', 'concluido', 336.82, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8035', 'Elena Colaborador', 'cancelado', 10.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5827', 'Fábio Colaborador', 'cancelado', 158.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9725', 'Gisele Colaborador', 'pendente', 47.25, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9397', 'Hugo Colaborador', 'pendente', 173.97, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-39329ffdfb', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3585', 'Ana Valor', 'pendente', 335.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9403', 'Bruno Valor', 'cancelado', 244.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4482', 'Carla Valor', 'concluido', 474.82, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3555', 'Diego Valor', 'cancelado', 385.55, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3797', 'Elena Valor', 'pendente', 327.97, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2535', 'Fábio Valor', 'cancelado', 295.35, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2288', 'Gisele Valor', 'ativo', 92.88, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9738', 'Hugo Valor', 'concluido', 487.38, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-39329ffdfb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2910', 'Ana Centro', 'concluido', 409.1, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5852', 'Bruno Centro', 'ativo', 308.52, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6305', 'Carla Centro', 'pendente', 153.05, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6170', 'Diego Centro', 'concluido', 491.7, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1320', 'Elena Centro', 'ativo', 253.2, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4150', 'Fábio Centro', 'concluido', 91.5, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5624', 'Gisele Centro', 'ativo', 56.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-39329ffdfb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9044', 'Hugo Centro', 'ativo', 100.44, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-39329ffdfb');
