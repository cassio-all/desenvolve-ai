-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-adcb71e052
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7896', 'Ana Nota', 'ativo', 268.96, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-8421', 'Bruno Nota', 'pendente', 264.21, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9185', 'Carla Nota', 'pendente', 281.85, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1926', 'Diego Nota', 'concluido', 379.26, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-7950', 'Elena Nota', 'concluido', 389.5, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7887', 'Fábio Nota', 'cancelado', 88.87, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7092', 'Gisele Nota', 'ativo', 310.92, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1670', 'Hugo Nota', 'concluido', 216.7, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-adcb71e052');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7394', 'Ana Colaborador', 'concluido', 473.94, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-adcb71e052', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4060', 'Bruno Colaborador', 'ativo', 250.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-adcb71e052', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6347', 'Carla Colaborador', 'cancelado', 363.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-adcb71e052', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1604', 'Diego Colaborador', 'ativo', 296.04, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-adcb71e052', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2386', 'Elena Colaborador', 'concluido', 273.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-adcb71e052', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5390', 'Fábio Colaborador', 'concluido', 203.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-adcb71e052', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1189', 'Gisele Colaborador', 'pendente', 131.89, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-adcb71e052', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9464', 'Hugo Colaborador', 'ativo', 14.64, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-adcb71e052', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5985', 'Ana Valor', 'pendente', 129.85, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3589', 'Bruno Valor', 'pendente', 235.89, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7216', 'Carla Valor', 'ativo', 492.16, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2075', 'Diego Valor', 'cancelado', 480.75, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-5235', 'Elena Valor', 'cancelado', 82.35, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8262', 'Fábio Valor', 'concluido', 452.62, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8623', 'Gisele Valor', 'cancelado', 506.23, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3779', 'Hugo Valor', 'cancelado', 387.79, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-adcb71e052');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9208', 'Ana Centro', 'ativo', 42.08, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4901', 'Bruno Centro', 'pendente', 149.01, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4400', 'Carla Centro', 'ativo', 314.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2664', 'Diego Centro', 'ativo', 76.64, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3208', 'Elena Centro', 'ativo', 342.08, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-4486', 'Fábio Centro', 'concluido', 344.86, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9929', 'Gisele Centro', 'pendente', 239.29, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-adcb71e052');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7962', 'Hugo Centro', 'concluido', 479.62, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-adcb71e052');
