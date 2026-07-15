-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5675108225
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5954', 'Ana Nota', 'concluido', 449.54, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-4593', 'Bruno Nota', 'pendente', 195.93, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4366', 'Carla Nota', 'concluido', 93.66, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-6387', 'Diego Nota', 'cancelado', 283.87, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4432', 'Elena Nota', 'ativo', 454.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9840', 'Fábio Nota', 'ativo', 148.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5674', 'Gisele Nota', 'concluido', 326.74, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5804', 'Hugo Nota', 'ativo', 158.04, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5675108225');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4076', 'Ana Colaborador', 'ativo', 320.76, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5675108225', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8843', 'Bruno Colaborador', 'cancelado', 328.43, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5675108225', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4966', 'Carla Colaborador', 'concluido', 269.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5675108225', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1814', 'Diego Colaborador', 'concluido', 318.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5675108225', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5935', 'Elena Colaborador', 'cancelado', 309.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5675108225', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5185', 'Fábio Colaborador', 'pendente', 91.85, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5675108225', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3894', 'Gisele Colaborador', 'concluido', 148.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5675108225', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9756', 'Hugo Colaborador', 'ativo', 187.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5675108225', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8583', 'Ana Valor', 'cancelado', 75.83, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-9772', 'Bruno Valor', 'ativo', 227.72, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7412', 'Carla Valor', 'ativo', 154.12, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4382', 'Diego Valor', 'concluido', 153.82, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3115', 'Elena Valor', 'cancelado', 361.15, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8882', 'Fábio Valor', 'concluido', 368.82, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6001', 'Gisele Valor', 'pendente', 360.01, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6064', 'Hugo Valor', 'ativo', 440.64, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5675108225');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6869', 'Ana Centro', 'pendente', 78.69, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7973', 'Bruno Centro', 'pendente', 309.73, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6992', 'Carla Centro', 'ativo', 399.92, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5881', 'Diego Centro', 'pendente', 228.81, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1562', 'Elena Centro', 'concluido', 425.62, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9565', 'Fábio Centro', 'pendente', 195.65, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2606', 'Gisele Centro', 'concluido', 196.06, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5675108225');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6393', 'Hugo Centro', 'pendente', 313.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5675108225');
