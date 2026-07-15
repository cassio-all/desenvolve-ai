-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-29bcc9814f
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6186', 'Ana Reembolso', 'concluido', 131.86, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9257', 'Bruno Reembolso', 'pendente', 82.57, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6095', 'Carla Reembolso', 'cancelado', 20.95, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-8627', 'Diego Reembolso', 'cancelado', 236.27, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-7259', 'Elena Reembolso', 'cancelado', 122.59, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-9177', 'Fábio Reembolso', 'pendente', 261.77, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7125', 'Gisele Reembolso', 'pendente', 411.25, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3600', 'Hugo Reembolso', 'ativo', 96.0, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-29bcc9814f');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8376', 'Ana Despesa', 'ativo', 433.76, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-5286', 'Bruno Despesa', 'concluido', 252.86, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3440', 'Carla Despesa', 'ativo', 34.4, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2695', 'Diego Despesa', 'cancelado', 446.95, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-7561', 'Elena Despesa', 'pendente', 105.61, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-1982', 'Fábio Despesa', 'concluido', 129.82, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-7947', 'Gisele Despesa', 'cancelado', 119.47, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-4440', 'Hugo Despesa', 'ativo', 464.4, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-29bcc9814f');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8182', 'Ana Colaborador', 'concluido', 251.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9560', 'Bruno Colaborador', 'ativo', 195.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8055', 'Carla Colaborador', 'cancelado', 390.55, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1630', 'Diego Colaborador', 'concluido', 76.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8842', 'Elena Colaborador', 'concluido', 368.42, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9979', 'Fábio Colaborador', 'cancelado', 119.79, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7094', 'Gisele Colaborador', 'concluido', 60.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9714', 'Hugo Colaborador', 'concluido', 217.14, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-29bcc9814f', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8452', 'Ana Centro', 'ativo', 174.52, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-2596', 'Bruno Centro', 'ativo', 195.96, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-4679', 'Carla Centro', 'cancelado', 106.79, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5932', 'Diego Centro', 'ativo', 179.32, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8841', 'Elena Centro', 'pendente', 378.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-8748', 'Fábio Centro', 'ativo', 217.48, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-5337', 'Gisele Centro', 'pendente', 503.37, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-29bcc9814f');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-9440', 'Hugo Centro', 'ativo', 444.4, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-29bcc9814f');
