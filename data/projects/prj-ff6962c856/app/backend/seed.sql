-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ff6962c856
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9733', 'Ana Nota', 'pendente', 137.33, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-3258', 'Bruno Nota', 'concluido', 132.58, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5983', 'Carla Nota', 'cancelado', 179.83, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5693', 'Diego Nota', 'pendente', 216.93, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4852', 'Elena Nota', 'ativo', 288.52, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-6112', 'Fábio Nota', 'ativo', 31.12, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1638', 'Gisele Nota', 'concluido', 126.38, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3820', 'Hugo Nota', 'ativo', 318.2, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-ff6962c856');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8502', 'Ana Colaborador', 'concluido', 165.02, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ff6962c856', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4186', 'Bruno Colaborador', 'concluido', 241.86, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ff6962c856', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2335', 'Carla Colaborador', 'cancelado', 93.35, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ff6962c856', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1826', 'Diego Colaborador', 'concluido', 128.26, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ff6962c856', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2215', 'Elena Colaborador', 'cancelado', 362.15, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ff6962c856', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2041', 'Fábio Colaborador', 'pendente', 390.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ff6962c856', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2080', 'Gisele Colaborador', 'ativo', 410.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ff6962c856', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3453', 'Hugo Colaborador', 'pendente', 74.53, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ff6962c856', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4596', 'Ana Valor', 'ativo', 65.96, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7809', 'Bruno Valor', 'pendente', 98.09, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7054', 'Carla Valor', 'concluido', 450.54, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1765', 'Diego Valor', 'pendente', 237.65, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4615', 'Elena Valor', 'cancelado', 116.15, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1310', 'Fábio Valor', 'concluido', 323.1, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5510', 'Gisele Valor', 'concluido', 35.1, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3197', 'Hugo Valor', 'pendente', 281.97, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-ff6962c856');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7586', 'Ana Centro', 'concluido', 305.86, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6687', 'Bruno Centro', 'cancelado', 126.87, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6190', 'Carla Centro', 'concluido', 401.9, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9628', 'Diego Centro', 'ativo', 36.28, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9472', 'Elena Centro', 'ativo', 124.72, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8180', 'Fábio Centro', 'ativo', 21.8, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7734', 'Gisele Centro', 'concluido', 27.34, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-ff6962c856');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4590', 'Hugo Centro', 'concluido', 175.9, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-ff6962c856');
