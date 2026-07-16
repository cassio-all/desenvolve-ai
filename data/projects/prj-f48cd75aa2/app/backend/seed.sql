-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f48cd75aa2
-- synthetic=true

-- seed sintético: reembolso
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'REE-5461', 'Ana Reembolso', 'pendente', 454.61, 'Registro sintético de reembolso #1 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'REE-2121', 'Bruno Reembolso', 'pendente', 41.21, 'Registro sintético de reembolso #2 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'REE-6308', 'Carla Reembolso', 'ativo', 183.08, 'Registro sintético de reembolso #3 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'REE-9916', 'Diego Reembolso', 'ativo', 249.16, 'Registro sintético de reembolso #4 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'REE-2408', 'Elena Reembolso', 'ativo', 374.08, 'Registro sintético de reembolso #5 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'REE-7508', 'Fábio Reembolso', 'ativo', 395.08, 'Registro sintético de reembolso #6 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'REE-3442', 'Gisele Reembolso', 'concluido', 334.42, 'Registro sintético de reembolso #7 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO reembolso (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'REE-6163', 'Hugo Reembolso', 'cancelado', 61.63, 'Registro sintético de reembolso #8 (fábrica)', 'synthetic', 'prj-f48cd75aa2');

-- seed sintético: despesa
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'DES-8083', 'Ana Despesa', 'cancelado', 290.83, 'Registro sintético de despesa #1 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'DES-3272', 'Bruno Despesa', 'ativo', 232.72, 'Registro sintético de despesa #2 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'DES-1286', 'Carla Despesa', 'concluido', 242.86, 'Registro sintético de despesa #3 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'DES-2495', 'Diego Despesa', 'cancelado', 294.95, 'Registro sintético de despesa #4 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'DES-8585', 'Elena Despesa', 'pendente', 175.85, 'Registro sintético de despesa #5 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'DES-2364', 'Fábio Despesa', 'ativo', 463.64, 'Registro sintético de despesa #6 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'DES-6803', 'Gisele Despesa', 'cancelado', 378.03, 'Registro sintético de despesa #7 (fábrica)', 'synthetic', 'prj-f48cd75aa2');
INSERT INTO despesa (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'DES-3501', 'Hugo Despesa', 'pendente', 415.01, 'Registro sintético de despesa #8 (fábrica)', 'synthetic', 'prj-f48cd75aa2');

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5961', 'Ana Colaborador', 'pendente', 459.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3675', 'Bruno Colaborador', 'cancelado', 306.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3674', 'Carla Colaborador', 'concluido', 236.74, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2520', 'Diego Colaborador', 'ativo', 315.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8973', 'Elena Colaborador', 'pendente', 319.73, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5196', 'Fábio Colaborador', 'ativo', 201.96, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8346', 'Gisele Colaborador', 'concluido', 273.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4526', 'Hugo Colaborador', 'concluido', 335.26, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f48cd75aa2', 'hugo.colaborador8@exemplo.local', 'gestor');
