-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4b02043056
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-1177', 'Ana Nota', 'pendente', 31.77, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5418', 'Bruno Nota', 'concluido', 294.18, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6830', 'Carla Nota', 'concluido', 398.3, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5918', 'Diego Nota', 'concluido', 369.18, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8595', 'Elena Nota', 'cancelado', 35.95, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7960', 'Fábio Nota', 'ativo', 179.6, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-3887', 'Gisele Nota', 'cancelado', 148.87, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9094', 'Hugo Nota', 'concluido', 330.94, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4b02043056');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8260', 'Ana Colaborador', 'ativo', 182.6, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4b02043056', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6419', 'Bruno Colaborador', 'cancelado', 134.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4b02043056', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1229', 'Carla Colaborador', 'pendente', 282.29, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4b02043056', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2945', 'Diego Colaborador', 'pendente', 329.45, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4b02043056', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2044', 'Elena Colaborador', 'ativo', 200.44, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4b02043056', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1576', 'Fábio Colaborador', 'ativo', 285.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4b02043056', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8910', 'Gisele Colaborador', 'concluido', 279.1, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4b02043056', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6144', 'Hugo Colaborador', 'ativo', 431.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4b02043056', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9767', 'Ana Valor', 'cancelado', 467.67, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2255', 'Bruno Valor', 'cancelado', 122.55, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4259', 'Carla Valor', 'cancelado', 382.59, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7301', 'Diego Valor', 'pendente', 383.01, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6507', 'Elena Valor', 'cancelado', 185.07, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8853', 'Fábio Valor', 'pendente', 458.53, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3500', 'Gisele Valor', 'ativo', 15.0, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3928', 'Hugo Valor', 'ativo', 469.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4b02043056');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8774', 'Ana Centro', 'concluido', 357.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3121', 'Bruno Centro', 'pendente', 221.21, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8678', 'Carla Centro', 'concluido', 166.78, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-3831', 'Diego Centro', 'cancelado', 28.31, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4827', 'Elena Centro', 'cancelado', 488.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4255', 'Fábio Centro', 'cancelado', 502.55, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3074', 'Gisele Centro', 'concluido', 490.74, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4b02043056');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5368', 'Hugo Centro', 'ativo', 53.68, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4b02043056');
