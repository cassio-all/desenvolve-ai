-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ccac1c52ef
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4539', 'Ana Nota', 'cancelado', 325.39, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2385', 'Bruno Nota', 'pendente', 333.85, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5925', 'Carla Nota', 'pendente', 459.25, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8529', 'Diego Nota', 'pendente', 475.29, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7781', 'Elena Nota', 'pendente', 407.81, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2813', 'Fábio Nota', 'pendente', 368.13, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3507', 'Gisele Nota', 'cancelado', 65.07, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9948', 'Hugo Nota', 'ativo', 329.48, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ccac1c52ef');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8059', 'Ana Colaborador', 'cancelado', 180.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7279', 'Bruno Colaborador', 'cancelado', 242.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4326', 'Carla Colaborador', 'concluido', 433.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2917', 'Diego Colaborador', 'pendente', 229.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3090', 'Elena Colaborador', 'concluido', 110.9, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2605', 'Fábio Colaborador', 'pendente', 366.05, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3641', 'Gisele Colaborador', 'pendente', 226.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7834', 'Hugo Colaborador', 'concluido', 488.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ccac1c52ef', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2563', 'Ana Valor', 'cancelado', 455.63, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9945', 'Bruno Valor', 'pendente', 479.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5553', 'Carla Valor', 'pendente', 405.53, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2174', 'Diego Valor', 'concluido', 111.74, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7916', 'Elena Valor', 'ativo', 269.16, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3587', 'Fábio Valor', 'cancelado', 345.87, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5080', 'Gisele Valor', 'ativo', 260.8, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9222', 'Hugo Valor', 'concluido', 12.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ccac1c52ef');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9681', 'Ana Centro', 'pendente', 336.81, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8689', 'Bruno Centro', 'pendente', 456.89, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9666', 'Carla Centro', 'concluido', 456.66, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9218', 'Diego Centro', 'concluido', 192.18, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8098', 'Elena Centro', 'concluido', 10.98, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1018', 'Fábio Centro', 'concluido', 490.18, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9020', 'Gisele Centro', 'ativo', 360.2, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9305', 'Hugo Centro', 'pendente', 503.05, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ccac1c52ef');
