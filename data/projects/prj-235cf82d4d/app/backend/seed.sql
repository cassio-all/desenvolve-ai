-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-235cf82d4d
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-9248', 'Ana Nota', 'ativo', 242.48, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1064', 'Bruno Nota', 'ativo', 310.64, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-9799', 'Carla Nota', 'cancelado', 197.99, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9898', 'Diego Nota', 'concluido', 508.98, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-9218', 'Elena Nota', 'concluido', 472.18, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-3485', 'Fábio Nota', 'pendente', 174.85, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-9105', 'Gisele Nota', 'pendente', 141.05, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-1238', 'Hugo Nota', 'concluido', 502.38, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-235cf82d4d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7893', 'Ana Colaborador', 'pendente', 138.93, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5925', 'Bruno Colaborador', 'pendente', 129.25, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1169', 'Carla Colaborador', 'pendente', 371.69, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3816', 'Diego Colaborador', 'ativo', 308.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9708', 'Elena Colaborador', 'ativo', 467.08, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5403', 'Fábio Colaborador', 'cancelado', 204.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9044', 'Gisele Colaborador', 'ativo', 110.44, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7613', 'Hugo Colaborador', 'pendente', 126.13, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-235cf82d4d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-5552', 'Ana Valor', 'ativo', 455.52, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-7470', 'Bruno Valor', 'concluido', 244.7, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7287', 'Carla Valor', 'cancelado', 12.87, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-2760', 'Diego Valor', 'ativo', 37.6, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-3940', 'Elena Valor', 'ativo', 309.4, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-3159', 'Fábio Valor', 'cancelado', 381.59, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9524', 'Gisele Valor', 'ativo', 225.24, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-1118', 'Hugo Valor', 'concluido', 491.18, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-235cf82d4d');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9895', 'Ana Centro', 'cancelado', 218.95, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-7589', 'Bruno Centro', 'pendente', 465.89, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-3305', 'Carla Centro', 'pendente', 403.05, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6913', 'Diego Centro', 'pendente', 99.13, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1983', 'Elena Centro', 'cancelado', 49.83, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5753', 'Fábio Centro', 'pendente', 307.53, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-7651', 'Gisele Centro', 'cancelado', 506.51, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-235cf82d4d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6738', 'Hugo Centro', 'concluido', 247.38, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-235cf82d4d');
