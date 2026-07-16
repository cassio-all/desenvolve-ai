-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-51d82ec048
-- synthetic=true

-- seed sintético: nota
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'NOT-2453', 'Ana Nota', 'pendente', 164.53, 'Registro sintético de nota #1 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'NOT-6557', 'Bruno Nota', 'pendente', 245.57, 'Registro sintético de nota #2 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'NOT-6402', 'Carla Nota', 'concluido', 224.02, 'Registro sintético de nota #3 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'NOT-9120', 'Diego Nota', 'ativo', 491.2, 'Registro sintético de nota #4 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'NOT-8102', 'Elena Nota', 'concluido', 481.02, 'Registro sintético de nota #5 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'NOT-9980', 'Fábio Nota', 'ativo', 129.8, 'Registro sintético de nota #6 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'NOT-8505', 'Gisele Nota', 'pendente', 225.05, 'Registro sintético de nota #7 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO nota (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'NOT-9819', 'Hugo Nota', 'cancelado', 358.19, 'Registro sintético de nota #8 (fábrica)', 'synthetic', 'prj-51d82ec048');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4771', 'Ana Colaborador', 'cancelado', 217.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-51d82ec048', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8014', 'Bruno Colaborador', 'concluido', 460.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-51d82ec048', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3221', 'Carla Colaborador', 'pendente', 472.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-51d82ec048', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1999', 'Diego Colaborador', 'cancelado', 169.99, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-51d82ec048', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6066', 'Elena Colaborador', 'concluido', 350.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-51d82ec048', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7198', 'Fábio Colaborador', 'concluido', 281.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-51d82ec048', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4530', 'Gisele Colaborador', 'concluido', 475.3, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-51d82ec048', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5370', 'Hugo Colaborador', 'concluido', 83.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-51d82ec048', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: valor
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'VAL-8188', 'Ana Valor', 'ativo', 221.88, 'Registro sintético de valor #1 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'VAL-8228', 'Bruno Valor', 'ativo', 442.28, 'Registro sintético de valor #2 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'VAL-7327', 'Carla Valor', 'cancelado', 233.27, 'Registro sintético de valor #3 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'VAL-4847', 'Diego Valor', 'cancelado', 258.47, 'Registro sintético de valor #4 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'VAL-1386', 'Elena Valor', 'concluido', 13.86, 'Registro sintético de valor #5 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'VAL-7193', 'Fábio Valor', 'pendente', 31.93, 'Registro sintético de valor #6 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'VAL-1293', 'Gisele Valor', 'pendente', 62.93, 'Registro sintético de valor #7 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO valor (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'VAL-3443', 'Hugo Valor', 'cancelado', 494.43, 'Registro sintético de valor #8 (fábrica)', 'synthetic', 'prj-51d82ec048');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-6674', 'Ana Centro', 'concluido', 56.74, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4928', 'Bruno Centro', 'ativo', 189.28, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1846', 'Carla Centro', 'concluido', 368.46, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8432', 'Diego Centro', 'ativo', 64.32, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4284', 'Elena Centro', 'ativo', 72.84, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5332', 'Fábio Centro', 'ativo', 173.32, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8756', 'Gisele Centro', 'ativo', 347.56, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-51d82ec048');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4153', 'Hugo Centro', 'pendente', 141.53, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-51d82ec048');
