-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-abd0a0f440
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7301', 'Ana Nota', 'pendente', 363.01, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8252', 'Bruno Nota', 'ativo', 402.52, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3452', 'Carla Nota', 'ativo', 424.52, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-7991', 'Diego Nota', 'cancelado', 249.91, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2826', 'Elena Nota', 'concluido', 148.26, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8732', 'Fábio Nota', 'ativo', 127.32, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1861', 'Gisele Nota', 'pendente', 138.61, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6036', 'Hugo Nota', 'ativo', 110.36, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-abd0a0f440');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1051', 'Ana Colaborador', 'cancelado', 60.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9727', 'Bruno Colaborador', 'cancelado', 197.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2605', 'Carla Colaborador', 'pendente', 156.05, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9846', 'Diego Colaborador', 'concluido', 298.46, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2855', 'Elena Colaborador', 'cancelado', 388.55, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1404', 'Fábio Colaborador', 'ativo', 434.04, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9182', 'Gisele Colaborador', 'concluido', 201.82, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7011', 'Hugo Colaborador', 'cancelado', 220.11, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-abd0a0f440', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1350', 'Ana Valor', 'concluido', 383.5, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2610', 'Bruno Valor', 'concluido', 506.1, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1936', 'Carla Valor', 'ativo', 399.36, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2392', 'Diego Valor', 'ativo', 293.92, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8486', 'Elena Valor', 'concluido', 54.86, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3334', 'Fábio Valor', 'concluido', 313.34, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6273', 'Gisele Valor', 'pendente', 262.73, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-9302', 'Hugo Valor', 'concluido', 83.02, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-abd0a0f440');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1099', 'Ana Centro', 'cancelado', 10.99, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8038', 'Bruno Centro', 'concluido', 20.38, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9255', 'Carla Centro', 'cancelado', 462.55, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8353', 'Diego Centro', 'pendente', 363.53, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2800', 'Elena Centro', 'ativo', 18.0, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6005', 'Fábio Centro', 'pendente', 110.05, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5379', 'Gisele Centro', 'cancelado', 343.79, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-abd0a0f440');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4893', 'Hugo Centro', 'pendente', 338.93, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-abd0a0f440');
