-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-35e4fa47b9
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1032', 'Ana Nota', 'ativo', 270.32, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6858', 'Bruno Nota', 'concluido', 448.58, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9689', 'Carla Nota', 'pendente', 256.89, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9973', 'Diego Nota', 'pendente', 99.73, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1733', 'Elena Nota', 'pendente', 67.33, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6506', 'Fábio Nota', 'concluido', 225.06, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3789', 'Gisele Nota', 'pendente', 397.89, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7364', 'Hugo Nota', 'ativo', 403.64, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-35e4fa47b9');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3868', 'Ana Colaborador', 'ativo', 408.68, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1838', 'Bruno Colaborador', 'concluido', 148.38, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6059', 'Carla Colaborador', 'cancelado', 100.59, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8470', 'Diego Colaborador', 'concluido', 154.7, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4529', 'Elena Colaborador', 'pendente', 185.29, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2648', 'Fábio Colaborador', 'ativo', 136.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1074', 'Gisele Colaborador', 'concluido', 120.74, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8606', 'Hugo Colaborador', 'concluido', 106.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-35e4fa47b9', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3239', 'Ana Valor', 'cancelado', 162.39, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6940', 'Bruno Valor', 'ativo', 409.4, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4200', 'Carla Valor', 'ativo', 92.0, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4160', 'Diego Valor', 'ativo', 281.6, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6031', 'Elena Valor', 'cancelado', 50.31, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1254', 'Fábio Valor', 'concluido', 272.54, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6187', 'Gisele Valor', 'cancelado', 151.87, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9431', 'Hugo Valor', 'cancelado', 414.31, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-35e4fa47b9');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9314', 'Ana Centro', 'concluido', 13.14, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4307', 'Bruno Centro', 'cancelado', 173.07, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6081', 'Carla Centro', 'pendente', 250.81, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9026', 'Diego Centro', 'concluido', 340.26, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9254', 'Elena Centro', 'concluido', 142.54, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6610', 'Fábio Centro', 'concluido', 386.1, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8122', 'Gisele Centro', 'concluido', 471.22, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2311', 'Hugo Centro', 'cancelado', 83.11, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-35e4fa47b9');
