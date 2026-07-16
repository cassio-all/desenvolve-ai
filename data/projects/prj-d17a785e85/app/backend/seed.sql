-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d17a785e85
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4919', 'Ana Nota', 'cancelado', 379.19, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5410', 'Bruno Nota', 'concluido', 84.1, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4086', 'Carla Nota', 'concluido', 290.86, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8860', 'Diego Nota', 'ativo', 508.6, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-6636', 'Elena Nota', 'ativo', 466.36, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-7775', 'Fábio Nota', 'cancelado', 507.75, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9654', 'Gisele Nota', 'concluido', 436.54, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2913', 'Hugo Nota', 'pendente', 29.13, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d17a785e85');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4509', 'Ana Colaborador', 'pendente', 445.09, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d17a785e85', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2484', 'Bruno Colaborador', 'ativo', 414.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d17a785e85', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8915', 'Carla Colaborador', 'cancelado', 209.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d17a785e85', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2332', 'Diego Colaborador', 'ativo', 323.32, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d17a785e85', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5483', 'Elena Colaborador', 'cancelado', 384.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d17a785e85', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4750', 'Fábio Colaborador', 'concluido', 377.5, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d17a785e85', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4188', 'Gisele Colaborador', 'ativo', 491.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d17a785e85', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8819', 'Hugo Colaborador', 'cancelado', 168.19, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d17a785e85', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8158', 'Ana Valor', 'concluido', 31.58, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5747', 'Bruno Valor', 'cancelado', 257.47, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8669', 'Carla Valor', 'pendente', 26.69, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6923', 'Diego Valor', 'cancelado', 199.23, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8051', 'Elena Valor', 'cancelado', 340.51, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4224', 'Fábio Valor', 'ativo', 152.24, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-8532', 'Gisele Valor', 'ativo', 315.32, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4230', 'Hugo Valor', 'concluido', 302.3, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d17a785e85');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6014', 'Ana Centro', 'concluido', 400.14, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-6199', 'Bruno Centro', 'cancelado', 151.99, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8193', 'Carla Centro', 'pendente', 231.93, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4952', 'Diego Centro', 'ativo', 359.52, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4629', 'Elena Centro', 'pendente', 176.29, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5622', 'Fábio Centro', 'concluido', 236.22, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9604', 'Gisele Centro', 'ativo', 196.04, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d17a785e85');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4023', 'Hugo Centro', 'cancelado', 450.23, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d17a785e85');
