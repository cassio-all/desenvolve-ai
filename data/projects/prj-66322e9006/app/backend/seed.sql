-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-66322e9006
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1809', 'Ana Nota', 'pendente', 408.09, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7366', 'Bruno Nota', 'concluido', 273.66, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9757', 'Carla Nota', 'pendente', 477.57, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9185', 'Diego Nota', 'pendente', 41.85, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1318', 'Elena Nota', 'concluido', 303.18, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4096', 'Fábio Nota', 'ativo', 10.96, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1966', 'Gisele Nota', 'concluido', 419.66, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9473', 'Hugo Nota', 'pendente', 414.73, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-66322e9006');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5085', 'Ana Colaborador', 'pendente', 500.85, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-66322e9006', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4010', 'Bruno Colaborador', 'concluido', 310.1, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-66322e9006', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4019', 'Carla Colaborador', 'cancelado', 460.19, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-66322e9006', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3677', 'Diego Colaborador', 'pendente', 56.77, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-66322e9006', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3688', 'Elena Colaborador', 'ativo', 56.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-66322e9006', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7488', 'Fábio Colaborador', 'ativo', 264.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-66322e9006', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8799', 'Gisele Colaborador', 'cancelado', 487.99, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-66322e9006', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7263', 'Hugo Colaborador', 'cancelado', 152.63, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-66322e9006', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4014', 'Ana Valor', 'concluido', 150.14, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9498', 'Bruno Valor', 'concluido', 314.98, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6087', 'Carla Valor', 'cancelado', 250.87, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1714', 'Diego Valor', 'concluido', 47.14, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3575', 'Elena Valor', 'cancelado', 305.75, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4614', 'Fábio Valor', 'concluido', 56.14, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9244', 'Gisele Valor', 'ativo', 342.44, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1471', 'Hugo Valor', 'cancelado', 164.71, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-66322e9006');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9787', 'Ana Centro', 'cancelado', 307.87, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3269', 'Bruno Centro', 'pendente', 292.69, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3611', 'Carla Centro', 'cancelado', 256.11, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1811', 'Diego Centro', 'cancelado', 268.11, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5732', 'Elena Centro', 'ativo', 417.32, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6967', 'Fábio Centro', 'cancelado', 49.67, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4989', 'Gisele Centro', 'pendente', 219.89, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-66322e9006');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5809', 'Hugo Centro', 'pendente', 428.09, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-66322e9006');
