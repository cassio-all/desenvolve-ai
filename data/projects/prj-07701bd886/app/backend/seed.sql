-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-07701bd886
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4023', 'Ana Nota', 'cancelado', 500.23, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6887', 'Bruno Nota', 'cancelado', 178.87, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-4385', 'Carla Nota', 'pendente', 43.85, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8752', 'Diego Nota', 'ativo', 357.52, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9329', 'Elena Nota', 'pendente', 163.29, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-5259', 'Fábio Nota', 'cancelado', 232.59, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7227', 'Gisele Nota', 'cancelado', 322.27, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-7442', 'Hugo Nota', 'concluido', 224.42, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-07701bd886');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2092', 'Ana Colaborador', 'ativo', 230.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-07701bd886', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8264', 'Bruno Colaborador', 'ativo', 462.64, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-07701bd886', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9412', 'Carla Colaborador', 'ativo', 484.12, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-07701bd886', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5911', 'Diego Colaborador', 'cancelado', 259.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-07701bd886', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9819', 'Elena Colaborador', 'cancelado', 128.19, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-07701bd886', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2773', 'Fábio Colaborador', 'pendente', 57.73, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-07701bd886', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8288', 'Gisele Colaborador', 'ativo', 332.88, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-07701bd886', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7033', 'Hugo Colaborador', 'pendente', 330.33, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-07701bd886', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8954', 'Ana Valor', 'concluido', 189.54, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3834', 'Bruno Valor', 'concluido', 438.34, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4422', 'Carla Valor', 'concluido', 504.22, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-1674', 'Diego Valor', 'concluido', 326.74, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6396', 'Elena Valor', 'ativo', 213.96, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-2969', 'Fábio Valor', 'pendente', 199.69, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9856', 'Gisele Valor', 'ativo', 118.56, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4302', 'Hugo Valor', 'concluido', 83.02, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-07701bd886');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4459', 'Ana Centro', 'cancelado', 184.59, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4415', 'Bruno Centro', 'cancelado', 54.15, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6604', 'Carla Centro', 'ativo', 396.04, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8936', 'Diego Centro', 'ativo', 389.36, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4814', 'Elena Centro', 'concluido', 168.14, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2382', 'Fábio Centro', 'concluido', 13.82, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6455', 'Gisele Centro', 'cancelado', 454.55, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-07701bd886');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8853', 'Hugo Centro', 'pendente', 228.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-07701bd886');
