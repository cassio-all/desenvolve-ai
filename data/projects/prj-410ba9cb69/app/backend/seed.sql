-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-410ba9cb69
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1875', 'Ana Colaborador', 'cancelado', 398.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1887', 'Bruno Colaborador', 'cancelado', 368.87, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4185', 'Carla Colaborador', 'pendente', 21.85, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1990', 'Diego Colaborador', 'concluido', 399.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3852', 'Elena Colaborador', 'ativo', 408.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7629', 'Fábio Colaborador', 'pendente', 136.29, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3621', 'Gisele Colaborador', 'pendente', 116.21, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1805', 'Hugo Colaborador', 'pendente', 158.05, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5681', 'Ana Solicitacao', 'pendente', 66.81, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-55681', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4087', 'Bruno Solicitacao', 'cancelado', 300.87, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-29087', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2326', 'Carla Solicitacao', 'concluido', 173.26, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-16326', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6372', 'Diego Solicitacao', 'ativo', 253.72, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-74372', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3979', 'Elena Solicitacao', 'cancelado', 239.79, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-22979', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9859', 'Fábio Solicitacao', 'cancelado', 468.59, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-95859', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7973', 'Gisele Solicitacao', 'pendente', 239.73, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-22973', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5384', 'Hugo Solicitacao', 'ativo', 143.84, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-410ba9cb69', 'REF-63384', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8445', 'Ana Aprovacao', 'pendente', 134.45, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3349', 'Bruno Aprovacao', 'pendente', 163.49, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6450', 'Carla Aprovacao', 'concluido', 64.5, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5788', 'Diego Aprovacao', 'ativo', 427.88, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2897', 'Elena Aprovacao', 'pendente', 458.97, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8703', 'Fábio Aprovacao', 'cancelado', 487.03, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6954', 'Gisele Aprovacao', 'concluido', 49.54, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4062', 'Hugo Aprovacao', 'concluido', 500.62, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-410ba9cb69');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2722', 'Ana Anexo', 'concluido', 77.22, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5497', 'Bruno Anexo', 'pendente', 224.97, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2314', 'Carla Anexo', 'concluido', 43.14, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4114', 'Diego Anexo', 'concluido', 491.14, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5594', 'Elena Anexo', 'concluido', 235.94, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2571', 'Fábio Anexo', 'cancelado', 395.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8358', 'Gisele Anexo', 'concluido', 383.58, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-410ba9cb69');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9219', 'Hugo Anexo', 'cancelado', 52.19, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-410ba9cb69');
