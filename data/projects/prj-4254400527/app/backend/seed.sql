-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4254400527
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6160', 'Ana Nota', 'ativo', 241.6, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9273', 'Bruno Nota', 'pendente', 362.73, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9648', 'Carla Nota', 'ativo', 146.48, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-2334', 'Diego Nota', 'concluido', 153.34, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2006', 'Elena Nota', 'concluido', 40.06, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8354', 'Fábio Nota', 'concluido', 383.54, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-2286', 'Gisele Nota', 'concluido', 42.86, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2978', 'Hugo Nota', 'concluido', 179.78, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-4254400527');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9435', 'Ana Colaborador', 'cancelado', 74.35, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4254400527', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7381', 'Bruno Colaborador', 'pendente', 193.81, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4254400527', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2115', 'Carla Colaborador', 'cancelado', 141.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4254400527', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8080', 'Diego Colaborador', 'ativo', 370.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4254400527', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9564', 'Elena Colaborador', 'ativo', 85.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4254400527', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3698', 'Fábio Colaborador', 'concluido', 476.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4254400527', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4966', 'Gisele Colaborador', 'concluido', 269.66, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4254400527', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9078', 'Hugo Colaborador', 'concluido', 40.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4254400527', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5500', 'Ana Valor', 'ativo', 165.0, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4778', 'Bruno Valor', 'concluido', 417.78, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8561', 'Carla Valor', 'pendente', 255.61, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1605', 'Diego Valor', 'pendente', 176.05, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8643', 'Elena Valor', 'cancelado', 446.43, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3911', 'Fábio Valor', 'cancelado', 489.11, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6954', 'Gisele Valor', 'concluido', 369.54, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6444', 'Hugo Valor', 'ativo', 394.44, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-4254400527');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7355', 'Ana Centro', 'cancelado', 33.55, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9934', 'Bruno Centro', 'concluido', 469.34, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1034', 'Carla Centro', 'concluido', 300.34, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8877', 'Diego Centro', 'pendente', 128.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6882', 'Elena Centro', 'concluido', 168.82, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1766', 'Fábio Centro', 'concluido', 477.66, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3635', 'Gisele Centro', 'cancelado', 106.35, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-4254400527');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1653', 'Hugo Centro', 'pendente', 236.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-4254400527');
