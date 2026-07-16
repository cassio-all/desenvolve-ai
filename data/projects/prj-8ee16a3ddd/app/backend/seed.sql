-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8ee16a3ddd
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8764', 'Ana Nota', 'ativo', 157.64, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1992', 'Bruno Nota', 'ativo', 179.92, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1258', 'Carla Nota', 'concluido', 142.58, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9134', 'Diego Nota', 'concluido', 251.34, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2667', 'Elena Nota', 'cancelado', 246.67, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5163', 'Fábio Nota', 'cancelado', 11.63, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2619', 'Gisele Nota', 'cancelado', 306.19, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3228', 'Hugo Nota', 'ativo', 72.28, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6185', 'Ana Colaborador', 'pendente', 81.85, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3003', 'Bruno Colaborador', 'cancelado', 120.03, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8031', 'Carla Colaborador', 'cancelado', 150.31, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8354', 'Diego Colaborador', 'concluido', 393.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7986', 'Elena Colaborador', 'concluido', 289.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5969', 'Fábio Colaborador', 'pendente', 199.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4766', 'Gisele Colaborador', 'concluido', 167.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4571', 'Hugo Colaborador', 'cancelado', 275.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8ee16a3ddd', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7245', 'Ana Valor', 'pendente', 32.45, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4803', 'Bruno Valor', 'cancelado', 348.03, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6429', 'Carla Valor', 'pendente', 54.29, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8511', 'Diego Valor', 'cancelado', 385.11, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1975', 'Elena Valor', 'cancelado', 99.75, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2018', 'Fábio Valor', 'concluido', 60.18, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1804', 'Gisele Valor', 'ativo', 28.04, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4897', 'Hugo Valor', 'pendente', 278.97, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3009', 'Ana Centro', 'pendente', 500.09, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1827', 'Bruno Centro', 'cancelado', 138.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6432', 'Carla Centro', 'ativo', 294.32, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2401', 'Diego Centro', 'pendente', 254.01, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2486', 'Elena Centro', 'concluido', 154.86, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3645', 'Fábio Centro', 'pendente', 446.45, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7415', 'Gisele Centro', 'cancelado', 414.15, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8467', 'Hugo Centro', 'cancelado', 454.67, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8ee16a3ddd');
