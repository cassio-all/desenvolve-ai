-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-77b8ea9dc4
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6698', 'Ana Nota', 'concluido', 216.98, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2122', 'Bruno Nota', 'concluido', 11.22, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2316', 'Carla Nota', 'ativo', 333.16, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8925', 'Diego Nota', 'pendente', 399.25, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5815', 'Elena Nota', 'cancelado', 478.15, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5833', 'Fábio Nota', 'pendente', 348.33, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4545', 'Gisele Nota', 'pendente', 245.45, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9091', 'Hugo Nota', 'cancelado', 150.91, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6312', 'Ana Colaborador', 'ativo', 213.12, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3780', 'Bruno Colaborador', 'ativo', 197.8, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3408', 'Carla Colaborador', 'ativo', 24.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2068', 'Diego Colaborador', 'ativo', 390.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4477', 'Elena Colaborador', 'pendente', 34.77, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3656', 'Fábio Colaborador', 'ativo', 176.56, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6360', 'Gisele Colaborador', 'ativo', 273.6, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1693', 'Hugo Colaborador', 'pendente', 36.93, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-77b8ea9dc4', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6656', 'Ana Valor', 'ativo', 256.56, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1265', 'Bruno Valor', 'pendente', 382.65, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6862', 'Carla Valor', 'concluido', 108.62, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2071', 'Diego Valor', 'cancelado', 20.71, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3313', 'Elena Valor', 'pendente', 463.13, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6819', 'Fábio Valor', 'cancelado', 378.19, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8458', 'Gisele Valor', 'concluido', 234.58, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8494', 'Hugo Valor', 'concluido', 54.94, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5751', 'Ana Centro', 'cancelado', 427.51, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8628', 'Bruno Centro', 'ativo', 176.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9181', 'Carla Centro', 'pendente', 281.81, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5642', 'Diego Centro', 'concluido', 256.42, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6923', 'Elena Centro', 'cancelado', 79.23, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1200', 'Fábio Centro', 'ativo', 242.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3806', 'Gisele Centro', 'concluido', 408.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9795', 'Hugo Centro', 'cancelado', 407.95, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-77b8ea9dc4');
