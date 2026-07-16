-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5abf4069eb
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-1577', 'Ana Reembolso', 'pendente', 15.77, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-8716', 'Bruno Reembolso', 'ativo', 147.16, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-3320', 'Carla Reembolso', 'ativo', 183.2, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2073', 'Diego Reembolso', 'pendente', 90.73, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5364', 'Elena Reembolso', 'ativo', 273.64, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-3384', 'Fábio Reembolso', 'ativo', 83.84, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2595', 'Gisele Reembolso', 'cancelado', 195.95, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-3471', 'Hugo Reembolso', 'cancelado', 84.71, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-5abf4069eb');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-6132', 'Ana Despesa', 'ativo', 491.32, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-1269', 'Bruno Despesa', 'pendente', 22.69, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-3651', 'Carla Despesa', 'cancelado', 266.51, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5193', 'Diego Despesa', 'pendente', 171.93, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-9225', 'Elena Despesa', 'pendente', 32.25, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-9480', 'Fábio Despesa', 'ativo', 324.8, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-8191', 'Gisele Despesa', 'cancelado', 311.91, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-5abf4069eb');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-8853', 'Hugo Despesa', 'pendente', 158.53, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-5abf4069eb');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9059', 'Ana Colaborador', 'cancelado', 210.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2435', 'Bruno Colaborador', 'cancelado', 494.35, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6598', 'Carla Colaborador', 'concluido', 155.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7393', 'Diego Colaborador', 'pendente', 393.93, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1335', 'Elena Colaborador', 'cancelado', 113.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3982', 'Fábio Colaborador', 'concluido', 209.82, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8384', 'Gisele Colaborador', 'ativo', 403.84, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9627', 'Hugo Colaborador', 'cancelado', 226.27, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5abf4069eb', 'hugo.colaborador8@exemplo.local', 'usuario');
