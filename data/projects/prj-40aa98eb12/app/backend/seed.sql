-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-40aa98eb12
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2382', 'Ana Reembolso', 'concluido', 433.82, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8926', 'Bruno Reembolso', 'concluido', 79.26, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-4823', 'Carla Reembolso', 'cancelado', 298.23, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2592', 'Diego Reembolso', 'ativo', 295.92, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6653', 'Elena Reembolso', 'pendente', 166.53, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5641', 'Fábio Reembolso', 'pendente', 256.41, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3918', 'Gisele Reembolso', 'concluido', 469.18, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6691', 'Hugo Reembolso', 'cancelado', 16.91, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-40aa98eb12');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7681', 'Ana Despesa', 'pendente', 106.81, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-2303', 'Bruno Despesa', 'cancelado', 433.03, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3013', 'Carla Despesa', 'pendente', 420.13, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-1303', 'Diego Despesa', 'cancelado', 273.03, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2167', 'Elena Despesa', 'cancelado', 221.67, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7569', 'Fábio Despesa', 'pendente', 315.69, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8550', 'Gisele Despesa', 'concluido', 325.5, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8705', 'Hugo Despesa', 'pendente', 247.05, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-40aa98eb12');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8649', 'Ana Colaborador', 'pendente', 366.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7519', 'Bruno Colaborador', 'cancelado', 35.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2800', 'Carla Colaborador', 'ativo', 378.0, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6492', 'Diego Colaborador', 'ativo', 264.92, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3835', 'Elena Colaborador', 'cancelado', 308.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7300', 'Fábio Colaborador', 'ativo', 293.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2645', 'Gisele Colaborador', 'pendente', 436.45, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6761', 'Hugo Colaborador', 'pendente', 317.61, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-40aa98eb12', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-4811', 'Ana Centro', 'cancelado', 78.11, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-3925', 'Bruno Centro', 'pendente', 179.25, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-5709', 'Carla Centro', 'pendente', 367.09, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-7791', 'Diego Centro', 'cancelado', 197.91, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-1595', 'Elena Centro', 'cancelado', 135.95, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-9816', 'Fábio Centro', 'ativo', 168.16, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-4605', 'Gisele Centro', 'pendente', 356.05, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-40aa98eb12');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2377', 'Hugo Centro', 'pendente', 283.77, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-40aa98eb12');
