-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-90df013a37
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-2339', 'Ana Reembolso', 'cancelado', 213.39, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2994', 'Bruno Reembolso', 'concluido', 239.94, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1748', 'Carla Reembolso', 'ativo', 77.48, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-5848', 'Diego Reembolso', 'ativo', 338.48, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1371', 'Elena Reembolso', 'cancelado', 113.71, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-6990', 'Fábio Reembolso', 'concluido', 349.9, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3062', 'Gisele Reembolso', 'concluido', 390.62, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5458', 'Hugo Reembolso', 'concluido', 144.58, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-90df013a37');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8970', 'Ana Despesa', 'concluido', 149.7, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1664', 'Bruno Despesa', 'ativo', 146.64, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4991', 'Carla Despesa', 'cancelado', 59.91, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-8285', 'Diego Despesa', 'pendente', 412.85, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8361', 'Elena Despesa', 'pendente', 303.61, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-8102', 'Fábio Despesa', 'concluido', 141.02, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1322', 'Gisele Despesa', 'concluido', 23.22, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-7512', 'Hugo Despesa', 'ativo', 205.12, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-90df013a37');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7775', 'Ana Colaborador', 'cancelado', 497.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-90df013a37', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2913', 'Bruno Colaborador', 'pendente', 469.13, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-90df013a37', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1753', 'Carla Colaborador', 'pendente', 97.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-90df013a37', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7098', 'Diego Colaborador', 'concluido', 400.98, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-90df013a37', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1932', 'Elena Colaborador', 'ativo', 289.32, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-90df013a37', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1746', 'Fábio Colaborador', 'concluido', 127.46, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-90df013a37', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3211', 'Gisele Colaborador', 'cancelado', 392.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-90df013a37', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6177', 'Hugo Colaborador', 'pendente', 101.77, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-90df013a37', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-9161', 'Ana Centro', 'pendente', 441.61, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1255', 'Bruno Centro', 'cancelado', 382.55, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-6316', 'Carla Centro', 'ativo', 313.16, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-1453', 'Diego Centro', 'pendente', 24.53, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-5708', 'Elena Centro', 'ativo', 147.08, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-2897', 'Fábio Centro', 'pendente', 498.97, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-8701', 'Gisele Centro', 'pendente', 217.01, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-90df013a37');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8564', 'Hugo Centro', 'ativo', 185.64, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-90df013a37');
