-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-998f8ce54d
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-4965', 'Ana Reembolso', 'pendente', 99.65, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2853', 'Bruno Reembolso', 'pendente', 468.53, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-2968', 'Carla Reembolso', 'ativo', 469.68, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-3938', 'Diego Reembolso', 'concluido', 109.38, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-5208', 'Elena Reembolso', 'ativo', 82.08, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-5347', 'Fábio Reembolso', 'cancelado', 413.47, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-8671', 'Gisele Reembolso', 'cancelado', 416.71, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-2530', 'Hugo Reembolso', 'concluido', 315.3, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-998f8ce54d');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8215', 'Ana Despesa', 'cancelado', 462.15, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-8010', 'Bruno Despesa', 'concluido', 410.1, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-4232', 'Carla Despesa', 'ativo', 52.32, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-5809', 'Diego Despesa', 'pendente', 108.09, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8598', 'Elena Despesa', 'concluido', 315.98, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-6051', 'Fábio Despesa', 'cancelado', 480.51, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-1825', 'Gisele Despesa', 'pendente', 318.25, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-998f8ce54d');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-5201', 'Hugo Despesa', 'pendente', 92.01, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-998f8ce54d');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8041', 'Ana Colaborador', 'pendente', 320.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6784', 'Bruno Colaborador', 'ativo', 397.84, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9199', 'Carla Colaborador', 'cancelado', 471.99, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4476', 'Diego Colaborador', 'ativo', 154.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4645', 'Elena Colaborador', 'pendente', 416.45, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7488', 'Fábio Colaborador', 'ativo', 424.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7121', 'Gisele Colaborador', 'pendente', 261.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9028', 'Hugo Colaborador', 'ativo', 480.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-998f8ce54d', 'hugo.colaborador8@exemplo.local', 'admin');
