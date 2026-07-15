-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8135c1f878
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8771', 'Ana Nota', 'cancelado', 27.71, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5620', 'Bruno Nota', 'ativo', 96.2, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9543', 'Carla Nota', 'cancelado', 45.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1263', 'Diego Nota', 'cancelado', 112.63, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3220', 'Elena Nota', 'ativo', 182.2, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1867', 'Fábio Nota', 'cancelado', 348.67, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1330', 'Gisele Nota', 'concluido', 443.3, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2555', 'Hugo Nota', 'cancelado', 335.55, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8135c1f878');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5741', 'Ana Colaborador', 'pendente', 297.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8135c1f878', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5618', 'Bruno Colaborador', 'concluido', 366.18, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8135c1f878', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4755', 'Carla Colaborador', 'cancelado', 177.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8135c1f878', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3819', 'Diego Colaborador', 'cancelado', 468.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8135c1f878', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2369', 'Elena Colaborador', 'pendente', 103.69, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8135c1f878', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4762', 'Fábio Colaborador', 'concluido', 77.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8135c1f878', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9661', 'Gisele Colaborador', 'pendente', 86.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8135c1f878', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1578', 'Hugo Colaborador', 'concluido', 15.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8135c1f878', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2905', 'Ana Valor', 'pendente', 189.05, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7795', 'Bruno Valor', 'cancelado', 247.95, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3886', 'Carla Valor', 'concluido', 228.86, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1672', 'Diego Valor', 'ativo', 346.72, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5999', 'Elena Valor', 'cancelado', 229.99, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3896', 'Fábio Valor', 'ativo', 398.96, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5613', 'Gisele Valor', 'pendente', 86.13, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4954', 'Hugo Valor', 'concluido', 509.54, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8135c1f878');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3114', 'Ana Centro', 'concluido', 391.14, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6262', 'Bruno Centro', 'concluido', 52.62, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7521', 'Carla Centro', 'pendente', 465.21, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2325', 'Diego Centro', 'pendente', 203.25, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8112', 'Elena Centro', 'ativo', 371.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7038', 'Fábio Centro', 'concluido', 100.38, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2631', 'Gisele Centro', 'cancelado', 486.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8135c1f878');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2553', 'Hugo Centro', 'pendente', 505.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8135c1f878');
