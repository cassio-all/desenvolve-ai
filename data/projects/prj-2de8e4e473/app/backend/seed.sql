-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2de8e4e473
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2476', 'Ana Nota', 'ativo', 274.76, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1304', 'Bruno Nota', 'ativo', 483.04, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8422', 'Carla Nota', 'concluido', 154.22, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5479', 'Diego Nota', 'cancelado', 14.79, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4674', 'Elena Nota', 'concluido', 206.74, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3688', 'Fábio Nota', 'ativo', 176.88, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9268', 'Gisele Nota', 'ativo', 462.68, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-3065', 'Hugo Nota', 'pendente', 200.65, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2de8e4e473');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3988', 'Ana Colaborador', 'ativo', 339.88, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3246', 'Bruno Colaborador', 'concluido', 472.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5830', 'Carla Colaborador', 'concluido', 208.3, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4422', 'Diego Colaborador', 'concluido', 154.22, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8402', 'Elena Colaborador', 'concluido', 124.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4297', 'Fábio Colaborador', 'pendente', 392.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5192', 'Gisele Colaborador', 'ativo', 301.92, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3829', 'Hugo Colaborador', 'pendente', 458.29, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2de8e4e473', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3633', 'Ana Valor', 'pendente', 476.33, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7935', 'Bruno Valor', 'cancelado', 199.35, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9494', 'Carla Valor', 'concluido', 174.94, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6302', 'Diego Valor', 'concluido', 493.02, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8794', 'Elena Valor', 'concluido', 167.94, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-1989', 'Fábio Valor', 'pendente', 489.89, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6517', 'Gisele Valor', 'pendente', 45.17, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5980', 'Hugo Valor', 'ativo', 189.8, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2de8e4e473');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7750', 'Ana Centro', 'concluido', 477.5, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9113', 'Bruno Centro', 'pendente', 51.13, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1000', 'Carla Centro', 'ativo', 60.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6848', 'Diego Centro', 'ativo', 108.48, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6219', 'Elena Centro', 'cancelado', 122.19, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8289', 'Fábio Centro', 'pendente', 102.89, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3011', 'Gisele Centro', 'cancelado', 100.11, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2de8e4e473');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7958', 'Hugo Centro', 'concluido', 269.58, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2de8e4e473');
