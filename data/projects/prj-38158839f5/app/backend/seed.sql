-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-38158839f5
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9018', 'Ana Nota', 'concluido', 480.18, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4827', 'Bruno Nota', 'cancelado', 18.27, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1854', 'Carla Nota', 'concluido', 458.54, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8394', 'Diego Nota', 'concluido', 423.94, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9893', 'Elena Nota', 'pendente', 58.93, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4994', 'Fábio Nota', 'concluido', 109.94, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4332', 'Gisele Nota', 'ativo', 353.32, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2217', 'Hugo Nota', 'pendente', 122.17, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-38158839f5');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5208', 'Ana Colaborador', 'ativo', 152.08, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-38158839f5', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3091', 'Bruno Colaborador', 'cancelado', 220.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-38158839f5', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5730', 'Carla Colaborador', 'concluido', 227.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-38158839f5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4313', 'Diego Colaborador', 'pendente', 323.13, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-38158839f5', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8325', 'Elena Colaborador', 'pendente', 43.25, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-38158839f5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6533', 'Fábio Colaborador', 'pendente', 145.33, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-38158839f5', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8216', 'Gisele Colaborador', 'ativo', 152.16, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-38158839f5', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5941', 'Hugo Colaborador', 'pendente', 39.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-38158839f5', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5082', 'Ana Valor', 'concluido', 360.82, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4004', 'Bruno Valor', 'ativo', 310.04, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2840', 'Carla Valor', 'ativo', 58.4, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8253', 'Diego Valor', 'pendente', 272.53, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1708', 'Elena Valor', 'ativo', 47.08, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4950', 'Fábio Valor', 'concluido', 149.5, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9781', 'Gisele Valor', 'pendente', 467.81, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7315', 'Hugo Valor', 'cancelado', 133.15, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-38158839f5');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9203', 'Ana Centro', 'cancelado', 452.03, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7992', 'Bruno Centro', 'ativo', 109.92, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3168', 'Carla Centro', 'ativo', 481.68, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4408', 'Diego Centro', 'ativo', 464.08, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3435', 'Elena Centro', 'cancelado', 14.35, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4494', 'Fábio Centro', 'concluido', 244.94, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4108', 'Gisele Centro', 'ativo', 431.08, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-38158839f5');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4290', 'Hugo Centro', 'concluido', 392.9, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-38158839f5');
