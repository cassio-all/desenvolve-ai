-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a71f8fe78e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2745', 'Ana Colaborador', 'pendente', 107.45, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3379', 'Bruno Colaborador', 'cancelado', 363.79, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4992', 'Carla Colaborador', 'ativo', 19.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4096', 'Diego Colaborador', 'ativo', 90.96, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8263', 'Elena Colaborador', 'cancelado', 12.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4158', 'Fábio Colaborador', 'concluido', 271.58, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4037', 'Gisele Colaborador', 'pendente', 30.37, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4445', 'Hugo Colaborador', 'pendente', 294.45, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5759', 'Ana Solicitacao', 'cancelado', 377.59, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-86759', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8636', 'Bruno Solicitacao', 'ativo', 396.36, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-38636', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6172', 'Carla Solicitacao', 'ativo', 431.72, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-42172', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7966', 'Diego Solicitacao', 'concluido', 509.66, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-99966', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3345', 'Elena Solicitacao', 'pendente', 413.45, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-90345', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9450', 'Fábio Solicitacao', 'concluido', 14.5, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-00450', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2000', 'Gisele Solicitacao', 'ativo', 420.0, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-41000', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1236', 'Hugo Solicitacao', 'ativo', 492.36, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a71f8fe78e', 'REF-48236', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1060', 'Ana Aprovacao', 'ativo', 480.6, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9834', 'Bruno Aprovacao', 'concluido', 128.34, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1715', 'Carla Aprovacao', 'cancelado', 277.15, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2118', 'Diego Aprovacao', 'concluido', 21.18, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5958', 'Elena Aprovacao', 'concluido', 69.58, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1159', 'Fábio Aprovacao', 'cancelado', 451.59, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3813', 'Gisele Aprovacao', 'pendente', 468.13, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3156', 'Hugo Aprovacao', 'ativo', 91.56, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a71f8fe78e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5462', 'Ana Anexo', 'concluido', 74.62, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7280', 'Bruno Anexo', 'ativo', 412.8, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1460', 'Carla Anexo', 'ativo', 124.6, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7443', 'Diego Anexo', 'cancelado', 354.43, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7767', 'Elena Anexo', 'cancelado', 67.67, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9751', 'Fábio Anexo', 'cancelado', 77.51, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1417', 'Gisele Anexo', 'pendente', 224.17, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6661', 'Hugo Anexo', 'pendente', 506.61, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a71f8fe78e');
