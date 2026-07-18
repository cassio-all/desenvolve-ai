-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-340cdd5f23
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6392', 'Ana Reembolso', 'ativo', 403.92, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-4131', 'Bruno Reembolso', 'cancelado', 251.31, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1573', 'Carla Reembolso', 'pendente', 505.73, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3187', 'Diego Reembolso', 'cancelado', 141.87, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-9245', 'Elena Reembolso', 'pendente', 212.45, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5767', 'Fábio Reembolso', 'cancelado', 347.67, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-1488', 'Gisele Reembolso', 'ativo', 284.88, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8220', 'Hugo Reembolso', 'ativo', 102.2, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-340cdd5f23');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-7869', 'Ana Despesa', 'pendente', 348.69, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-6882', 'Bruno Despesa', 'concluido', 248.82, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9725', 'Carla Despesa', 'pendente', 197.25, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7754', 'Diego Despesa', 'concluido', 457.54, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3607', 'Elena Despesa', 'cancelado', 96.07, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-7882', 'Fábio Despesa', 'concluido', 278.82, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3704', 'Gisele Despesa', 'ativo', 397.04, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5175', 'Hugo Despesa', 'cancelado', 411.75, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-340cdd5f23');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6562', 'Ana Colaborador', 'concluido', 435.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3687', 'Bruno Colaborador', 'cancelado', 366.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2776', 'Carla Colaborador', 'ativo', 197.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4857', 'Diego Colaborador', 'pendente', 248.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3978', 'Elena Colaborador', 'concluido', 269.78, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4099', 'Fábio Colaborador', 'cancelado', 330.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2018', 'Gisele Colaborador', 'concluido', 10.18, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4839', 'Hugo Colaborador', 'cancelado', 468.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-340cdd5f23', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: centro
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'CEN-8363', 'Ana Centro', 'cancelado', 443.63, 'Registro sintético de centro #1 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'CEN-1024', 'Bruno Centro', 'ativo', 110.24, 'Registro sintético de centro #2 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'CEN-1472', 'Carla Centro', 'ativo', 284.72, 'Registro sintético de centro #3 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'CEN-4894', 'Diego Centro', 'concluido', 258.94, 'Registro sintético de centro #4 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'CEN-9712', 'Elena Centro', 'ativo', 287.12, 'Registro sintético de centro #5 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'CEN-6942', 'Fábio Centro', 'concluido', 119.42, 'Registro sintético de centro #6 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'CEN-9049', 'Gisele Centro', 'pendente', 70.49, 'Registro sintético de centro #7 (fábrica)', 'synthetic', 'prj-340cdd5f23');
INSERT INTO centro (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'CEN-8112', 'Hugo Centro', 'ativo', 331.12, 'Registro sintético de centro #8 (fábrica)', 'synthetic', 'prj-340cdd5f23');
