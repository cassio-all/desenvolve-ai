-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-26150bc82e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3365', 'Ana Colaborador', 'pendente', 313.65, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-26150bc82e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6787', 'Bruno Colaborador', 'cancelado', 427.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-26150bc82e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9183', 'Carla Colaborador', 'cancelado', 101.83, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-26150bc82e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2185', 'Diego Colaborador', 'pendente', 31.85, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-26150bc82e', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3879', 'Elena Colaborador', 'cancelado', 358.79, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-26150bc82e', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8927', 'Fábio Colaborador', 'cancelado', 39.27, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-26150bc82e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6934', 'Gisele Colaborador', 'concluido', 479.34, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-26150bc82e', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7639', 'Hugo Colaborador', 'cancelado', 86.39, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-26150bc82e', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5572', 'Ana Solicitacao', 'ativo', 65.72, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-55572', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5918', 'Bruno Solicitacao', 'concluido', 489.18, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-97918', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2726', 'Carla Solicitacao', 'concluido', 147.26, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-13726', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8648', 'Diego Solicitacao', 'ativo', 116.48, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-60648', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2964', 'Elena Solicitacao', 'ativo', 369.64, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-85964', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5784', 'Fábio Solicitacao', 'ativo', 427.84, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-91784', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3000', 'Gisele Solicitacao', 'ativo', 40.0, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-53000', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5430', 'Hugo Solicitacao', 'concluido', 134.3, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-26150bc82e', 'REF-62430', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5345', 'Ana Aprovacao', 'pendente', 223.45, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6134', 'Bruno Aprovacao', 'concluido', 381.34, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4431', 'Carla Aprovacao', 'cancelado', 384.31, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1950', 'Diego Aprovacao', 'concluido', 369.5, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8759', 'Elena Aprovacao', 'cancelado', 197.59, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7751', 'Fábio Aprovacao', 'cancelado', 97.51, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5526', 'Gisele Aprovacao', 'concluido', 175.26, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1304', 'Hugo Aprovacao', 'ativo', 53.04, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-26150bc82e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1914', 'Ana Anexo', 'concluido', 229.14, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1434', 'Bruno Anexo', 'concluido', 64.34, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6162', 'Carla Anexo', 'concluido', 211.62, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7339', 'Diego Anexo', 'cancelado', 133.39, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3297', 'Elena Anexo', 'pendente', 22.97, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6804', 'Fábio Anexo', 'ativo', 18.04, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1963', 'Gisele Anexo', 'cancelado', 239.63, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-26150bc82e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3172', 'Hugo Anexo', 'ativo', 121.72, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-26150bc82e');
