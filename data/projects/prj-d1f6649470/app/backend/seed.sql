-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-d1f6649470
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8041', 'Ana Colaborador', 'pendente', 460.41, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-d1f6649470', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5714', 'Bruno Colaborador', 'concluido', 97.14, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-d1f6649470', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5779', 'Carla Colaborador', 'cancelado', 257.79, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-d1f6649470', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3116', 'Diego Colaborador', 'ativo', 501.16, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-d1f6649470', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8183', 'Elena Colaborador', 'cancelado', 341.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-d1f6649470', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7301', 'Fábio Colaborador', 'pendente', 423.01, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-d1f6649470', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5500', 'Gisele Colaborador', 'ativo', 485.0, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-d1f6649470', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3747', 'Hugo Colaborador', 'cancelado', 377.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-d1f6649470', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4840', 'Ana Solicitacao', 'ativo', 58.4, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-04840', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9927', 'Bruno Solicitacao', 'cancelado', 99.27, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-58927', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8810', 'Carla Solicitacao', 'concluido', 428.1, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-91810', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2056', 'Diego Solicitacao', 'ativo', 500.56, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-99056', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4112', 'Elena Solicitacao', 'ativo', 121.12, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-11112', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1605', 'Fábio Solicitacao', 'pendente', 236.05, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-72605', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2462', 'Gisele Solicitacao', 'concluido', 444.62, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-43462', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1295', 'Hugo Solicitacao', 'cancelado', 412.95, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-d1f6649470', 'REF-90295', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5000', 'Ana Aprovacao', 'ativo', 40.0, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4929', 'Bruno Aprovacao', 'pendente', 409.29, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5502', 'Carla Aprovacao', 'concluido', 465.02, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3495', 'Diego Aprovacao', 'cancelado', 84.95, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5145', 'Elena Aprovacao', 'pendente', 141.45, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6817', 'Fábio Aprovacao', 'pendente', 248.17, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1642', 'Gisele Aprovacao', 'concluido', 416.42, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3134', 'Hugo Aprovacao', 'concluido', 231.34, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-d1f6649470');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6286', 'Ana Anexo', 'concluido', 122.86, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8055', 'Bruno Anexo', 'cancelado', 390.55, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8040', 'Carla Anexo', 'ativo', 170.4, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2669', 'Diego Anexo', 'pendente', 336.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5732', 'Elena Anexo', 'ativo', 77.32, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6062', 'Fábio Anexo', 'concluido', 160.62, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2240', 'Gisele Anexo', 'ativo', 422.4, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-d1f6649470');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5329', 'Hugo Anexo', 'pendente', 353.29, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-d1f6649470');
