-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-26ad45845d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6604', 'Ana Nota', 'ativo', 66.04, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1147', 'Bruno Nota', 'cancelado', 201.47, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7668', 'Carla Nota', 'ativo', 106.68, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8024', 'Diego Nota', 'ativo', 120.24, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5466', 'Elena Nota', 'concluido', 184.66, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4380', 'Fábio Nota', 'ativo', 93.8, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2152', 'Gisele Nota', 'ativo', 461.52, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7051', 'Hugo Nota', 'cancelado', 450.51, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-26ad45845d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1201', 'Ana Colaborador', 'pendente', 352.01, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-26ad45845d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8200', 'Bruno Colaborador', 'ativo', 492.0, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-26ad45845d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3753', 'Carla Colaborador', 'pendente', 347.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-26ad45845d', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4351', 'Diego Colaborador', 'cancelado', 463.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-26ad45845d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4635', 'Elena Colaborador', 'cancelado', 476.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-26ad45845d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1561', 'Fábio Colaborador', 'pendente', 235.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-26ad45845d', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4266', 'Gisele Colaborador', 'concluido', 102.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-26ad45845d', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9701', 'Hugo Colaborador', 'pendente', 427.01, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-26ad45845d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1148', 'Ana Valor', 'ativo', 141.48, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6367', 'Bruno Valor', 'cancelado', 113.67, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2707', 'Carla Valor', 'cancelado', 37.07, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6687', 'Diego Valor', 'cancelado', 146.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6270', 'Elena Valor', 'concluido', 212.7, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7563', 'Fábio Valor', 'cancelado', 495.63, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9228', 'Gisele Valor', 'ativo', 422.28, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1949', 'Hugo Valor', 'pendente', 49.49, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-26ad45845d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2136', 'Ana Centro', 'ativo', 321.36, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3962', 'Bruno Centro', 'concluido', 439.62, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3928', 'Carla Centro', 'ativo', 479.28, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1169', 'Diego Centro', 'pendente', 31.69, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2902', 'Elena Centro', 'concluido', 129.02, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5235', 'Fábio Centro', 'cancelado', 422.35, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9040', 'Gisele Centro', 'ativo', 180.4, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-26ad45845d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6893', 'Hugo Centro', 'pendente', 508.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-26ad45845d');
