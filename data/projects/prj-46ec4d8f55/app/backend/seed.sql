-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-46ec4d8f55
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8800', 'Ana Nota', 'ativo', 28.0, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5173', 'Bruno Nota', 'pendente', 241.73, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5343', 'Carla Nota', 'cancelado', 503.43, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5946', 'Diego Nota', 'concluido', 309.46, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5401', 'Elena Nota', 'pendente', 384.01, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2243', 'Fábio Nota', 'cancelado', 52.43, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4909', 'Gisele Nota', 'pendente', 229.09, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9183', 'Hugo Nota', 'cancelado', 301.83, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-46ec4d8f55');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3992', 'Ana Colaborador', 'ativo', 409.92, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1692', 'Bruno Colaborador', 'ativo', 116.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7513', 'Carla Colaborador', 'pendente', 165.13, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8654', 'Diego Colaborador', 'concluido', 126.54, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8948', 'Elena Colaborador', 'ativo', 299.48, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9560', 'Fábio Colaborador', 'ativo', 85.6, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2402', 'Gisele Colaborador', 'concluido', 54.02, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2388', 'Hugo Colaborador', 'ativo', 123.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-46ec4d8f55', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-9390', 'Ana Valor', 'concluido', 393.9, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4341', 'Bruno Valor', 'pendente', 133.41, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3461', 'Carla Valor', 'pendente', 274.61, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-8404', 'Diego Valor', 'ativo', 444.04, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3522', 'Elena Valor', 'concluido', 485.22, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9514', 'Fábio Valor', 'concluido', 345.14, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6997', 'Gisele Valor', 'pendente', 119.97, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5563', 'Hugo Valor', 'cancelado', 215.63, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-46ec4d8f55');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4963', 'Ana Centro', 'cancelado', 369.63, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1161', 'Bruno Centro', 'pendente', 131.61, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2588', 'Carla Centro', 'ativo', 155.88, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7899', 'Diego Centro', 'cancelado', 388.99, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5311', 'Elena Centro', 'cancelado', 473.11, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7875', 'Fábio Centro', 'cancelado', 368.75, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1957', 'Gisele Centro', 'pendente', 249.57, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6766', 'Hugo Centro', 'concluido', 277.66, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-46ec4d8f55');
