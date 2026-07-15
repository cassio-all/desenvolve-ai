-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6554d45452
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6263', 'Ana Colaborador', 'cancelado', 182.63, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6554d45452', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1537', 'Bruno Colaborador', 'pendente', 225.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6554d45452', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3962', 'Carla Colaborador', 'concluido', 249.62, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6554d45452', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1417', 'Diego Colaborador', 'pendente', 434.17, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6554d45452', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4443', 'Elena Colaborador', 'cancelado', 244.43, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6554d45452', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6323', 'Fábio Colaborador', 'cancelado', 273.23, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6554d45452', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3187', 'Gisele Colaborador', 'cancelado', 431.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6554d45452', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1556', 'Hugo Colaborador', 'ativo', 85.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6554d45452', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6357', 'Ana Solicitacao', 'pendente', 443.57, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-43357', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5602', 'Bruno Solicitacao', 'concluido', 116.02, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-60602', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5440', 'Carla Solicitacao', 'ativo', 154.4, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-14440', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1396', 'Diego Solicitacao', 'ativo', 193.96, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-18396', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2442', 'Elena Solicitacao', 'concluido', 444.42, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-43442', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3321', 'Fábio Solicitacao', 'pendente', 53.21, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-54321', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8211', 'Gisele Solicitacao', 'cancelado', 92.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-08211', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7427', 'Hugo Solicitacao', 'cancelado', 64.27, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6554d45452', 'REF-55427', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7123', 'Ana Aprovacao', 'cancelado', 51.23, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3060', 'Bruno Aprovacao', 'ativo', 320.6, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5767', 'Carla Aprovacao', 'cancelado', 87.67, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5736', 'Diego Aprovacao', 'ativo', 437.36, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3990', 'Elena Aprovacao', 'concluido', 459.9, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9858', 'Fábio Aprovacao', 'concluido', 158.58, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3052', 'Gisele Aprovacao', 'ativo', 310.52, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7655', 'Hugo Aprovacao', 'cancelado', 436.55, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6554d45452');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5277', 'Ana Anexo', 'pendente', 42.77, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4671', 'Bruno Anexo', 'cancelado', 346.71, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1053', 'Carla Anexo', 'pendente', 400.53, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4865', 'Diego Anexo', 'pendente', 188.65, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1551', 'Elena Anexo', 'cancelado', 295.51, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3171', 'Fábio Anexo', 'cancelado', 191.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4332', 'Gisele Anexo', 'ativo', 303.32, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6554d45452');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2827', 'Hugo Anexo', 'cancelado', 48.27, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6554d45452');
