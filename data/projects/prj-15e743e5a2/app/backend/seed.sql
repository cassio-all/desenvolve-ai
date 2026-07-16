-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-15e743e5a2
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1902', 'Ana Nota', 'concluido', 389.02, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4647', 'Bruno Nota', 'cancelado', 406.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1690', 'Carla Nota', 'concluido', 156.9, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7263', 'Diego Nota', 'cancelado', 422.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8060', 'Elena Nota', 'ativo', 310.6, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9608', 'Fábio Nota', 'ativo', 296.08, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9757', 'Gisele Nota', 'pendente', 437.57, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3280', 'Hugo Nota', 'ativo', 472.8, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-15e743e5a2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9815', 'Ana Colaborador', 'cancelado', 18.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8212', 'Bruno Colaborador', 'ativo', 452.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5725', 'Carla Colaborador', 'pendente', 227.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2496', 'Diego Colaborador', 'ativo', 104.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9488', 'Elena Colaborador', 'ativo', 434.88, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9052', 'Fábio Colaborador', 'ativo', 400.52, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3632', 'Gisele Colaborador', 'ativo', 86.32, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1132', 'Hugo Colaborador', 'ativo', 241.32, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-15e743e5a2', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1687', 'Ana Valor', 'cancelado', 216.87, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4113', 'Bruno Valor', 'pendente', 81.13, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4955', 'Carla Valor', 'cancelado', 389.55, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7915', 'Diego Valor', 'cancelado', 359.15, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8552', 'Elena Valor', 'ativo', 485.52, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3147', 'Fábio Valor', 'cancelado', 281.47, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4203', 'Gisele Valor', 'cancelado', 32.03, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4975', 'Hugo Valor', 'cancelado', 69.75, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-15e743e5a2');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9985', 'Ana Centro', 'pendente', 389.85, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5767', 'Bruno Centro', 'cancelado', 317.67, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5111', 'Carla Centro', 'cancelado', 251.11, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4588', 'Diego Centro', 'ativo', 295.88, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5088', 'Elena Centro', 'ativo', 300.88, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1955', 'Fábio Centro', 'cancelado', 289.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4168', 'Gisele Centro', 'ativo', 141.68, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-15e743e5a2');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1635', 'Hugo Centro', 'cancelado', 206.35, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-15e743e5a2');
