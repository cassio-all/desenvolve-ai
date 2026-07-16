-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dca4efdbfe
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7732', 'Ana Nota', 'ativo', 277.32, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5918', 'Bruno Nota', 'concluido', 489.18, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5877', 'Carla Nota', 'pendente', 508.77, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7853', 'Diego Nota', 'pendente', 38.53, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3651', 'Elena Nota', 'cancelado', 386.51, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2077', 'Fábio Nota', 'pendente', 130.77, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8613', 'Gisele Nota', 'pendente', 246.13, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9048', 'Hugo Nota', 'ativo', 490.48, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dca4efdbfe');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2331', 'Ana Colaborador', 'cancelado', 233.31, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7239', 'Bruno Colaborador', 'cancelado', 192.39, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2649', 'Carla Colaborador', 'pendente', 236.49, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3408', 'Diego Colaborador', 'ativo', 394.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2438', 'Elena Colaborador', 'concluido', 214.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2278', 'Fábio Colaborador', 'concluido', 502.78, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2680', 'Gisele Colaborador', 'ativo', 226.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6276', 'Hugo Colaborador', 'ativo', 232.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dca4efdbfe', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1310', 'Ana Valor', 'concluido', 73.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5269', 'Bruno Valor', 'pendente', 102.69, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9898', 'Carla Valor', 'concluido', 188.98, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8869', 'Diego Valor', 'pendente', 38.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8638', 'Elena Valor', 'concluido', 276.38, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5490', 'Fábio Valor', 'concluido', 44.9, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5209', 'Gisele Valor', 'pendente', 452.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5857', 'Hugo Valor', 'pendente', 308.57, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dca4efdbfe');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3668', 'Ana Centro', 'ativo', 286.68, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5703', 'Bruno Centro', 'cancelado', 357.03, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6127', 'Carla Centro', 'cancelado', 471.27, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9277', 'Diego Centro', 'pendente', 272.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9914', 'Elena Centro', 'concluido', 29.14, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6588', 'Fábio Centro', 'ativo', 85.88, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2064', 'Gisele Centro', 'ativo', 450.64, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7427', 'Hugo Centro', 'cancelado', 444.27, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dca4efdbfe');
