-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-43b3f0a0a5
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6526', 'Ana Colaborador', 'concluido', 425.26, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3044', 'Bruno Colaborador', 'ativo', 290.44, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9286', 'Carla Colaborador', 'concluido', 332.86, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9705', 'Diego Colaborador', 'pendente', 247.05, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9833', 'Elena Colaborador', 'pendente', 428.33, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9448', 'Fábio Colaborador', 'ativo', 254.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7851', 'Gisele Colaborador', 'cancelado', 198.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7899', 'Hugo Colaborador', 'cancelado', 468.99, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1642', 'Ana Solicitacao', 'concluido', 436.42, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-42642', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3231', 'Bruno Solicitacao', 'cancelado', 252.31, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-74231', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6311', 'Carla Solicitacao', 'cancelado', 433.11, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-42311', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1339', 'Diego Solicitacao', 'cancelado', 393.39, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-38339', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6442', 'Elena Solicitacao', 'concluido', 374.42, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-36442', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6559', 'Fábio Solicitacao', 'cancelado', 95.59, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-58559', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4418', 'Gisele Solicitacao', 'concluido', 444.18, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-43418', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8162', 'Hugo Solicitacao', 'concluido', 371.62, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-43b3f0a0a5', 'REF-86162', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2631', 'Ana Aprovacao', 'cancelado', 116.31, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4324', 'Bruno Aprovacao', 'ativo', 193.24, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1241', 'Carla Aprovacao', 'pendente', 182.41, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7760', 'Diego Aprovacao', 'ativo', 297.6, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4026', 'Elena Aprovacao', 'concluido', 190.26, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5399', 'Fábio Aprovacao', 'cancelado', 53.99, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2009', 'Gisele Aprovacao', 'pendente', 160.09, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4661', 'Hugo Aprovacao', 'pendente', 506.61, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6556', 'Ana Anexo', 'ativo', 55.56, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6582', 'Bruno Anexo', 'concluido', 315.82, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5542', 'Carla Anexo', 'concluido', 165.42, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4286', 'Diego Anexo', 'concluido', 212.86, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1238', 'Elena Anexo', 'concluido', 442.38, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1377', 'Fábio Anexo', 'pendente', 93.77, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5347', 'Gisele Anexo', 'cancelado', 223.47, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7020', 'Hugo Anexo', 'ativo', 240.2, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-43b3f0a0a5');
