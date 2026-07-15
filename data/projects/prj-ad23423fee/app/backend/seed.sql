-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ad23423fee
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3130', 'Ana Colaborador', 'concluido', 401.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ad23423fee', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3236', 'Bruno Colaborador', 'ativo', 422.36, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ad23423fee', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1494', 'Carla Colaborador', 'concluido', 344.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ad23423fee', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7839', 'Diego Colaborador', 'cancelado', 418.39, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ad23423fee', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5034', 'Elena Colaborador', 'concluido', 190.34, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ad23423fee', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9300', 'Fábio Colaborador', 'ativo', 353.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ad23423fee', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1103', 'Gisele Colaborador', 'cancelado', 411.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ad23423fee', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7386', 'Hugo Colaborador', 'concluido', 293.86, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ad23423fee', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3728', 'Ana Solicitacao', 'ativo', 257.28, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-74728', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2208', 'Bruno Solicitacao', 'ativo', 282.08, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-27208', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8445', 'Carla Solicitacao', 'pendente', 354.45, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-34445', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9494', 'Diego Solicitacao', 'concluido', 164.94, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-65494', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1508', 'Elena Solicitacao', 'ativo', 505.08, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-49508', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6299', 'Fábio Solicitacao', 'cancelado', 132.99, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-12299', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7148', 'Gisele Solicitacao', 'ativo', 101.48, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-09148', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1370', 'Hugo Solicitacao', 'concluido', 433.7, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ad23423fee', 'REF-92370', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7830', 'Ana Aprovacao', 'concluido', 488.3, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8601', 'Bruno Aprovacao', 'pendente', 416.01, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1213', 'Carla Aprovacao', 'pendente', 242.13, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2591', 'Diego Aprovacao', 'cancelado', 225.91, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8465', 'Elena Aprovacao', 'pendente', 404.65, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3273', 'Fábio Aprovacao', 'pendente', 342.73, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2449', 'Gisele Aprovacao', 'pendente', 404.49, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8481', 'Hugo Aprovacao', 'pendente', 274.81, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ad23423fee');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4254', 'Ana Anexo', 'concluido', 372.54, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3107', 'Bruno Anexo', 'cancelado', 461.07, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1638', 'Carla Anexo', 'concluido', 456.38, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6103', 'Diego Anexo', 'cancelado', 321.03, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5486', 'Elena Anexo', 'concluido', 244.86, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1596', 'Fábio Anexo', 'ativo', 15.96, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5021', 'Gisele Anexo', 'pendente', 310.21, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ad23423fee');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5431', 'Hugo Anexo', 'cancelado', 444.31, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ad23423fee');
