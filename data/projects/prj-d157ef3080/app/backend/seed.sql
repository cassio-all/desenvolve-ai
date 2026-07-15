-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d157ef3080
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3729', 'Ana Nota', 'pendente', 287.29, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3563', 'Bruno Nota', 'cancelado', 25.63, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6992', 'Carla Nota', 'ativo', 339.92, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2570', 'Diego Nota', 'concluido', 125.7, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4224', 'Elena Nota', 'ativo', 82.24, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9770', 'Fábio Nota', 'concluido', 247.7, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8557', 'Gisele Nota', 'pendente', 385.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1375', 'Hugo Nota', 'cancelado', 43.75, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d157ef3080');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4878', 'Ana Colaborador', 'concluido', 328.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d157ef3080', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3737', 'Bruno Colaborador', 'pendente', 47.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d157ef3080', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2446', 'Carla Colaborador', 'concluido', 24.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d157ef3080', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5700', 'Diego Colaborador', 'ativo', 307.0, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d157ef3080', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6449', 'Elena Colaborador', 'pendente', 484.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d157ef3080', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9917', 'Fábio Colaborador', 'pendente', 459.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d157ef3080', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9195', 'Gisele Colaborador', 'cancelado', 51.95, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d157ef3080', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2018', 'Hugo Colaborador', 'concluido', 460.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d157ef3080', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1266', 'Ana Valor', 'concluido', 52.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6900', 'Bruno Valor', 'ativo', 59.0, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1770', 'Carla Valor', 'concluido', 197.7, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-9355', 'Diego Valor', 'cancelado', 273.55, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3332', 'Elena Valor', 'ativo', 263.32, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4258', 'Fábio Valor', 'concluido', 162.58, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6574', 'Gisele Valor', 'concluido', 255.74, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3230', 'Hugo Valor', 'concluido', 202.3, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d157ef3080');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2741', 'Ana Centro', 'pendente', 107.41, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7385', 'Bruno Centro', 'pendente', 363.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4084', 'Carla Centro', 'ativo', 270.84, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2288', 'Diego Centro', 'ativo', 142.88, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8613', 'Elena Centro', 'pendente', 46.13, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4537', 'Fábio Centro', 'pendente', 115.37, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6537', 'Gisele Centro', 'pendente', 215.37, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d157ef3080');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5148', 'Hugo Centro', 'ativo', 81.48, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d157ef3080');
