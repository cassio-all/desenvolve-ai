-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b8c7218209
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2659', 'Ana Nota', 'cancelado', 326.59, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7081', 'Bruno Nota', 'pendente', 290.81, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6797', 'Carla Nota', 'pendente', 367.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9985', 'Diego Nota', 'pendente', 409.85, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4176', 'Elena Nota', 'ativo', 211.76, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6015', 'Fábio Nota', 'cancelado', 370.15, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5260', 'Gisele Nota', 'ativo', 162.6, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3610', 'Hugo Nota', 'concluido', 436.1, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-b8c7218209');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4572', 'Ana Colaborador', 'ativo', 405.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b8c7218209', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2302', 'Bruno Colaborador', 'concluido', 83.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b8c7218209', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6032', 'Carla Colaborador', 'ativo', 460.32, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b8c7218209', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7777', 'Diego Colaborador', 'pendente', 497.77, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b8c7218209', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7065', 'Elena Colaborador', 'pendente', 10.65, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b8c7218209', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3054', 'Fábio Colaborador', 'concluido', 40.54, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b8c7218209', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3948', 'Gisele Colaborador', 'ativo', 279.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b8c7218209', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9569', 'Hugo Colaborador', 'pendente', 75.69, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b8c7218209', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7600', 'Ana Valor', 'ativo', 26.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6417', 'Bruno Valor', 'pendente', 474.17, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2361', 'Carla Valor', 'pendente', 353.61, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1469', 'Diego Valor', 'pendente', 354.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9378', 'Elena Valor', 'concluido', 63.78, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1683', 'Fábio Valor', 'cancelado', 256.83, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1074', 'Gisele Valor', 'concluido', 170.74, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1618', 'Hugo Valor', 'concluido', 466.18, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-b8c7218209');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5501', 'Ana Centro', 'pendente', 135.01, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1693', 'Bruno Centro', 'pendente', 226.93, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3245', 'Carla Centro', 'pendente', 272.45, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2234', 'Diego Centro', 'concluido', 332.34, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9451', 'Elena Centro', 'cancelado', 434.51, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2276', 'Fábio Centro', 'ativo', 172.76, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9558', 'Gisele Centro', 'concluido', 425.58, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b8c7218209');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2218', 'Hugo Centro', 'concluido', 372.18, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b8c7218209');
