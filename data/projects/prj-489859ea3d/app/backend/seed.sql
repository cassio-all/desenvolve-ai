-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-489859ea3d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8523', 'Ana Reembolso', 'cancelado', 35.23, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7303', 'Bruno Reembolso', 'cancelado', 323.03, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-9080', 'Carla Reembolso', 'ativo', 170.8, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-4042', 'Diego Reembolso', 'concluido', 410.42, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2272', 'Elena Reembolso', 'ativo', 412.72, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1478', 'Fábio Reembolso', 'concluido', 334.78, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5903', 'Gisele Reembolso', 'cancelado', 419.03, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6741', 'Hugo Reembolso', 'pendente', 337.41, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-489859ea3d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-1635', 'Ana Despesa', 'cancelado', 276.35, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3477', 'Bruno Despesa', 'pendente', 444.77, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-7633', 'Carla Despesa', 'pendente', 386.33, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1006', 'Diego Despesa', 'concluido', 340.06, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8056', 'Elena Despesa', 'ativo', 70.56, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8381', 'Fábio Despesa', 'pendente', 503.81, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-4480', 'Gisele Despesa', 'ativo', 164.8, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7384', 'Hugo Despesa', 'ativo', 393.84, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-489859ea3d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3578', 'Ana Colaborador', 'concluido', 65.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-489859ea3d', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9248', 'Bruno Colaborador', 'ativo', 282.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-489859ea3d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3726', 'Carla Colaborador', 'concluido', 277.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-489859ea3d', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2830', 'Diego Colaborador', 'concluido', 318.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-489859ea3d', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2254', 'Elena Colaborador', 'concluido', 212.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-489859ea3d', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8482', 'Fábio Colaborador', 'concluido', 224.82, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-489859ea3d', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2031', 'Gisele Colaborador', 'cancelado', 230.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-489859ea3d', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2258', 'Hugo Colaborador', 'concluido', 62.58, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-489859ea3d', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-1788', 'Ana Centro', 'ativo', 27.88, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2867', 'Bruno Centro', 'cancelado', 418.67, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5847', 'Carla Centro', 'cancelado', 278.47, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-6892', 'Diego Centro', 'ativo', 238.92, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9297', 'Elena Centro', 'pendente', 292.97, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-1526', 'Fábio Centro', 'concluido', 345.26, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-6482', 'Gisele Centro', 'concluido', 184.82, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-489859ea3d');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-6647', 'Hugo Centro', 'cancelado', 296.47, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-489859ea3d');
