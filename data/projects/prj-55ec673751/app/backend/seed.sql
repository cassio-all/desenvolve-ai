-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-55ec673751
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-7745', 'Ana Nota', 'pendente', 87.45, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-1325', 'Bruno Nota', 'pendente', 423.25, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-8496', 'Carla Nota', 'ativo', 284.96, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-8231', 'Diego Nota', 'cancelado', 62.31, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-2132', 'Elena Nota', 'ativo', 31.32, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-4008', 'Fábio Nota', 'ativo', 110.08, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-5263', 'Gisele Nota', 'cancelado', 102.63, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-6685', 'Hugo Nota', 'pendente', 256.85, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-55ec673751');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8067', 'Ana Colaborador', 'cancelado', 200.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-55ec673751', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2232', 'Bruno Colaborador', 'ativo', 432.32, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-55ec673751', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8166', 'Carla Colaborador', 'concluido', 151.66, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-55ec673751', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8475', 'Diego Colaborador', 'cancelado', 34.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-55ec673751', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2006', 'Elena Colaborador', 'concluido', 450.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-55ec673751', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8544', 'Fábio Colaborador', 'ativo', 165.44, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-55ec673751', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4444', 'Gisele Colaborador', 'ativo', 334.44, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-55ec673751', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4236', 'Hugo Colaborador', 'ativo', 502.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-55ec673751', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-6457', 'Ana Valor', 'pendente', 164.57, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-3559', 'Bruno Valor', 'cancelado', 85.59, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-4208', 'Carla Valor', 'ativo', 392.08, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-6165', 'Diego Valor', 'pendente', 391.65, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-4399', 'Elena Valor', 'cancelado', 153.99, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-9208', 'Fábio Valor', 'ativo', 292.08, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-9939', 'Gisele Valor', 'cancelado', 159.39, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-6495', 'Hugo Valor', 'cancelado', 284.95, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-55ec673751');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6819', 'Ana Centro', 'cancelado', 38.19, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-9862', 'Bruno Centro', 'concluido', 428.62, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-7348', 'Carla Centro', 'ativo', 213.48, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6864', 'Diego Centro', 'ativo', 488.64, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5727', 'Elena Centro', 'cancelado', 267.27, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-3790', 'Fábio Centro', 'concluido', 67.9, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3035', 'Gisele Centro', 'cancelado', 170.35, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-55ec673751');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-7339', 'Hugo Centro', 'cancelado', 103.39, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-55ec673751');
