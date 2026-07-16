-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5876b7f545
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7036', 'Ana Nota', 'ativo', 230.36, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9882', 'Bruno Nota', 'concluido', 188.82, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7832', 'Carla Nota', 'ativo', 148.32, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3875', 'Diego Nota', 'cancelado', 28.75, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7341', 'Elena Nota', 'pendente', 333.41, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9987', 'Fábio Nota', 'cancelado', 449.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4091', 'Gisele Nota', 'cancelado', 250.91, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1225', 'Hugo Nota', 'pendente', 432.25, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5876b7f545');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9424', 'Ana Colaborador', 'ativo', 124.24, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5876b7f545', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3603', 'Bruno Colaborador', 'cancelado', 276.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5876b7f545', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8780', 'Carla Colaborador', 'ativo', 347.8, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5876b7f545', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4310', 'Diego Colaborador', 'concluido', 153.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5876b7f545', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5827', 'Elena Colaborador', 'cancelado', 98.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5876b7f545', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9773', 'Fábio Colaborador', 'pendente', 157.73, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5876b7f545', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4914', 'Gisele Colaborador', 'concluido', 309.14, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5876b7f545', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4694', 'Hugo Colaborador', 'concluido', 36.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5876b7f545', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2824', 'Ana Valor', 'ativo', 398.24, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6271', 'Bruno Valor', 'cancelado', 192.71, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5974', 'Carla Valor', 'concluido', 509.74, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9787', 'Diego Valor', 'cancelado', 427.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8494', 'Elena Valor', 'concluido', 444.94, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9948', 'Fábio Valor', 'ativo', 459.48, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6070', 'Gisele Valor', 'concluido', 460.7, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5420', 'Hugo Valor', 'ativo', 394.2, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5876b7f545');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1070', 'Ana Centro', 'concluido', 130.7, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8090', 'Bruno Centro', 'concluido', 300.9, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2254', 'Carla Centro', 'concluido', 12.54, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1887', 'Diego Centro', 'cancelado', 458.87, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1672', 'Elena Centro', 'ativo', 96.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7527', 'Fábio Centro', 'cancelado', 125.27, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9898', 'Gisele Centro', 'concluido', 138.98, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5876b7f545');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7231', 'Hugo Centro', 'cancelado', 362.31, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5876b7f545');
