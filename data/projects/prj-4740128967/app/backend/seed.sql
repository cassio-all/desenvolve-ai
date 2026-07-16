-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4740128967
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4152', 'Ana Nota', 'ativo', 11.52, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2233', 'Bruno Nota', 'pendente', 392.33, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5879', 'Carla Nota', 'cancelado', 348.79, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3218', 'Diego Nota', 'concluido', 432.18, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9883', 'Elena Nota', 'cancelado', 418.83, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3686', 'Fábio Nota', 'concluido', 346.86, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4521', 'Gisele Nota', 'pendente', 285.21, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9993', 'Hugo Nota', 'pendente', 299.93, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4740128967');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2489', 'Ana Colaborador', 'pendente', 44.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4740128967', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2891', 'Bruno Colaborador', 'cancelado', 128.91, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4740128967', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7693', 'Carla Colaborador', 'pendente', 286.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4740128967', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5280', 'Diego Colaborador', 'ativo', 422.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4740128967', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2467', 'Elena Colaborador', 'cancelado', 264.67, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4740128967', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3194', 'Fábio Colaborador', 'concluido', 401.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4740128967', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6256', 'Gisele Colaborador', 'ativo', 192.56, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4740128967', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6416', 'Hugo Colaborador', 'ativo', 314.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4740128967', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2092', 'Ana Valor', 'ativo', 280.92, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4818', 'Bruno Valor', 'concluido', 178.18, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9324', 'Carla Valor', 'ativo', 213.24, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3747', 'Diego Valor', 'cancelado', 237.47, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4866', 'Elena Valor', 'concluido', 58.66, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2060', 'Fábio Valor', 'ativo', 460.6, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1500', 'Gisele Valor', 'ativo', 335.0, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2551', 'Hugo Valor', 'cancelado', 175.51, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4740128967');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1271', 'Ana Centro', 'cancelado', 92.71, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2796', 'Bruno Centro', 'ativo', 37.96, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6448', 'Carla Centro', 'ativo', 114.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7855', 'Diego Centro', 'cancelado', 18.55, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3521', 'Elena Centro', 'pendente', 55.21, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4328', 'Fábio Centro', 'ativo', 93.28, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5826', 'Gisele Centro', 'concluido', 78.26, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4740128967');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8596', 'Hugo Centro', 'ativo', 75.96, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4740128967');
