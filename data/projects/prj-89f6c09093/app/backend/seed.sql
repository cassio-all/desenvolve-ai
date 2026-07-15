-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-89f6c09093
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5281', 'Ana Colaborador', 'pendente', 232.81, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-89f6c09093', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9833', 'Bruno Colaborador', 'pendente', 88.33, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-89f6c09093', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8465', 'Carla Colaborador', 'pendente', 94.65, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-89f6c09093', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1863', 'Diego Colaborador', 'cancelado', 308.63, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-89f6c09093', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8412', 'Elena Colaborador', 'ativo', 344.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-89f6c09093', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1361', 'Fábio Colaborador', 'pendente', 53.61, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-89f6c09093', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6564', 'Gisele Colaborador', 'ativo', 435.64, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-89f6c09093', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3174', 'Hugo Colaborador', 'concluido', 91.74, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-89f6c09093', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4672', 'Ana Solicitacao', 'ativo', 386.72, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-37672', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9274', 'Bruno Solicitacao', 'concluido', 442.74, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-43274', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2323', 'Carla Solicitacao', 'cancelado', 173.23, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-16323', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3045', 'Diego Solicitacao', 'pendente', 70.45, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-56045', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8359', 'Elena Solicitacao', 'cancelado', 263.59, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-25359', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4226', 'Fábio Solicitacao', 'concluido', 502.26, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-99226', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5213', 'Gisele Solicitacao', 'pendente', 472.13, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-46213', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4144', 'Hugo Solicitacao', 'ativo', 441.44, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-89f6c09093', 'REF-93144', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8454', 'Ana Aprovacao', 'concluido', 314.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1889', 'Bruno Aprovacao', 'pendente', 48.89, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7836', 'Carla Aprovacao', 'ativo', 328.36, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6017', 'Diego Aprovacao', 'pendente', 450.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9255', 'Elena Aprovacao', 'cancelado', 272.55, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4127', 'Fábio Aprovacao', 'cancelado', 161.27, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9964', 'Gisele Aprovacao', 'ativo', 469.64, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1519', 'Hugo Aprovacao', 'cancelado', 145.19, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-89f6c09093');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8142', 'Ana Anexo', 'concluido', 201.42, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5939', 'Bruno Anexo', 'cancelado', 329.39, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3843', 'Carla Anexo', 'cancelado', 468.43, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1410', 'Diego Anexo', 'concluido', 14.1, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4321', 'Elena Anexo', 'pendente', 393.21, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3543', 'Fábio Anexo', 'cancelado', 35.43, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5113', 'Gisele Anexo', 'pendente', 451.13, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-89f6c09093');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4864', 'Hugo Anexo', 'ativo', 118.64, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-89f6c09093');
