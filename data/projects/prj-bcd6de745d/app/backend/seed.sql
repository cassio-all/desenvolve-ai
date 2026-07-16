-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bcd6de745d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2555', 'Ana Reembolso', 'cancelado', 145.55, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9505', 'Bruno Reembolso', 'pendente', 505.05, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3737', 'Carla Reembolso', 'pendente', 47.37, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5629', 'Diego Reembolso', 'pendente', 86.29, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9548', 'Elena Reembolso', 'ativo', 265.48, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5162', 'Fábio Reembolso', 'concluido', 91.62, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-6601', 'Gisele Reembolso', 'pendente', 266.01, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1992', 'Hugo Reembolso', 'ativo', 189.92, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-bcd6de745d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4778', 'Ana Despesa', 'concluido', 437.78, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9201', 'Bruno Despesa', 'pendente', 22.01, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4519', 'Carla Despesa', 'cancelado', 275.19, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5726', 'Diego Despesa', 'concluido', 377.26, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-5648', 'Elena Despesa', 'ativo', 66.48, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4614', 'Fábio Despesa', 'concluido', 286.14, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1419', 'Gisele Despesa', 'cancelado', 374.19, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3344', 'Hugo Despesa', 'ativo', 283.44, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-bcd6de745d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9197', 'Ana Colaborador', 'pendente', 391.97, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7383', 'Bruno Colaborador', 'cancelado', 403.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4279', 'Carla Colaborador', 'cancelado', 102.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2151', 'Diego Colaborador', 'cancelado', 261.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3344', 'Elena Colaborador', 'ativo', 13.44, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9519', 'Fábio Colaborador', 'cancelado', 75.19, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2875', 'Gisele Colaborador', 'cancelado', 428.75, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7204', 'Hugo Colaborador', 'ativo', 282.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bcd6de745d', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-5437', 'Ana Centro', 'pendente', 114.37, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4966', 'Bruno Centro', 'concluido', 349.66, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5626', 'Carla Centro', 'concluido', 316.26, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4209', 'Diego Centro', 'pendente', 22.09, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4259', 'Elena Centro', 'cancelado', 122.59, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-5957', 'Fábio Centro', 'pendente', 199.57, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3291', 'Gisele Centro', 'cancelado', 212.91, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-bcd6de745d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-1972', 'Hugo Centro', 'ativo', 189.72, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-bcd6de745d');
