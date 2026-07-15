-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dae93d3436
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-6925', 'Ana Nota', 'pendente', 119.25, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1097', 'Bruno Nota', 'pendente', 190.97, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-5997', 'Carla Nota', 'pendente', 169.97, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4744', 'Diego Nota', 'ativo', 37.44, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-3372', 'Elena Nota', 'ativo', 143.72, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1900', 'Fábio Nota', 'ativo', 59.0, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-4503', 'Gisele Nota', 'cancelado', 15.03, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-5908', 'Hugo Nota', 'ativo', 469.08, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-dae93d3436');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5742', 'Ana Colaborador', 'concluido', 497.42, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dae93d3436', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6262', 'Bruno Colaborador', 'concluido', 152.62, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dae93d3436', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4839', 'Carla Colaborador', 'cancelado', 208.39, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dae93d3436', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8534', 'Diego Colaborador', 'concluido', 395.34, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dae93d3436', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9996', 'Elena Colaborador', 'ativo', 19.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dae93d3436', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6816', 'Fábio Colaborador', 'ativo', 78.16, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dae93d3436', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4369', 'Gisele Colaborador', 'pendente', 153.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dae93d3436', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7816', 'Hugo Colaborador', 'ativo', 408.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dae93d3436', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-2255', 'Ana Valor', 'cancelado', 192.55, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-1461', 'Bruno Valor', 'pendente', 74.61, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-1169', 'Carla Valor', 'pendente', 231.69, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-7087', 'Diego Valor', 'cancelado', 280.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-9185', 'Elena Valor', 'pendente', 381.85, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6578', 'Fábio Valor', 'concluido', 85.78, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-6523', 'Gisele Valor', 'cancelado', 265.23, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1543', 'Hugo Valor', 'cancelado', 485.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-dae93d3436');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3340', 'Ana Centro', 'ativo', 393.4, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8733', 'Bruno Centro', 'pendente', 57.33, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2427', 'Carla Centro', 'cancelado', 14.27, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2150', 'Diego Centro', 'concluido', 421.5, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9197', 'Elena Centro', 'pendente', 361.97, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7588', 'Fábio Centro', 'ativo', 495.88, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8424', 'Gisele Centro', 'ativo', 134.24, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-dae93d3436');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6859', 'Hugo Centro', 'cancelado', 128.59, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-dae93d3436');
