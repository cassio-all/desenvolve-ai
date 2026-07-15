-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-66e79623c2
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4289', 'Ana Nota', 'pendente', 472.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1568', 'Bruno Nota', 'ativo', 325.68, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4432', 'Carla Nota', 'ativo', 444.32, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2991', 'Diego Nota', 'cancelado', 139.91, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8694', 'Elena Nota', 'concluido', 466.94, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6439', 'Fábio Nota', 'cancelado', 434.39, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4052', 'Gisele Nota', 'ativo', 120.52, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8322', 'Hugo Nota', 'concluido', 93.22, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-66e79623c2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8698', 'Ana Colaborador', 'concluido', 296.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-66e79623c2', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6299', 'Bruno Colaborador', 'cancelado', 362.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-66e79623c2', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5980', 'Carla Colaborador', 'ativo', 279.8, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-66e79623c2', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5702', 'Diego Colaborador', 'concluido', 457.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-66e79623c2', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2169', 'Elena Colaborador', 'pendente', 51.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-66e79623c2', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1140', 'Fábio Colaborador', 'ativo', 241.4, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-66e79623c2', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6133', 'Gisele Colaborador', 'pendente', 391.33, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-66e79623c2', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4543', 'Hugo Colaborador', 'cancelado', 135.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-66e79623c2', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1234', 'Ana Valor', 'concluido', 32.34, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5331', 'Bruno Valor', 'cancelado', 13.31, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2377', 'Carla Valor', 'pendente', 333.77, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6993', 'Diego Valor', 'pendente', 479.93, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5515', 'Elena Valor', 'cancelado', 25.15, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8630', 'Fábio Valor', 'concluido', 186.3, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3476', 'Gisele Valor', 'ativo', 414.76, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9914', 'Hugo Valor', 'concluido', 509.14, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-66e79623c2');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7697', 'Ana Centro', 'pendente', 456.97, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2983', 'Bruno Centro', 'cancelado', 269.83, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5265', 'Carla Centro', 'pendente', 122.65, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7180', 'Diego Centro', 'ativo', 181.8, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2142', 'Elena Centro', 'concluido', 471.42, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6621', 'Fábio Centro', 'pendente', 436.21, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4984', 'Gisele Centro', 'ativo', 79.84, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-66e79623c2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6785', 'Hugo Centro', 'pendente', 197.85, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-66e79623c2');
