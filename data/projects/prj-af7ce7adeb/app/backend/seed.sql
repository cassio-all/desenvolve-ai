-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-af7ce7adeb
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2947', 'Ana Nota', 'cancelado', 359.47, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7508', 'Bruno Nota', 'ativo', 165.08, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2065', 'Carla Nota', 'pendente', 440.65, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8002', 'Diego Nota', 'concluido', 440.02, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1850', 'Elena Nota', 'concluido', 208.5, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3553', 'Fábio Nota', 'pendente', 85.53, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4709', 'Gisele Nota', 'pendente', 337.09, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8620', 'Hugo Nota', 'ativo', 176.2, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-af7ce7adeb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8120', 'Ana Colaborador', 'ativo', 501.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4694', 'Bruno Colaborador', 'concluido', 476.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4604', 'Carla Colaborador', 'ativo', 486.04, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9758', 'Diego Colaborador', 'concluido', 97.58, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2650', 'Elena Colaborador', 'concluido', 416.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6388', 'Fábio Colaborador', 'ativo', 213.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9523', 'Gisele Colaborador', 'cancelado', 345.23, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6218', 'Hugo Colaborador', 'concluido', 122.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-af7ce7adeb', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2232', 'Ana Valor', 'ativo', 252.32, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5136', 'Bruno Valor', 'ativo', 21.36, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2843', 'Carla Valor', 'cancelado', 148.43, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4388', 'Diego Valor', 'ativo', 373.88, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1838', 'Elena Valor', 'concluido', 308.38, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7998', 'Fábio Valor', 'concluido', 299.98, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9279', 'Gisele Valor', 'cancelado', 432.79, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1665', 'Hugo Valor', 'pendente', 406.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-af7ce7adeb');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2911', 'Ana Centro', 'cancelado', 359.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8637', 'Bruno Centro', 'pendente', 286.37, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1718', 'Carla Centro', 'concluido', 477.18, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1530', 'Diego Centro', 'concluido', 255.3, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5581', 'Elena Centro', 'pendente', 275.81, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5206', 'Fábio Centro', 'concluido', 12.06, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1354', 'Gisele Centro', 'concluido', 353.54, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1767', 'Hugo Centro', 'cancelado', 127.67, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-af7ce7adeb');
