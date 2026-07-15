-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3ec3ffb5d7
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6557', 'Ana Reembolso', 'pendente', 435.57, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-9994', 'Bruno Reembolso', 'concluido', 219.94, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1773', 'Carla Reembolso', 'pendente', 337.73, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6439', 'Diego Reembolso', 'cancelado', 304.39, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4313', 'Elena Reembolso', 'pendente', 153.13, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-1614', 'Fábio Reembolso', 'concluido', 16.14, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-4204', 'Gisele Reembolso', 'ativo', 482.04, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-8682', 'Hugo Reembolso', 'concluido', 256.82, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8893', 'Ana Despesa', 'pendente', 138.93, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3365', 'Bruno Despesa', 'pendente', 203.65, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2453', 'Carla Despesa', 'pendente', 84.53, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-7435', 'Diego Despesa', 'cancelado', 114.35, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9130', 'Elena Despesa', 'concluido', 131.3, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6400', 'Fábio Despesa', 'ativo', 204.0, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-2176', 'Gisele Despesa', 'ativo', 341.76, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9571', 'Hugo Despesa', 'cancelado', 245.71, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9296', 'Ana Colaborador', 'ativo', 212.96, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3227', 'Bruno Colaborador', 'cancelado', 322.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4283', 'Carla Colaborador', 'cancelado', 32.83, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4271', 'Diego Colaborador', 'cancelado', 102.71, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8256', 'Elena Colaborador', 'ativo', 402.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4841', 'Fábio Colaborador', 'pendente', 298.41, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7815', 'Gisele Colaborador', 'cancelado', 368.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6279', 'Hugo Colaborador', 'cancelado', 22.79, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3ec3ffb5d7', 'hugo.colaborador8@exemplo.local', 'usuario');
