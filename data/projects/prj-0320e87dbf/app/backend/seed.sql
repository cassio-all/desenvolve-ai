-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0320e87dbf
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5405', 'Ana Nota', 'pendente', 224.05, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6565', 'Bruno Nota', 'pendente', 155.65, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7747', 'Carla Nota', 'cancelado', 257.47, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1151', 'Diego Nota', 'cancelado', 131.51, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6270', 'Elena Nota', 'concluido', 302.7, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2351', 'Fábio Nota', 'cancelado', 63.51, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9021', 'Gisele Nota', 'pendente', 410.21, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5863', 'Hugo Nota', 'cancelado', 308.63, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0320e87dbf');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9022', 'Ana Colaborador', 'concluido', 470.22, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4168', 'Bruno Colaborador', 'ativo', 11.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7857', 'Carla Colaborador', 'pendente', 358.57, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7816', 'Diego Colaborador', 'ativo', 328.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4369', 'Elena Colaborador', 'pendente', 483.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6187', 'Fábio Colaborador', 'cancelado', 181.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7379', 'Gisele Colaborador', 'cancelado', 133.79, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7125', 'Hugo Colaborador', 'pendente', 41.25, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0320e87dbf', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6612', 'Ana Valor', 'ativo', 386.12, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1146', 'Bruno Valor', 'concluido', 201.46, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3728', 'Carla Valor', 'ativo', 477.28, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4936', 'Diego Valor', 'ativo', 269.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2564', 'Elena Valor', 'ativo', 275.64, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8834', 'Fábio Valor', 'concluido', 138.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1969', 'Gisele Valor', 'pendente', 429.69, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5051', 'Hugo Valor', 'cancelado', 370.51, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0320e87dbf');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4487', 'Ana Centro', 'cancelado', 444.87, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9503', 'Bruno Centro', 'cancelado', 185.03, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7406', 'Carla Centro', 'concluido', 124.06, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6767', 'Diego Centro', 'cancelado', 227.67, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8533', 'Elena Centro', 'pendente', 505.33, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4426', 'Fábio Centro', 'concluido', 174.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4251', 'Gisele Centro', 'cancelado', 202.51, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0320e87dbf');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4241', 'Hugo Centro', 'pendente', 62.41, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0320e87dbf');
