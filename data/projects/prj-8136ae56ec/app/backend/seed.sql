-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8136ae56ec
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7137', 'Ana Nota', 'pendente', 481.37, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9338', 'Bruno Nota', 'concluido', 163.38, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1667', 'Carla Nota', 'cancelado', 366.67, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9639', 'Diego Nota', 'cancelado', 136.39, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8219', 'Elena Nota', 'cancelado', 502.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3674', 'Fábio Nota', 'concluido', 196.74, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4419', 'Gisele Nota', 'cancelado', 44.19, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8672', 'Hugo Nota', 'ativo', 466.72, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-8136ae56ec');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8495', 'Ana Colaborador', 'cancelado', 454.95, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8859', 'Bruno Colaborador', 'cancelado', 138.59, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1387', 'Carla Colaborador', 'cancelado', 473.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7966', 'Diego Colaborador', 'concluido', 219.66, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5066', 'Elena Colaborador', 'concluido', 250.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9913', 'Fábio Colaborador', 'pendente', 39.13, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2686', 'Gisele Colaborador', 'concluido', 26.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7143', 'Hugo Colaborador', 'cancelado', 261.43, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8136ae56ec', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5773', 'Ana Valor', 'pendente', 507.73, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5973', 'Bruno Valor', 'pendente', 189.73, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6898', 'Carla Valor', 'concluido', 158.98, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8469', 'Diego Valor', 'pendente', 254.69, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-7955', 'Elena Valor', 'cancelado', 109.55, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5285', 'Fábio Valor', 'pendente', 462.85, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2972', 'Gisele Valor', 'ativo', 249.72, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6050', 'Hugo Valor', 'concluido', 300.5, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-8136ae56ec');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-2744', 'Ana Centro', 'ativo', 297.44, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3897', 'Bruno Centro', 'pendente', 318.97, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2518', 'Carla Centro', 'concluido', 65.18, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4562', 'Diego Centro', 'concluido', 445.62, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4075', 'Elena Centro', 'cancelado', 470.75, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6192', 'Fábio Centro', 'ativo', 191.92, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2962', 'Gisele Centro', 'concluido', 499.62, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-8136ae56ec');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5680', 'Hugo Centro', 'ativo', 146.8, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-8136ae56ec');
