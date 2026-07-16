-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2b48df4743
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5633', 'Ana Nota', 'pendente', 406.33, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2733', 'Bruno Nota', 'pendente', 97.33, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9580', 'Carla Nota', 'ativo', 285.8, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5768', 'Diego Nota', 'ativo', 217.68, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-5401', 'Elena Nota', 'pendente', 434.01, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4579', 'Fábio Nota', 'cancelado', 495.79, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5091', 'Gisele Nota', 'cancelado', 370.91, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1538', 'Hugo Nota', 'concluido', 435.38, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2b48df4743');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2469', 'Ana Colaborador', 'pendente', 214.69, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2b48df4743', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3196', 'Bruno Colaborador', 'ativo', 261.96, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2b48df4743', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7778', 'Carla Colaborador', 'concluido', 457.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2b48df4743', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3092', 'Diego Colaborador', 'ativo', 110.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2b48df4743', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7106', 'Elena Colaborador', 'concluido', 291.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2b48df4743', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8832', 'Fábio Colaborador', 'ativo', 448.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2b48df4743', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5391', 'Gisele Colaborador', 'cancelado', 123.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2b48df4743', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9318', 'Hugo Colaborador', 'concluido', 293.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2b48df4743', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2144', 'Ana Valor', 'ativo', 361.44, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-6990', 'Bruno Valor', 'concluido', 119.9, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-6683', 'Carla Valor', 'cancelado', 466.83, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2268', 'Diego Valor', 'ativo', 242.68, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-8896', 'Elena Valor', 'ativo', 238.96, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3402', 'Fábio Valor', 'concluido', 464.02, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-3486', 'Gisele Valor', 'concluido', 74.86, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-4253', 'Hugo Valor', 'pendente', 442.53, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2b48df4743');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3688', 'Ana Centro', 'ativo', 76.88, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3562', 'Bruno Centro', 'concluido', 265.62, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7568', 'Carla Centro', 'ativo', 445.68, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4200', 'Diego Centro', 'ativo', 62.0, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9715', 'Elena Centro', 'cancelado', 97.15, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8920', 'Fábio Centro', 'ativo', 499.2, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1309', 'Gisele Centro', 'pendente', 263.09, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2b48df4743');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-5120', 'Hugo Centro', 'ativo', 41.2, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2b48df4743');
