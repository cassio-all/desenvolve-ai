-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-94f01f8b44
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-8266', 'Ana Reembolso', 'concluido', 312.66, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9284', 'Bruno Reembolso', 'ativo', 262.84, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2918', 'Carla Reembolso', 'concluido', 99.18, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5603', 'Diego Reembolso', 'cancelado', 226.03, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-6725', 'Elena Reembolso', 'pendente', 197.25, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3460', 'Fábio Reembolso', 'ativo', 394.6, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1739', 'Gisele Reembolso', 'cancelado', 267.39, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-7386', 'Hugo Reembolso', 'concluido', 193.86, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-94f01f8b44');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-3874', 'Ana Despesa', 'concluido', 278.74, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-7962', 'Bruno Despesa', 'concluido', 339.62, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4638', 'Carla Despesa', 'concluido', 346.38, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4001', 'Diego Despesa', 'pendente', 400.01, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-2989', 'Elena Despesa', 'pendente', 109.89, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9640', 'Fábio Despesa', 'ativo', 66.4, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1815', 'Gisele Despesa', 'cancelado', 308.15, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7990', 'Hugo Despesa', 'concluido', 329.9, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-94f01f8b44');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3252', 'Ana Colaborador', 'ativo', 212.52, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6146', 'Bruno Colaborador', 'concluido', 231.46, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9850', 'Carla Colaborador', 'concluido', 28.5, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6209', 'Diego Colaborador', 'pendente', 332.09, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2427', 'Elena Colaborador', 'cancelado', 384.27, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4691', 'Fábio Colaborador', 'cancelado', 26.91, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8184', 'Gisele Colaborador', 'ativo', 251.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5777', 'Hugo Colaborador', 'pendente', 337.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-94f01f8b44', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8953', 'Ana Centro', 'pendente', 129.53, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5502', 'Bruno Centro', 'concluido', 275.02, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6190', 'Carla Centro', 'concluido', 351.9, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-8074', 'Diego Centro', 'concluido', 240.74, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-2932', 'Elena Centro', 'ativo', 69.32, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-7284', 'Fábio Centro', 'ativo', 72.84, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-2464', 'Gisele Centro', 'ativo', 134.64, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-94f01f8b44');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-2144', 'Hugo Centro', 'ativo', 241.44, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-94f01f8b44');
