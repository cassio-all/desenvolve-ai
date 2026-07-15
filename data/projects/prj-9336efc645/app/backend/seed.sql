-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9336efc645
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-4046', 'Ana Nota', 'concluido', 210.46, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-9934', 'Bruno Nota', 'concluido', 509.34, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-7359', 'Carla Nota', 'cancelado', 133.59, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-5793', 'Diego Nota', 'pendente', 157.93, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9890', 'Elena Nota', 'concluido', 358.9, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-8605', 'Fábio Nota', 'pendente', 336.05, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8011', 'Gisele Nota', 'cancelado', 230.11, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6251', 'Hugo Nota', 'cancelado', 52.51, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-9336efc645');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6472', 'Ana Colaborador', 'ativo', 184.72, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9336efc645', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5504', 'Bruno Colaborador', 'ativo', 435.04, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9336efc645', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3362', 'Carla Colaborador', 'concluido', 433.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9336efc645', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1774', 'Diego Colaborador', 'concluido', 447.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9336efc645', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7804', 'Elena Colaborador', 'ativo', 98.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9336efc645', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2691', 'Fábio Colaborador', 'cancelado', 256.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9336efc645', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6819', 'Gisele Colaborador', 'cancelado', 18.19, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9336efc645', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7909', 'Hugo Colaborador', 'pendente', 49.09, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9336efc645', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6819', 'Ana Valor', 'cancelado', 428.19, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-2122', 'Bruno Valor', 'concluido', 141.22, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-8691', 'Carla Valor', 'cancelado', 416.91, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4885', 'Diego Valor', 'pendente', 108.85, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3789', 'Elena Valor', 'pendente', 497.89, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-8396', 'Fábio Valor', 'ativo', 503.96, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-5409', 'Gisele Valor', 'pendente', 144.09, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-8565', 'Hugo Valor', 'pendente', 185.65, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-9336efc645');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4963', 'Ana Centro', 'cancelado', 509.63, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3428', 'Bruno Centro', 'ativo', 314.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-2506', 'Carla Centro', 'concluido', 155.06, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7247', 'Diego Centro', 'cancelado', 112.47, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-3685', 'Elena Centro', 'pendente', 116.85, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6736', 'Fábio Centro', 'ativo', 377.36, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4777', 'Gisele Centro', 'pendente', 247.77, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-9336efc645');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7911', 'Hugo Centro', 'cancelado', 79.11, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-9336efc645');
