-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c02e539178
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1089', 'Ana Nota', 'pendente', 90.89, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8532', 'Bruno Nota', 'ativo', 275.32, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7912', 'Carla Nota', 'ativo', 439.12, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2235', 'Diego Nota', 'cancelado', 472.35, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2397', 'Elena Nota', 'pendente', 33.97, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4840', 'Fábio Nota', 'ativo', 58.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7267', 'Gisele Nota', 'cancelado', 482.67, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8595', 'Hugo Nota', 'cancelado', 85.95, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c02e539178');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4383', 'Ana Colaborador', 'cancelado', 263.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c02e539178', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9402', 'Bruno Colaborador', 'concluido', 14.02, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c02e539178', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3385', 'Carla Colaborador', 'pendente', 43.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c02e539178', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1268', 'Diego Colaborador', 'ativo', 222.68, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c02e539178', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2892', 'Elena Colaborador', 'ativo', 368.92, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c02e539178', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8550', 'Fábio Colaborador', 'concluido', 295.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c02e539178', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2289', 'Gisele Colaborador', 'pendente', 282.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c02e539178', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2317', 'Hugo Colaborador', 'pendente', 443.17, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c02e539178', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7791', 'Ana Valor', 'cancelado', 47.91, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1791', 'Bruno Valor', 'cancelado', 367.91, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6111', 'Carla Valor', 'cancelado', 451.11, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7591', 'Diego Valor', 'cancelado', 495.91, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4218', 'Elena Valor', 'concluido', 392.18, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3168', 'Fábio Valor', 'ativo', 481.68, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-4273', 'Gisele Valor', 'pendente', 362.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5550', 'Hugo Valor', 'concluido', 185.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c02e539178');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3735', 'Ana Centro', 'cancelado', 127.35, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4208', 'Bruno Centro', 'ativo', 32.08, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5962', 'Carla Centro', 'concluido', 509.62, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4373', 'Diego Centro', 'pendente', 343.73, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6116', 'Elena Centro', 'ativo', 471.16, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1354', 'Fábio Centro', 'concluido', 243.54, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4762', 'Gisele Centro', 'concluido', 77.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c02e539178');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1553', 'Hugo Centro', 'pendente', 495.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c02e539178');
