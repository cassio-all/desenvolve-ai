-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b4a659af1d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1818', 'Ana Reembolso', 'concluido', 338.18, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4824', 'Bruno Reembolso', 'ativo', 388.24, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-8498', 'Carla Reembolso', 'concluido', 284.98, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-1272', 'Diego Reembolso', 'ativo', 252.72, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6189', 'Elena Reembolso', 'pendente', 381.89, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1050', 'Fábio Reembolso', 'concluido', 250.5, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-9270', 'Gisele Reembolso', 'concluido', 242.7, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-1880', 'Hugo Reembolso', 'ativo', 408.8, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-b4a659af1d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-4498', 'Ana Despesa', 'concluido', 444.98, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5577', 'Bruno Despesa', 'pendente', 295.77, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-8468', 'Carla Despesa', 'ativo', 84.68, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8841', 'Diego Despesa', 'pendente', 328.41, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8696', 'Elena Despesa', 'ativo', 326.96, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-5544', 'Fábio Despesa', 'ativo', 365.44, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4589', 'Gisele Despesa', 'pendente', 455.89, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5026', 'Hugo Despesa', 'concluido', 350.26, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-b4a659af1d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9220', 'Ana Colaborador', 'ativo', 212.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9199', 'Bruno Colaborador', 'cancelado', 451.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8828', 'Carla Colaborador', 'ativo', 178.28, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4630', 'Diego Colaborador', 'concluido', 136.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7519', 'Elena Colaborador', 'cancelado', 395.19, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5097', 'Fábio Colaborador', 'pendente', 410.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1473', 'Gisele Colaborador', 'pendente', 134.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8301', 'Hugo Colaborador', 'pendente', 93.01, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b4a659af1d', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-3931', 'Ana Centro', 'cancelado', 309.31, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-4440', 'Bruno Centro', 'ativo', 434.4, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5800', 'Carla Centro', 'ativo', 128.0, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6663', 'Diego Centro', 'cancelado', 486.63, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-4953', 'Elena Centro', 'pendente', 309.53, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8345', 'Fábio Centro', 'pendente', 73.45, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5981', 'Gisele Centro', 'pendente', 439.81, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-b4a659af1d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9166', 'Hugo Centro', 'concluido', 471.66, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-b4a659af1d');
