-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d4df0f104a
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9553', 'Ana Nota', 'pendente', 275.53, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-2188', 'Bruno Nota', 'ativo', 391.88, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8504', 'Carla Nota', 'ativo', 335.04, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-4212', 'Diego Nota', 'ativo', 212.12, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8042', 'Elena Nota', 'concluido', 10.42, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9003', 'Fábio Nota', 'cancelado', 330.03, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7589', 'Gisele Nota', 'pendente', 25.89, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-2119', 'Hugo Nota', 'cancelado', 181.19, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-d4df0f104a');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8189', 'Ana Colaborador', 'pendente', 171.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1834', 'Bruno Colaborador', 'concluido', 508.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3867', 'Carla Colaborador', 'cancelado', 78.67, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6243', 'Diego Colaborador', 'cancelado', 142.43, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2102', 'Elena Colaborador', 'concluido', 141.02, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5727', 'Fábio Colaborador', 'cancelado', 387.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8768', 'Gisele Colaborador', 'ativo', 407.68, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2750', 'Hugo Colaborador', 'concluido', 167.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d4df0f104a', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8713', 'Ana Valor', 'pendente', 127.13, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2551', 'Bruno Valor', 'cancelado', 265.51, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-9901', 'Carla Valor', 'pendente', 209.01, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6897', 'Diego Valor', 'pendente', 248.97, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-2513', 'Elena Valor', 'pendente', 495.13, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-6422', 'Fábio Valor', 'concluido', 384.22, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-2008', 'Gisele Valor', 'ativo', 210.08, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5628', 'Hugo Valor', 'ativo', 476.28, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-d4df0f104a');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6905', 'Ana Centro', 'pendente', 129.05, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1627', 'Bruno Centro', 'cancelado', 116.27, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2973', 'Carla Centro', 'pendente', 19.73, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-9593', 'Diego Centro', 'pendente', 255.93, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3786', 'Elena Centro', 'concluido', 17.86, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3063', 'Fábio Centro', 'cancelado', 500.63, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9754', 'Gisele Centro', 'concluido', 457.54, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-d4df0f104a');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-3173', 'Hugo Centro', 'pendente', 71.73, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-d4df0f104a');
