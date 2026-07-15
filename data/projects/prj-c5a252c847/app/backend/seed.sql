-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c5a252c847
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9366', 'Ana Nota', 'concluido', 103.66, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2728', 'Bruno Nota', 'ativo', 97.28, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-2980', 'Carla Nota', 'ativo', 179.8, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-3931', 'Diego Nota', 'cancelado', 399.31, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8899', 'Elena Nota', 'cancelado', 458.99, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1816', 'Fábio Nota', 'ativo', 318.16, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9120', 'Gisele Nota', 'ativo', 191.2, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6389', 'Hugo Nota', 'pendente', 13.89, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-c5a252c847');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5864', 'Ana Colaborador', 'ativo', 458.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c5a252c847', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2831', 'Bruno Colaborador', 'cancelado', 478.31, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c5a252c847', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4410', 'Carla Colaborador', 'concluido', 74.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c5a252c847', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5192', 'Diego Colaborador', 'ativo', 421.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c5a252c847', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5524', 'Elena Colaborador', 'ativo', 175.24, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c5a252c847', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9592', 'Fábio Colaborador', 'ativo', 325.92, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c5a252c847', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9612', 'Gisele Colaborador', 'ativo', 226.12, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c5a252c847', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4892', 'Hugo Colaborador', 'ativo', 218.92, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c5a252c847', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5443', 'Ana Valor', 'cancelado', 164.43, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-5509', 'Bruno Valor', 'pendente', 405.09, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3080', 'Carla Valor', 'ativo', 10.8, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-3937', 'Diego Valor', 'pendente', 189.37, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4900', 'Elena Valor', 'ativo', 379.0, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-4539', 'Fábio Valor', 'cancelado', 55.39, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5323', 'Gisele Valor', 'cancelado', 193.23, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-7961', 'Hugo Valor', 'pendente', 369.61, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-c5a252c847');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4565', 'Ana Centro', 'pendente', 85.65, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2139', 'Bruno Centro', 'cancelado', 311.39, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2208', 'Carla Centro', 'ativo', 262.08, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5377', 'Diego Centro', 'pendente', 303.77, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-7481', 'Elena Centro', 'pendente', 234.81, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3376', 'Fábio Centro', 'ativo', 23.76, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6011', 'Gisele Centro', 'cancelado', 120.11, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-c5a252c847');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3904', 'Hugo Centro', 'ativo', 269.04, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-c5a252c847');
