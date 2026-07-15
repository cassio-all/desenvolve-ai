-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-07e55157de
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9168', 'Ana Nota', 'ativo', 331.68, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7676', 'Bruno Nota', 'ativo', 366.76, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2274', 'Carla Nota', 'concluido', 302.74, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6217', 'Diego Nota', 'pendente', 312.17, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-1096', 'Elena Nota', 'ativo', 460.96, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9449', 'Fábio Nota', 'pendente', 64.49, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5602', 'Gisele Nota', 'concluido', 136.02, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4829', 'Hugo Nota', 'pendente', 158.29, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-07e55157de');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7766', 'Ana Colaborador', 'concluido', 357.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-07e55157de', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8552', 'Bruno Colaborador', 'ativo', 15.52, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-07e55157de', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2182', 'Carla Colaborador', 'concluido', 41.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-07e55157de', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1910', 'Diego Colaborador', 'concluido', 19.1, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-07e55157de', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5302', 'Elena Colaborador', 'concluido', 53.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-07e55157de', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3632', 'Fábio Colaborador', 'ativo', 306.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-07e55157de', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4527', 'Gisele Colaborador', 'cancelado', 355.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-07e55157de', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1335', 'Hugo Colaborador', 'cancelado', 133.35, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-07e55157de', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7502', 'Ana Valor', 'concluido', 55.02, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9385', 'Bruno Valor', 'pendente', 83.85, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1002', 'Carla Valor', 'concluido', 190.02, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3048', 'Diego Valor', 'ativo', 170.48, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5105', 'Elena Valor', 'pendente', 301.05, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1681', 'Fábio Valor', 'pendente', 166.81, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3035', 'Gisele Valor', 'cancelado', 290.35, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8626', 'Hugo Valor', 'concluido', 506.26, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-07e55157de');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7138', 'Ana Centro', 'concluido', 221.38, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3499', 'Bruno Centro', 'cancelado', 294.99, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6864', 'Carla Centro', 'ativo', 308.64, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8974', 'Diego Centro', 'concluido', 149.74, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7177', 'Elena Centro', 'pendente', 371.77, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5663', 'Fábio Centro', 'cancelado', 426.63, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6853', 'Gisele Centro', 'pendente', 118.53, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-07e55157de');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7200', 'Hugo Centro', 'ativo', 432.0, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-07e55157de');
