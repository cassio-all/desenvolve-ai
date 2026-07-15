-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b0aae376ae
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8380', 'Ana Colaborador', 'ativo', 353.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7597', 'Bruno Colaborador', 'pendente', 265.97, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6078', 'Carla Colaborador', 'concluido', 100.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1608', 'Diego Colaborador', 'ativo', 106.08, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6275', 'Elena Colaborador', 'cancelado', 22.75, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3100', 'Fábio Colaborador', 'ativo', 121.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1938', 'Gisele Colaborador', 'concluido', 29.38, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2616', 'Hugo Colaborador', 'ativo', 136.16, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2018', 'Ana Solicitacao', 'concluido', 310.18, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-80018', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1378', 'Bruno Solicitacao', 'concluido', 383.78, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-87378', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3673', 'Carla Solicitacao', 'pendente', 406.73, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-89673', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1236', 'Diego Solicitacao', 'ativo', 32.36, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-52236', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3478', 'Elena Solicitacao', 'concluido', 124.78, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-11478', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1322', 'Fábio Solicitacao', 'concluido', 183.22, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-17322', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6942', 'Gisele Solicitacao', 'concluido', 189.42, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-17942', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6101', 'Hugo Solicitacao', 'pendente', 461.01, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b0aae376ae', 'REF-45101', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8560', 'Ana Aprovacao', 'ativo', 395.6, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5582', 'Bruno Aprovacao', 'concluido', 385.82, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7437', 'Carla Aprovacao', 'pendente', 224.37, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1955', 'Diego Aprovacao', 'cancelado', 299.55, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9230', 'Elena Aprovacao', 'concluido', 382.3, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5543', 'Fábio Aprovacao', 'cancelado', 75.43, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2463', 'Gisele Aprovacao', 'cancelado', 434.63, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3929', 'Hugo Aprovacao', 'pendente', 359.29, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b0aae376ae');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5950', 'Ana Anexo', 'concluido', 259.5, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9725', 'Bruno Anexo', 'pendente', 267.25, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2670', 'Carla Anexo', 'concluido', 236.7, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2351', 'Diego Anexo', 'cancelado', 173.51, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3015', 'Elena Anexo', 'cancelado', 300.15, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1217', 'Fábio Anexo', 'pendente', 292.17, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6934', 'Gisele Anexo', 'concluido', 69.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b0aae376ae');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3332', 'Hugo Anexo', 'ativo', 33.32, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b0aae376ae');
