-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3f602f317b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5378', 'Ana Colaborador', 'concluido', 163.78, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3f602f317b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8869', 'Bruno Colaborador', 'pendente', 68.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3f602f317b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7643', 'Carla Colaborador', 'cancelado', 36.43, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3f602f317b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6978', 'Diego Colaborador', 'concluido', 49.78, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3f602f317b', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5931', 'Elena Colaborador', 'cancelado', 29.31, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3f602f317b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3647', 'Fábio Colaborador', 'cancelado', 266.47, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3f602f317b', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2663', 'Gisele Colaborador', 'cancelado', 456.63, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3f602f317b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4296', 'Hugo Colaborador', 'ativo', 232.96, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3f602f317b', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7286', 'Ana Solicitacao', 'concluido', 292.86, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-78286', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8813', 'Bruno Solicitacao', 'pendente', 318.13, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-30813', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2212', 'Carla Solicitacao', 'ativo', 382.12, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-37212', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1985', 'Diego Solicitacao', 'pendente', 449.85, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-43985', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2037', 'Elena Solicitacao', 'pendente', 290.37, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-78037', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8246', 'Fábio Solicitacao', 'concluido', 462.46, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-45246', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8440', 'Gisele Solicitacao', 'ativo', 404.4, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-39440', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9178', 'Hugo Solicitacao', 'concluido', 181.78, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3f602f317b', 'REF-17178', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8101', 'Ana Aprovacao', 'pendente', 211.01, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9392', 'Bruno Aprovacao', 'ativo', 423.92, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3400', 'Carla Aprovacao', 'ativo', 234.0, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8047', 'Diego Aprovacao', 'cancelado', 50.47, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3174', 'Elena Aprovacao', 'concluido', 451.74, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1659', 'Fábio Aprovacao', 'cancelado', 496.59, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4154', 'Gisele Aprovacao', 'concluido', 291.54, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1532', 'Hugo Aprovacao', 'ativo', 175.32, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3f602f317b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7572', 'Ana Anexo', 'ativo', 125.72, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1885', 'Bruno Anexo', 'pendente', 128.85, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4329', 'Carla Anexo', 'pendente', 33.29, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6607', 'Diego Anexo', 'cancelado', 276.07, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8510', 'Elena Anexo', 'concluido', 415.1, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1271', 'Fábio Anexo', 'cancelado', 412.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2242', 'Gisele Anexo', 'concluido', 382.42, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3f602f317b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4127', 'Hugo Anexo', 'cancelado', 301.27, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3f602f317b');
