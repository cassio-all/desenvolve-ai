-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9a9a3a28d9
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4091', 'Ana Colaborador', 'cancelado', 170.91, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9298', 'Bruno Colaborador', 'concluido', 32.98, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8408', 'Carla Colaborador', 'ativo', 484.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7172', 'Diego Colaborador', 'ativo', 21.72, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5812', 'Elena Colaborador', 'ativo', 508.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2510', 'Fábio Colaborador', 'concluido', 485.1, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3257', 'Gisele Colaborador', 'pendente', 162.57, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5186', 'Hugo Colaborador', 'concluido', 181.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2698', 'Ana Solicitacao', 'concluido', 266.98, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-25698', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7619', 'Bruno Solicitacao', 'cancelado', 136.19, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-12619', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8462', 'Carla Solicitacao', 'concluido', 504.62, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-49462', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2401', 'Diego Solicitacao', 'pendente', 134.01, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-12401', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8011', 'Elena Solicitacao', 'cancelado', 260.11, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-75011', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8974', 'Fábio Solicitacao', 'concluido', 329.74, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-31974', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8988', 'Gisele Solicitacao', 'ativo', 269.88, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-75988', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5045', 'Hugo Solicitacao', 'pendente', 90.45, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9a9a3a28d9', 'REF-58045', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1335', 'Ana Aprovacao', 'cancelado', 403.35, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9990', 'Bruno Aprovacao', 'concluido', 79.9, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7449', 'Carla Aprovacao', 'pendente', 244.49, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1536', 'Diego Aprovacao', 'ativo', 385.36, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2188', 'Elena Aprovacao', 'ativo', 361.88, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1428', 'Fábio Aprovacao', 'ativo', 64.28, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5102', 'Gisele Aprovacao', 'concluido', 141.02, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7935', 'Hugo Aprovacao', 'cancelado', 169.35, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1909', 'Ana Anexo', 'pendente', 229.09, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1117', 'Bruno Anexo', 'pendente', 491.17, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7564', 'Carla Anexo', 'ativo', 285.64, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5859', 'Diego Anexo', 'cancelado', 278.59, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8361', 'Elena Anexo', 'pendente', 303.61, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5723', 'Fábio Anexo', 'cancelado', 197.23, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-8464', 'Gisele Anexo', 'ativo', 494.64, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5070', 'Hugo Anexo', 'concluido', 490.7, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9a9a3a28d9');
