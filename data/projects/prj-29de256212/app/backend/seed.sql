-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-29de256212
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-3564', 'Ana Nota', 'ativo', 295.64, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8746', 'Bruno Nota', 'concluido', 327.46, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8115', 'Carla Nota', 'cancelado', 221.15, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6930', 'Diego Nota', 'concluido', 39.3, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9315', 'Elena Nota', 'cancelado', 193.15, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5511', 'Fábio Nota', 'cancelado', 185.11, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4660', 'Gisele Nota', 'ativo', 406.6, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-4271', 'Hugo Nota', 'cancelado', 312.71, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-29de256212');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9376', 'Ana Colaborador', 'ativo', 73.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-29de256212', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8898', 'Bruno Colaborador', 'concluido', 308.98, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-29de256212', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7338', 'Carla Colaborador', 'concluido', 113.38, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-29de256212', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7620', 'Diego Colaborador', 'ativo', 416.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-29de256212', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3117', 'Elena Colaborador', 'pendente', 391.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-29de256212', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4381', 'Fábio Colaborador', 'pendente', 23.81, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-29de256212', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5394', 'Gisele Colaborador', 'concluido', 193.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-29de256212', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6906', 'Hugo Colaborador', 'concluido', 199.06, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-29de256212', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6474', 'Ana Valor', 'concluido', 274.74, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1702', 'Bruno Valor', 'concluido', 467.02, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4345', 'Carla Valor', 'pendente', 443.45, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7654', 'Diego Valor', 'concluido', 316.54, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4806', 'Elena Valor', 'concluido', 48.06, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2672', 'Fábio Valor', 'ativo', 366.72, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9615', 'Gisele Valor', 'cancelado', 236.15, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3722', 'Hugo Valor', 'concluido', 497.22, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-29de256212');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6708', 'Ana Centro', 'ativo', 307.08, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8375', 'Bruno Centro', 'cancelado', 403.75, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4518', 'Carla Centro', 'concluido', 495.18, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8055', 'Diego Centro', 'cancelado', 380.55, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7260', 'Elena Centro', 'ativo', 362.6, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3086', 'Fábio Centro', 'concluido', 20.86, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4834', 'Gisele Centro', 'concluido', 258.34, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-29de256212');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9254', 'Hugo Centro', 'concluido', 412.54, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-29de256212');
