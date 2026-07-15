-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c2e50f14fe
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8387', 'Ana Nota', 'cancelado', 153.87, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-7556', 'Bruno Nota', 'ativo', 75.56, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3090', 'Carla Nota', 'concluido', 30.9, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8297', 'Diego Nota', 'pendente', 382.97, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2190', 'Elena Nota', 'concluido', 161.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8954', 'Fábio Nota', 'concluido', 179.54, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3509', 'Gisele Nota', 'pendente', 165.09, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2809', 'Hugo Nota', 'pendente', 248.09, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c2e50f14fe');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4548', 'Ana Colaborador', 'ativo', 35.48, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8583', 'Bruno Colaborador', 'cancelado', 475.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3316', 'Carla Colaborador', 'ativo', 293.16, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2035', 'Diego Colaborador', 'cancelado', 470.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5930', 'Elena Colaborador', 'concluido', 79.3, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6738', 'Fábio Colaborador', 'concluido', 137.38, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4638', 'Gisele Colaborador', 'concluido', 476.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5916', 'Hugo Colaborador', 'ativo', 219.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c2e50f14fe', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8311', 'Ana Valor', 'cancelado', 33.11, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6595', 'Bruno Valor', 'cancelado', 435.95, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3310', 'Carla Valor', 'concluido', 103.1, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3047', 'Diego Valor', 'cancelado', 270.47, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5026', 'Elena Valor', 'concluido', 10.26, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9665', 'Fábio Valor', 'pendente', 196.65, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1450', 'Gisele Valor', 'concluido', 414.5, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2827', 'Hugo Valor', 'cancelado', 288.27, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c2e50f14fe');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5090', 'Ana Centro', 'concluido', 270.9, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8931', 'Bruno Centro', 'cancelado', 499.31, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4173', 'Carla Centro', 'pendente', 71.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3349', 'Diego Centro', 'pendente', 183.49, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2611', 'Elena Centro', 'cancelado', 316.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6025', 'Fábio Centro', 'pendente', 170.25, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9700', 'Gisele Centro', 'ativo', 407.0, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4867', 'Hugo Centro', 'cancelado', 188.67, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c2e50f14fe');
