-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-7adab05579
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1867', 'Ana Colaborador', 'cancelado', 398.67, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-7adab05579', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9253', 'Bruno Colaborador', 'pendente', 52.53, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-7adab05579', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6290', 'Carla Colaborador', 'concluido', 272.9, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-7adab05579', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8761', 'Diego Colaborador', 'pendente', 337.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-7adab05579', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8158', 'Elena Colaborador', 'concluido', 121.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-7adab05579', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9526', 'Fábio Colaborador', 'concluido', 235.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-7adab05579', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6378', 'Gisele Colaborador', 'concluido', 53.78, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-7adab05579', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2178', 'Hugo Colaborador', 'concluido', 311.78, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-7adab05579', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9111', 'Ana Solicitacao', 'cancelado', 161.11, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-65111', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8039', 'Bruno Solicitacao', 'cancelado', 450.39, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-44039', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3829', 'Carla Solicitacao', 'pendente', 248.29, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-73829', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6786', 'Diego Solicitacao', 'concluido', 97.86, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-58786', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9705', 'Elena Solicitacao', 'pendente', 327.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-81705', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6765', 'Fábio Solicitacao', 'pendente', 207.65, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-69765', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5164', 'Gisele Solicitacao', 'ativo', 391.64, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-88164', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4596', 'Hugo Solicitacao', 'ativo', 55.96, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-7adab05579', 'REF-54596', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5418', 'Ana Aprovacao', 'concluido', 374.18, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5072', 'Bruno Aprovacao', 'ativo', 90.72, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3300', 'Carla Aprovacao', 'ativo', 253.0, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9885', 'Diego Aprovacao', 'pendente', 348.85, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8078', 'Elena Aprovacao', 'concluido', 340.78, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3402', 'Fábio Aprovacao', 'concluido', 204.02, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8577', 'Gisele Aprovacao', 'pendente', 435.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9860', 'Hugo Aprovacao', 'ativo', 378.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-7adab05579');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5131', 'Ana Anexo', 'cancelado', 61.31, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2013', 'Bruno Anexo', 'pendente', 240.13, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9220', 'Carla Anexo', 'ativo', 312.2, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6960', 'Diego Anexo', 'ativo', 269.6, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1624', 'Elena Anexo', 'ativo', 236.24, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2432', 'Fábio Anexo', 'ativo', 464.32, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4189', 'Gisele Anexo', 'pendente', 181.89, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-7adab05579');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5336', 'Hugo Anexo', 'ativo', 423.36, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-7adab05579');
