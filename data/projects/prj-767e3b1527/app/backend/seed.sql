-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-767e3b1527
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4154', 'Ana Nota', 'concluido', 411.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5394', 'Bruno Nota', 'concluido', 323.94, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9374', 'Carla Nota', 'concluido', 223.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4815', 'Diego Nota', 'cancelado', 288.15, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4808', 'Elena Nota', 'ativo', 258.08, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5514', 'Fábio Nota', 'concluido', 205.14, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4220', 'Gisele Nota', 'ativo', 92.2, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4595', 'Hugo Nota', 'cancelado', 395.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-767e3b1527');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5898', 'Ana Colaborador', 'concluido', 418.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-767e3b1527', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8513', 'Bruno Colaborador', 'pendente', 35.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-767e3b1527', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6446', 'Carla Colaborador', 'concluido', 124.46, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-767e3b1527', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4952', 'Diego Colaborador', 'ativo', 29.52, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-767e3b1527', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1916', 'Elena Colaborador', 'ativo', 329.16, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-767e3b1527', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3812', 'Fábio Colaborador', 'ativo', 498.12, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-767e3b1527', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1739', 'Gisele Colaborador', 'cancelado', 367.39, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-767e3b1527', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6554', 'Hugo Colaborador', 'concluido', 445.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-767e3b1527', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6798', 'Ana Valor', 'concluido', 327.98, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4281', 'Bruno Valor', 'pendente', 122.81, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8385', 'Carla Valor', 'pendente', 323.85, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6449', 'Diego Valor', 'pendente', 174.49, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2298', 'Elena Valor', 'concluido', 152.98, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3886', 'Fábio Valor', 'concluido', 308.86, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3759', 'Gisele Valor', 'cancelado', 377.59, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5159', 'Hugo Valor', 'cancelado', 191.59, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-767e3b1527');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6095', 'Ana Centro', 'cancelado', 40.95, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4613', 'Bruno Centro', 'pendente', 96.13, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2952', 'Carla Centro', 'ativo', 349.52, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6780', 'Diego Centro', 'ativo', 197.8, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1062', 'Elena Centro', 'concluido', 390.62, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5288', 'Fábio Centro', 'ativo', 402.88, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2352', 'Gisele Centro', 'ativo', 373.52, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-767e3b1527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8657', 'Hugo Centro', 'pendente', 146.57, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-767e3b1527');
