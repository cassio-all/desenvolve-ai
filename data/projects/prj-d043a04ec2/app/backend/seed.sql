-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d043a04ec2
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-6448', 'Ana Reembolso', 'ativo', 204.48, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-7266', 'Bruno Reembolso', 'concluido', 142.66, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-1337', 'Carla Reembolso', 'pendente', 263.37, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-2637', 'Diego Reembolso', 'pendente', 206.37, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-4555', 'Elena Reembolso', 'cancelado', 275.55, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7720', 'Fábio Reembolso', 'ativo', 247.2, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-2906', 'Gisele Reembolso', 'concluido', 179.06, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-5992', 'Hugo Reembolso', 'ativo', 269.92, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-d043a04ec2');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8333', 'Ana Despesa', 'pendente', 203.33, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-9180', 'Bruno Despesa', 'ativo', 231.8, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-9184', 'Carla Despesa', 'ativo', 31.84, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-6500', 'Diego Despesa', 'ativo', 85.0, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-3744', 'Elena Despesa', 'ativo', 497.44, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-4749', 'Fábio Despesa', 'pendente', 357.49, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-3160', 'Gisele Despesa', 'ativo', 441.6, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-d043a04ec2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-9291', 'Hugo Despesa', 'cancelado', 292.91, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-d043a04ec2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7991', 'Ana Colaborador', 'cancelado', 279.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1185', 'Bruno Colaborador', 'pendente', 151.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4586', 'Carla Colaborador', 'concluido', 75.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4112', 'Diego Colaborador', 'ativo', 491.12, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2307', 'Elena Colaborador', 'cancelado', 393.07, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5045', 'Fábio Colaborador', 'pendente', 270.45, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8290', 'Gisele Colaborador', 'concluido', 42.9, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6395', 'Hugo Colaborador', 'cancelado', 343.95, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d043a04ec2', 'hugo.colaborador8@exemplo.local', 'usuario');
