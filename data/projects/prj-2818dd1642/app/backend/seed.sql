-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-2818dd1642
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-8337', 'Ana Nota', 'pendente', 463.37, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-5419', 'Bruno Nota', 'cancelado', 184.19, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6760', 'Carla Nota', 'ativo', 377.6, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8831', 'Diego Nota', 'cancelado', 78.31, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-4973', 'Elena Nota', 'pendente', 429.73, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-1880', 'Fábio Nota', 'ativo', 238.8, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-7261', 'Gisele Nota', 'pendente', 252.61, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6158', 'Hugo Nota', 'concluido', 161.58, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-2818dd1642');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7349', 'Ana Colaborador', 'pendente', 73.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-2818dd1642', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7668', 'Bruno Colaborador', 'ativo', 166.68, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-2818dd1642', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6598', 'Carla Colaborador', 'concluido', 395.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-2818dd1642', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5497', 'Diego Colaborador', 'pendente', 344.97, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-2818dd1642', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3810', 'Elena Colaborador', 'concluido', 398.1, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-2818dd1642', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9206', 'Fábio Colaborador', 'concluido', 192.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-2818dd1642', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5422', 'Gisele Colaborador', 'concluido', 294.22, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-2818dd1642', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6921', 'Hugo Colaborador', 'pendente', 509.21, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-2818dd1642', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5102', 'Ana Valor', 'concluido', 61.02, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3990', 'Bruno Valor', 'concluido', 199.9, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-5099', 'Carla Valor', 'cancelado', 340.99, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2236', 'Diego Valor', 'ativo', 62.36, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-6659', 'Elena Valor', 'cancelado', 126.59, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3233', 'Fábio Valor', 'pendente', 422.33, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9497', 'Gisele Valor', 'pendente', 284.97, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-5778', 'Hugo Valor', 'concluido', 137.78, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-2818dd1642');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4570', 'Ana Centro', 'concluido', 445.7, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7430', 'Bruno Centro', 'concluido', 364.3, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-9561', 'Carla Centro', 'pendente', 315.61, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8299', 'Diego Centro', 'cancelado', 202.99, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-6963', 'Elena Centro', 'cancelado', 199.63, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7893', 'Fábio Centro', 'pendente', 298.93, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-1114', 'Gisele Centro', 'concluido', 411.14, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-2818dd1642');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4055', 'Hugo Centro', 'cancelado', 130.55, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-2818dd1642');
