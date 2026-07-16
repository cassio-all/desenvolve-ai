-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d43a3b96eb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7294', 'Ana Nota', 'concluido', 22.94, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1938', 'Bruno Nota', 'concluido', 339.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5849', 'Carla Nota', 'pendente', 258.49, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7458', 'Diego Nota', 'concluido', 234.58, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7187', 'Elena Nota', 'cancelado', 231.87, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3631', 'Fábio Nota', 'cancelado', 466.31, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8080', 'Gisele Nota', 'ativo', 30.8, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8201', 'Hugo Nota', 'pendente', 82.01, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d43a3b96eb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1592', 'Ana Colaborador', 'ativo', 25.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2148', 'Bruno Colaborador', 'ativo', 281.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3184', 'Carla Colaborador', 'ativo', 311.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2933', 'Diego Colaborador', 'pendente', 89.33, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2952', 'Elena Colaborador', 'ativo', 169.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8212', 'Fábio Colaborador', 'ativo', 462.12, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2447', 'Gisele Colaborador', 'cancelado', 464.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4958', 'Hugo Colaborador', 'concluido', 49.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d43a3b96eb', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7166', 'Ana Valor', 'concluido', 391.66, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2246', 'Bruno Valor', 'concluido', 32.46, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2138', 'Carla Valor', 'concluido', 121.38, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7615', 'Diego Valor', 'cancelado', 296.15, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8549', 'Elena Valor', 'pendente', 365.49, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9858', 'Fábio Valor', 'concluido', 138.58, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5475', 'Gisele Valor', 'cancelado', 264.75, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7482', 'Hugo Valor', 'concluido', 354.82, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d43a3b96eb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4025', 'Ana Centro', 'pendente', 240.25, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7406', 'Bruno Centro', 'concluido', 14.06, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2221', 'Carla Centro', 'pendente', 102.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2263', 'Diego Centro', 'cancelado', 242.63, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1036', 'Elena Centro', 'ativo', 100.36, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4125', 'Fábio Centro', 'pendente', 271.25, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7805', 'Gisele Centro', 'pendente', 118.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3798', 'Hugo Centro', 'concluido', 257.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d43a3b96eb');
