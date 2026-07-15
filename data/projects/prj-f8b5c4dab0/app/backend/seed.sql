-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f8b5c4dab0
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4149', 'Ana Colaborador', 'pendente', 481.49, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6855', 'Bruno Colaborador', 'cancelado', 238.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5975', 'Carla Colaborador', 'cancelado', 109.75, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7447', 'Diego Colaborador', 'cancelado', 324.47, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5889', 'Elena Colaborador', 'pendente', 128.89, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5799', 'Fábio Colaborador', 'cancelado', 117.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5050', 'Gisele Colaborador', 'concluido', 180.5, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4141', 'Hugo Colaborador', 'pendente', 131.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2517', 'Ana Solicitacao', 'pendente', 185.17, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-67517', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6764', 'Bruno Solicitacao', 'ativo', 237.64, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-72764', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5774', 'Carla Solicitacao', 'concluido', 337.74, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-32774', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3615', 'Diego Solicitacao', 'cancelado', 456.15, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-44615', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1588', 'Elena Solicitacao', 'ativo', 405.88, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-39588', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4214', 'Fábio Solicitacao', 'concluido', 52.14, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-54214', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7455', 'Gisele Solicitacao', 'cancelado', 294.55, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-78455', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8775', 'Hugo Solicitacao', 'cancelado', 337.75, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-f8b5c4dab0', 'REF-32775', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5259', 'Ana Aprovacao', 'cancelado', 72.59, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1426', 'Bruno Aprovacao', 'concluido', 104.26, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4754', 'Carla Aprovacao', 'concluido', 27.54, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3174', 'Diego Aprovacao', 'concluido', 441.74, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7066', 'Elena Aprovacao', 'concluido', 260.66, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7603', 'Fábio Aprovacao', 'cancelado', 196.03, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7583', 'Gisele Aprovacao', 'cancelado', 165.83, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3826', 'Hugo Aprovacao', 'concluido', 128.26, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3422', 'Ana Anexo', 'concluido', 64.22, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5631', 'Bruno Anexo', 'cancelado', 446.31, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1703', 'Carla Anexo', 'cancelado', 247.03, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1043', 'Diego Anexo', 'cancelado', 280.43, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4047', 'Elena Anexo', 'cancelado', 350.47, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1122', 'Fábio Anexo', 'concluido', 41.22, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5397', 'Gisele Anexo', 'pendente', 183.97, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5166', 'Hugo Anexo', 'concluido', 401.66, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-f8b5c4dab0');
