-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8c666f45f4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7413', 'Ana Colaborador', 'pendente', 84.13, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7761', 'Bruno Colaborador', 'pendente', 197.61, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6663', 'Carla Colaborador', 'cancelado', 96.63, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2420', 'Diego Colaborador', 'ativo', 234.2, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1622', 'Elena Colaborador', 'concluido', 56.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3715', 'Fábio Colaborador', 'cancelado', 127.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9286', 'Gisele Colaborador', 'concluido', 412.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2936', 'Hugo Colaborador', 'ativo', 489.36, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2705', 'Ana Solicitacao', 'pendente', 437.05, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-42705', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5190', 'Bruno Solicitacao', 'concluido', 41.9, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-03190', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9400', 'Carla Solicitacao', 'ativo', 224.0, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-21400', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9653', 'Diego Solicitacao', 'pendente', 156.53, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-64653', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5578', 'Elena Solicitacao', 'concluido', 45.78, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-03578', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9257', 'Fábio Solicitacao', 'pendente', 482.57, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-47257', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7667', 'Gisele Solicitacao', 'cancelado', 106.67, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-59667', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2735', 'Hugo Solicitacao', 'cancelado', 17.35, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-8c666f45f4', 'REF-00735', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2445', 'Ana Aprovacao', 'pendente', 94.45, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3264', 'Bruno Aprovacao', 'ativo', 372.64, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6465', 'Carla Aprovacao', 'pendente', 24.65, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1911', 'Diego Aprovacao', 'cancelado', 439.11, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9202', 'Elena Aprovacao', 'concluido', 502.02, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3814', 'Fábio Aprovacao', 'concluido', 258.14, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5620', 'Gisele Aprovacao', 'ativo', 366.2, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9871', 'Hugo Aprovacao', 'cancelado', 48.71, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-8c666f45f4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1860', 'Ana Anexo', 'ativo', 498.6, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7050', 'Bruno Anexo', 'concluido', 380.5, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4826', 'Carla Anexo', 'concluido', 308.26, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3821', 'Diego Anexo', 'pendente', 258.21, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7827', 'Elena Anexo', 'cancelado', 138.27, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7263', 'Fábio Anexo', 'cancelado', 332.63, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1813', 'Gisele Anexo', 'pendente', 298.13, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-8c666f45f4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7189', 'Hugo Anexo', 'pendente', 61.89, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-8c666f45f4');
