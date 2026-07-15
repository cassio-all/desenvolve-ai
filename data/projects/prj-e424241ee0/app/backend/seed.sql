-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e424241ee0
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3771', 'Ana Colaborador', 'cancelado', 227.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e424241ee0', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8055', 'Bruno Colaborador', 'cancelado', 70.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e424241ee0', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6251', 'Carla Colaborador', 'cancelado', 232.51, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e424241ee0', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6197', 'Diego Colaborador', 'pendente', 171.97, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e424241ee0', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8839', 'Elena Colaborador', 'cancelado', 18.39, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e424241ee0', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6448', 'Fábio Colaborador', 'ativo', 384.48, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e424241ee0', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9691', 'Gisele Colaborador', 'cancelado', 336.91, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e424241ee0', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7580', 'Hugo Colaborador', 'ativo', 35.8, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e424241ee0', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-8313', 'Ana Solicitacao', 'pendente', 133.13, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-12313', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6993', 'Bruno Solicitacao', 'pendente', 279.93, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-26993', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2603', 'Carla Solicitacao', 'cancelado', 176.03, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-16603', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3054', 'Diego Solicitacao', 'concluido', 90.54, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-08054', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7247', 'Elena Solicitacao', 'cancelado', 412.47, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-90247', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9053', 'Fábio Solicitacao', 'pendente', 80.53, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-07053', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7091', 'Gisele Solicitacao', 'cancelado', 450.91, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-94091', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1220', 'Hugo Solicitacao', 'ativo', 122.2, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e424241ee0', 'REF-61220', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1267', 'Ana Aprovacao', 'cancelado', 402.67, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4255', 'Bruno Aprovacao', 'cancelado', 132.55, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3609', 'Carla Aprovacao', 'pendente', 256.09, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2071', 'Diego Aprovacao', 'cancelado', 260.71, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8686', 'Elena Aprovacao', 'concluido', 316.86, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7272', 'Fábio Aprovacao', 'ativo', 462.72, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4197', 'Gisele Aprovacao', 'pendente', 171.97, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5974', 'Hugo Aprovacao', 'concluido', 349.74, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e424241ee0');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3231', 'Ana Anexo', 'cancelado', 332.31, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1108', 'Bruno Anexo', 'ativo', 151.08, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5938', 'Carla Anexo', 'concluido', 149.38, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5028', 'Diego Anexo', 'ativo', 460.28, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8613', 'Elena Anexo', 'pendente', 296.13, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5025', 'Fábio Anexo', 'pendente', 300.25, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8197', 'Gisele Anexo', 'pendente', 311.97, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e424241ee0');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8019', 'Hugo Anexo', 'cancelado', 390.19, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e424241ee0');
