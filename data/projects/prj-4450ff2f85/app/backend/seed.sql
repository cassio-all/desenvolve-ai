-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4450ff2f85
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5628', 'Ana Colaborador', 'ativo', 296.28, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8637', 'Bruno Colaborador', 'pendente', 136.37, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1998', 'Carla Colaborador', 'concluido', 449.98, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6637', 'Diego Colaborador', 'pendente', 136.37, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6481', 'Elena Colaborador', 'pendente', 34.81, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5610', 'Fábio Colaborador', 'concluido', 366.1, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3472', 'Gisele Colaborador', 'ativo', 224.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8655', 'Hugo Colaborador', 'cancelado', 36.55, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6422', 'Ana Solicitacao', 'concluido', 154.22, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-14422', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8529', 'Bruno Solicitacao', 'pendente', 245.29, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-73529', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3661', 'Carla Solicitacao', 'pendente', 366.61, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-35661', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8080', 'Diego Solicitacao', 'ativo', 300.8, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-29080', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1397', 'Elena Solicitacao', 'pendente', 443.97, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-43397', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9412', 'Fábio Solicitacao', 'ativo', 34.12, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-52412', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7861', 'Gisele Solicitacao', 'pendente', 218.61, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-70861', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7340', 'Hugo Solicitacao', 'ativo', 263.4, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4450ff2f85', 'REF-25340', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8085', 'Ana Aprovacao', 'pendente', 280.85, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6203', 'Bruno Aprovacao', 'cancelado', 412.03, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2057', 'Carla Aprovacao', 'pendente', 470.57, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3500', 'Diego Aprovacao', 'ativo', 295.0, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4178', 'Elena Aprovacao', 'concluido', 251.78, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8122', 'Fábio Aprovacao', 'concluido', 351.22, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6505', 'Gisele Aprovacao', 'pendente', 15.05, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9948', 'Hugo Aprovacao', 'ativo', 469.48, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4450ff2f85');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9333', 'Ana Anexo', 'pendente', 113.33, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9355', 'Bruno Anexo', 'cancelado', 183.55, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8794', 'Carla Anexo', 'concluido', 227.94, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3369', 'Diego Anexo', 'pendente', 443.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5678', 'Elena Anexo', 'concluido', 356.78, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7753', 'Fábio Anexo', 'pendente', 87.53, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9179', 'Gisele Anexo', 'cancelado', 11.79, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4450ff2f85');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5752', 'Hugo Anexo', 'ativo', 327.52, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4450ff2f85');
