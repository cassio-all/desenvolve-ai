-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c787762157
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6661', 'Ana Nota', 'pendente', 446.61, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5171', 'Bruno Nota', 'cancelado', 491.71, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-1230', 'Carla Nota', 'concluido', 322.3, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5614', 'Diego Nota', 'concluido', 166.14, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8760', 'Elena Nota', 'ativo', 247.6, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8497', 'Fábio Nota', 'pendente', 214.97, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7866', 'Gisele Nota', 'concluido', 178.66, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5697', 'Hugo Nota', 'pendente', 76.97, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c787762157');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2757', 'Ana Colaborador', 'pendente', 357.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c787762157', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4121', 'Bruno Colaborador', 'pendente', 411.21, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c787762157', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7440', 'Carla Colaborador', 'ativo', 274.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c787762157', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5449', 'Diego Colaborador', 'pendente', 484.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c787762157', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4465', 'Elena Colaborador', 'pendente', 224.65, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c787762157', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2632', 'Fábio Colaborador', 'ativo', 486.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c787762157', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6670', 'Gisele Colaborador', 'concluido', 466.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c787762157', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7677', 'Hugo Colaborador', 'pendente', 286.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c787762157', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-1607', 'Ana Valor', 'cancelado', 456.07, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4873', 'Bruno Valor', 'pendente', 368.73, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4666', 'Carla Valor', 'concluido', 506.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5336', 'Diego Valor', 'ativo', 83.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5806', 'Elena Valor', 'concluido', 158.06, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7389', 'Fábio Valor', 'pendente', 33.89, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9151', 'Gisele Valor', 'cancelado', 161.51, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7828', 'Hugo Valor', 'ativo', 88.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c787762157');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7053', 'Ana Centro', 'pendente', 180.53, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8585', 'Bruno Centro', 'pendente', 275.85, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5698', 'Carla Centro', 'concluido', 476.98, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5380', 'Diego Centro', 'ativo', 13.8, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4215', 'Elena Centro', 'cancelado', 392.15, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1548', 'Fábio Centro', 'ativo', 25.48, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3160', 'Gisele Centro', 'ativo', 431.6, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c787762157');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9659', 'Hugo Centro', 'cancelado', 476.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c787762157');
