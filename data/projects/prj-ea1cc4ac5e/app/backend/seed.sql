-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ea1cc4ac5e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2367', 'Ana Nota', 'cancelado', 173.67, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8785', 'Bruno Nota', 'pendente', 437.85, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3290', 'Carla Nota', 'concluido', 132.9, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9578', 'Diego Nota', 'concluido', 105.78, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9485', 'Elena Nota', 'pendente', 44.85, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3214', 'Fábio Nota', 'concluido', 72.14, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2473', 'Gisele Nota', 'pendente', 154.73, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4393', 'Hugo Nota', 'pendente', 23.93, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6553', 'Ana Colaborador', 'pendente', 455.53, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1645', 'Bruno Colaborador', 'pendente', 276.45, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6312', 'Carla Colaborador', 'ativo', 383.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5891', 'Diego Colaborador', 'cancelado', 18.91, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9304', 'Elena Colaborador', 'ativo', 53.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5317', 'Fábio Colaborador', 'pendente', 123.17, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5249', 'Gisele Colaborador', 'pendente', 242.49, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8394', 'Hugo Colaborador', 'concluido', 33.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9271', 'Ana Valor', 'cancelado', 492.71, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9212', 'Bruno Valor', 'ativo', 392.12, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3220', 'Carla Valor', 'ativo', 412.2, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6342', 'Diego Valor', 'concluido', 483.42, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5613', 'Elena Valor', 'pendente', 86.13, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4810', 'Fábio Valor', 'concluido', 88.1, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9453', 'Gisele Valor', 'pendente', 444.53, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3406', 'Hugo Valor', 'concluido', 494.06, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8565', 'Ana Centro', 'pendente', 355.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2293', 'Bruno Centro', 'pendente', 82.93, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3557', 'Carla Centro', 'pendente', 45.57, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7732', 'Diego Centro', 'ativo', 497.32, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9190', 'Elena Centro', 'concluido', 501.9, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2450', 'Fábio Centro', 'concluido', 54.5, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3624', 'Gisele Centro', 'ativo', 276.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1780', 'Hugo Centro', 'ativo', 227.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ea1cc4ac5e');
