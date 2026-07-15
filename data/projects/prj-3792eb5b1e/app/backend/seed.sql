-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3792eb5b1e
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7404', 'Ana Nota', 'ativo', 414.04, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6370', 'Bruno Nota', 'concluido', 173.7, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9751', 'Carla Nota', 'cancelado', 427.51, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-1798', 'Diego Nota', 'concluido', 97.98, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2334', 'Elena Nota', 'concluido', 343.34, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-2908', 'Fábio Nota', 'ativo', 459.08, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-1877', 'Gisele Nota', 'pendente', 228.77, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6352', 'Hugo Nota', 'ativo', 283.52, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-3792eb5b1e');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4464', 'Ana Colaborador', 'ativo', 134.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6897', 'Bruno Colaborador', 'pendente', 98.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9797', 'Carla Colaborador', 'pendente', 97.97, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2023', 'Diego Colaborador', 'cancelado', 480.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6572', 'Elena Colaborador', 'ativo', 125.72, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5494', 'Fábio Colaborador', 'concluido', 284.94, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4528', 'Gisele Colaborador', 'ativo', 45.28, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6480', 'Hugo Colaborador', 'ativo', 384.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3792eb5b1e', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-7636', 'Ana Valor', 'ativo', 406.36, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-4470', 'Bruno Valor', 'concluido', 304.7, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-3866', 'Carla Valor', 'concluido', 78.66, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2380', 'Diego Valor', 'ativo', 53.8, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3754', 'Elena Valor', 'concluido', 317.54, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9269', 'Fábio Valor', 'pendente', 212.69, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1934', 'Gisele Valor', 'concluido', 229.34, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-2691', 'Hugo Valor', 'cancelado', 356.91, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-3792eb5b1e');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4744', 'Ana Centro', 'ativo', 167.44, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-8248', 'Bruno Centro', 'ativo', 262.48, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2653', 'Carla Centro', 'pendente', 336.53, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-2219', 'Diego Centro', 'cancelado', 422.19, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1360', 'Elena Centro', 'ativo', 363.6, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9481', 'Fábio Centro', 'pendente', 274.81, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2631', 'Gisele Centro', 'cancelado', 196.31, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2845', 'Hugo Centro', 'pendente', 88.45, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-3792eb5b1e');
