-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dce70a5e1f
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4452', 'Ana Nota', 'ativo', 184.52, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1428', 'Bruno Nota', 'ativo', 494.28, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8493', 'Carla Nota', 'pendente', 174.93, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8751', 'Diego Nota', 'cancelado', 287.51, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2485', 'Elena Nota', 'pendente', 94.85, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1460', 'Fábio Nota', 'ativo', 134.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7325', 'Gisele Nota', 'pendente', 353.25, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9895', 'Hugo Nota', 'cancelado', 498.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dce70a5e1f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4266', 'Ana Colaborador', 'concluido', 182.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5826', 'Bruno Colaborador', 'concluido', 508.26, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4272', 'Carla Colaborador', 'ativo', 352.72, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4699', 'Diego Colaborador', 'cancelado', 276.99, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3526', 'Elena Colaborador', 'concluido', 225.26, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4925', 'Fábio Colaborador', 'pendente', 349.25, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5903', 'Gisele Colaborador', 'cancelado', 29.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6855', 'Hugo Colaborador', 'cancelado', 438.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dce70a5e1f', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3585', 'Ana Valor', 'pendente', 115.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2831', 'Bruno Valor', 'cancelado', 168.31, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1028', 'Carla Valor', 'ativo', 100.28, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3949', 'Diego Valor', 'pendente', 489.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9817', 'Elena Valor', 'pendente', 208.17, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2541', 'Fábio Valor', 'pendente', 225.41, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5865', 'Gisele Valor', 'pendente', 78.65, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3256', 'Hugo Valor', 'ativo', 32.56, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dce70a5e1f');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5257', 'Ana Centro', 'pendente', 422.57, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3030', 'Bruno Centro', 'concluido', 400.3, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6160', 'Carla Centro', 'ativo', 351.6, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2426', 'Diego Centro', 'concluido', 164.26, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4107', 'Elena Centro', 'cancelado', 171.07, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1440', 'Fábio Centro', 'ativo', 264.4, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9329', 'Gisele Centro', 'pendente', 233.29, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4094', 'Hugo Centro', 'concluido', 350.94, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dce70a5e1f');
