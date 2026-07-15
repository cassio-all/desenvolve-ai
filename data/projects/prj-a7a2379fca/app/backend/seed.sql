-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a7a2379fca
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5020', 'Ana Colaborador', 'ativo', 110.2, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8475', 'Bruno Colaborador', 'cancelado', 494.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5778', 'Carla Colaborador', 'concluido', 497.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7075', 'Diego Colaborador', 'cancelado', 430.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6566', 'Elena Colaborador', 'concluido', 385.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6203', 'Fábio Colaborador', 'cancelado', 242.03, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8493', 'Gisele Colaborador', 'pendente', 354.93, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5254', 'Hugo Colaborador', 'concluido', 112.54, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6823', 'Ana Solicitacao', 'cancelado', 308.23, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-29823', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7241', 'Bruno Solicitacao', 'pendente', 182.41, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-17241', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8022', 'Carla Solicitacao', 'concluido', 60.22, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-05022', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9773', 'Diego Solicitacao', 'pendente', 97.73, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-58773', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3262', 'Elena Solicitacao', 'concluido', 272.62, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-26262', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3168', 'Fábio Solicitacao', 'ativo', 131.68, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-12168', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1432', 'Gisele Solicitacao', 'ativo', 154.32, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-64432', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7129', 'Hugo Solicitacao', 'pendente', 231.29, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a7a2379fca', 'REF-22129', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3893', 'Ana Aprovacao', 'pendente', 498.93, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3878', 'Bruno Aprovacao', 'concluido', 108.78, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5116', 'Carla Aprovacao', 'ativo', 381.16, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3326', 'Diego Aprovacao', 'concluido', 303.26, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6358', 'Elena Aprovacao', 'concluido', 53.58, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8696', 'Fábio Aprovacao', 'ativo', 166.96, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9728', 'Gisele Aprovacao', 'ativo', 417.28, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9782', 'Hugo Aprovacao', 'concluido', 207.82, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a7a2379fca');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9617', 'Ana Anexo', 'pendente', 76.17, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5285', 'Bruno Anexo', 'pendente', 242.85, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6810', 'Carla Anexo', 'concluido', 428.1, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2699', 'Diego Anexo', 'cancelado', 56.99, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8700', 'Elena Anexo', 'ativo', 387.0, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2249', 'Fábio Anexo', 'pendente', 102.49, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3888', 'Gisele Anexo', 'ativo', 338.88, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a7a2379fca');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1074', 'Hugo Anexo', 'concluido', 150.74, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a7a2379fca');
