-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0b9adf883e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8414', 'Ana Nota', 'concluido', 264.14, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4716', 'Bruno Nota', 'ativo', 97.16, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8199', 'Carla Nota', 'cancelado', 381.99, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7891', 'Diego Nota', 'cancelado', 148.91, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7283', 'Elena Nota', 'cancelado', 252.83, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5868', 'Fábio Nota', 'ativo', 508.68, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7381', 'Gisele Nota', 'pendente', 373.81, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3406', 'Hugo Nota', 'concluido', 434.06, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-0b9adf883e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8288', 'Ana Colaborador', 'ativo', 92.88, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7511', 'Bruno Colaborador', 'cancelado', 135.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4122', 'Carla Colaborador', 'concluido', 111.22, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8646', 'Diego Colaborador', 'concluido', 176.46, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1999', 'Elena Colaborador', 'cancelado', 509.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6431', 'Fábio Colaborador', 'cancelado', 24.31, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6597', 'Gisele Colaborador', 'pendente', 165.97, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3462', 'Hugo Colaborador', 'concluido', 334.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0b9adf883e', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8672', 'Ana Valor', 'ativo', 46.72, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3245', 'Bruno Valor', 'pendente', 282.45, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1566', 'Carla Valor', 'concluido', 35.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4958', 'Diego Valor', 'concluido', 419.58, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8901', 'Elena Valor', 'pendente', 139.01, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3447', 'Fábio Valor', 'cancelado', 484.47, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5977', 'Gisele Valor', 'pendente', 299.77, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9098', 'Hugo Valor', 'concluido', 60.98, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-0b9adf883e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7377', 'Ana Centro', 'pendente', 293.77, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9992', 'Bruno Centro', 'ativo', 389.92, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3919', 'Carla Centro', 'cancelado', 389.19, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4433', 'Diego Centro', 'pendente', 64.33, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4449', 'Elena Centro', 'pendente', 204.49, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3274', 'Fábio Centro', 'concluido', 422.74, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8429', 'Gisele Centro', 'pendente', 264.29, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-0b9adf883e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5232', 'Hugo Centro', 'ativo', 32.32, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-0b9adf883e');
