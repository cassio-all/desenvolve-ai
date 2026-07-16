-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-748cb4a5db
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2918', 'Ana Nota', 'concluido', 169.18, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8848', 'Bruno Nota', 'ativo', 278.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3008', 'Carla Nota', 'ativo', 380.08, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1706', 'Diego Nota', 'concluido', 187.06, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6310', 'Elena Nota', 'concluido', 463.1, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3175', 'Fábio Nota', 'cancelado', 251.75, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1326', 'Gisele Nota', 'concluido', 43.26, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3809', 'Hugo Nota', 'pendente', 168.09, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-748cb4a5db');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9837', 'Ana Colaborador', 'pendente', 358.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5599', 'Bruno Colaborador', 'cancelado', 225.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4262', 'Carla Colaborador', 'concluido', 412.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5217', 'Diego Colaborador', 'pendente', 172.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8735', 'Elena Colaborador', 'cancelado', 157.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2742', 'Fábio Colaborador', 'concluido', 257.42, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1124', 'Gisele Colaborador', 'ativo', 431.24, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7137', 'Hugo Colaborador', 'pendente', 491.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-748cb4a5db', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4782', 'Ana Valor', 'concluido', 157.82, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8830', 'Bruno Valor', 'concluido', 438.3, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4970', 'Carla Valor', 'concluido', 309.7, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6657', 'Diego Valor', 'pendente', 416.57, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8728', 'Elena Valor', 'ativo', 467.28, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6425', 'Fábio Valor', 'pendente', 24.25, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-7049', 'Gisele Valor', 'pendente', 260.49, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4409', 'Hugo Valor', 'pendente', 274.09, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-748cb4a5db');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6554', 'Ana Centro', 'concluido', 165.54, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3687', 'Bruno Centro', 'cancelado', 496.87, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5065', 'Carla Centro', 'pendente', 370.65, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8227', 'Diego Centro', 'cancelado', 442.27, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9670', 'Elena Centro', 'concluido', 166.7, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7012', 'Fábio Centro', 'ativo', 80.12, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9319', 'Gisele Centro', 'cancelado', 493.19, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-748cb4a5db');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3541', 'Hugo Centro', 'pendente', 115.41, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-748cb4a5db');
