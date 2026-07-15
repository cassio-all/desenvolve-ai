-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f26a0f16a1
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5932', 'Ana Reembolso', 'ativo', 59.32, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8475', 'Bruno Reembolso', 'cancelado', 214.75, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-7883', 'Carla Reembolso', 'cancelado', 478.83, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6219', 'Diego Reembolso', 'cancelado', 82.19, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9272', 'Elena Reembolso', 'ativo', 302.72, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3216', 'Fábio Reembolso', 'ativo', 502.16, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-5214', 'Gisele Reembolso', 'concluido', 392.14, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8678', 'Hugo Reembolso', 'concluido', 46.78, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-f26a0f16a1');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6146', 'Ana Despesa', 'concluido', 41.46, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8812', 'Bruno Despesa', 'ativo', 208.12, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9218', 'Carla Despesa', 'concluido', 112.18, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4051', 'Diego Despesa', 'cancelado', 270.51, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3081', 'Elena Despesa', 'pendente', 460.81, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4325', 'Fábio Despesa', 'pendente', 453.25, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2681', 'Gisele Despesa', 'pendente', 176.81, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-1398', 'Hugo Despesa', 'concluido', 503.98, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-f26a0f16a1');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3491', 'Ana Colaborador', 'cancelado', 444.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4072', 'Bruno Colaborador', 'ativo', 440.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3876', 'Carla Colaborador', 'ativo', 98.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2121', 'Diego Colaborador', 'pendente', 411.21, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8717', 'Elena Colaborador', 'pendente', 97.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3183', 'Fábio Colaborador', 'cancelado', 361.83, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4941', 'Gisele Colaborador', 'pendente', 359.41, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9615', 'Hugo Colaborador', 'cancelado', 136.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f26a0f16a1', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-7096', 'Ana Centro', 'ativo', 350.96, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-5497', 'Bruno Centro', 'pendente', 494.97, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-8149', 'Carla Centro', 'pendente', 221.49, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-5788', 'Diego Centro', 'ativo', 87.88, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-8141', 'Elena Centro', 'pendente', 51.41, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6654', 'Fábio Centro', 'concluido', 446.54, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-3437', 'Gisele Centro', 'pendente', 384.37, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-4014', 'Hugo Centro', 'concluido', 490.14, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-f26a0f16a1');
