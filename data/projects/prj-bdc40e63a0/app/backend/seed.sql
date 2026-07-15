-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bdc40e63a0
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-7292', 'Ana Reembolso', 'ativo', 322.92, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-5336', 'Bruno Reembolso', 'ativo', 343.36, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6190', 'Carla Reembolso', 'concluido', 11.9, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-6751', 'Diego Reembolso', 'cancelado', 37.51, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-1756', 'Elena Reembolso', 'ativo', 297.56, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5764', 'Fábio Reembolso', 'ativo', 407.64, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-7863', 'Gisele Reembolso', 'cancelado', 458.63, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-4905', 'Hugo Reembolso', 'pendente', 239.05, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-bdc40e63a0');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8584', 'Ana Despesa', 'ativo', 495.84, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3036', 'Bruno Despesa', 'ativo', 420.36, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-2117', 'Carla Despesa', 'pendente', 141.17, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-4474', 'Diego Despesa', 'concluido', 124.74, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-1175', 'Elena Despesa', 'cancelado', 421.75, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4856', 'Fábio Despesa', 'ativo', 68.56, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8255', 'Gisele Despesa', 'cancelado', 42.55, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-bdc40e63a0');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5820', 'Hugo Despesa', 'ativo', 78.2, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-bdc40e63a0');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3630', 'Ana Colaborador', 'concluido', 196.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3294', 'Bruno Colaborador', 'concluido', 212.94, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6043', 'Carla Colaborador', 'cancelado', 350.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2500', 'Diego Colaborador', 'ativo', 235.0, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8840', 'Elena Colaborador', 'ativo', 248.4, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1372', 'Fábio Colaborador', 'ativo', 283.72, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9011', 'Gisele Colaborador', 'cancelado', 150.11, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7050', 'Hugo Colaborador', 'concluido', 480.5, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bdc40e63a0', 'hugo.colaborador8@exemplo.local', 'gestor');
