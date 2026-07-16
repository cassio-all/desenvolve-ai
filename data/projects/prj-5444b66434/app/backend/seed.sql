-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5444b66434
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5114', 'Ana Nota', 'concluido', 61.14, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2848', 'Bruno Nota', 'ativo', 218.48, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-3775', 'Carla Nota', 'cancelado', 87.75, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8586', 'Diego Nota', 'concluido', 255.86, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3535', 'Elena Nota', 'cancelado', 15.35, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1258', 'Fábio Nota', 'concluido', 372.58, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5007', 'Gisele Nota', 'cancelado', 110.07, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8221', 'Hugo Nota', 'pendente', 272.21, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-5444b66434');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1483', 'Ana Colaborador', 'cancelado', 294.83, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5444b66434', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3587', 'Bruno Colaborador', 'cancelado', 245.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5444b66434', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1593', 'Carla Colaborador', 'pendente', 375.93, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5444b66434', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9786', 'Diego Colaborador', 'concluido', 447.86, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5444b66434', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9698', 'Elena Colaborador', 'concluido', 316.98, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5444b66434', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7109', 'Fábio Colaborador', 'pendente', 11.09, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5444b66434', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8118', 'Gisele Colaborador', 'concluido', 51.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5444b66434', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7110', 'Hugo Colaborador', 'concluido', 61.1, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5444b66434', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-4110', 'Ana Valor', 'concluido', 51.1, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6151', 'Bruno Valor', 'cancelado', 51.51, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2243', 'Carla Valor', 'cancelado', 362.43, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4617', 'Diego Valor', 'pendente', 76.17, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6555', 'Elena Valor', 'cancelado', 155.55, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1661', 'Fábio Valor', 'pendente', 476.61, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6558', 'Gisele Valor', 'concluido', 275.58, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6074', 'Hugo Valor', 'concluido', 160.74, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-5444b66434');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4497', 'Ana Centro', 'pendente', 504.97, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8337', 'Bruno Centro', 'pendente', 323.37, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1960', 'Carla Centro', 'ativo', 229.6, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5737', 'Diego Centro', 'pendente', 127.37, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2622', 'Elena Centro', 'concluido', 46.22, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8333', 'Fábio Centro', 'pendente', 73.33, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5542', 'Gisele Centro', 'concluido', 115.42, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-5444b66434');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9398', 'Hugo Centro', 'concluido', 133.98, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-5444b66434');
