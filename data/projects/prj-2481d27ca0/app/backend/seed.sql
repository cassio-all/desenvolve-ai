-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2481d27ca0
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-5020', 'Ana Nota', 'ativo', 10.2, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2213', 'Bruno Nota', 'pendente', 52.13, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9811', 'Carla Nota', 'cancelado', 168.11, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1130', 'Diego Nota', 'concluido', 451.3, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2219', 'Elena Nota', 'cancelado', 42.19, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1740', 'Fábio Nota', 'ativo', 27.4, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5869', 'Gisele Nota', 'pendente', 338.69, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-8630', 'Hugo Nota', 'concluido', 266.3, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2481d27ca0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3934', 'Ana Colaborador', 'concluido', 219.34, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5251', 'Bruno Colaborador', 'cancelado', 12.51, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3325', 'Carla Colaborador', 'pendente', 413.25, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2627', 'Diego Colaborador', 'cancelado', 456.27, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1158', 'Elena Colaborador', 'concluido', 71.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3300', 'Fábio Colaborador', 'ativo', 33.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4734', 'Gisele Colaborador', 'concluido', 447.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4040', 'Hugo Colaborador', 'ativo', 460.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2481d27ca0', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-3840', 'Ana Valor', 'ativo', 298.4, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8648', 'Bruno Valor', 'ativo', 36.48, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-2162', 'Carla Valor', 'concluido', 501.62, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-5787', 'Diego Valor', 'cancelado', 77.87, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4013', 'Elena Valor', 'pendente', 30.13, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-5498', 'Fábio Valor', 'concluido', 144.98, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2189', 'Gisele Valor', 'pendente', 311.89, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6040', 'Hugo Valor', 'ativo', 370.4, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2481d27ca0');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8115', 'Ana Centro', 'cancelado', 421.15, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4261', 'Bruno Centro', 'pendente', 322.61, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7791', 'Carla Centro', 'cancelado', 277.91, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9943', 'Diego Centro', 'cancelado', 69.43, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8358', 'Elena Centro', 'concluido', 63.58, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9000', 'Fábio Centro', 'ativo', 330.0, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6916', 'Gisele Centro', 'ativo', 469.16, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2481d27ca0');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1204', 'Hugo Centro', 'ativo', 372.04, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2481d27ca0');
