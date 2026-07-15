-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-34f35dc64b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1750', 'Ana Colaborador', 'concluido', 157.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2117', 'Bruno Colaborador', 'pendente', 311.17, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7919', 'Carla Colaborador', 'cancelado', 379.19, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4181', 'Diego Colaborador', 'pendente', 131.81, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2719', 'Elena Colaborador', 'cancelado', 307.19, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2588', 'Fábio Colaborador', 'ativo', 275.88, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9543', 'Gisele Colaborador', 'cancelado', 45.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7018', 'Hugo Colaborador', 'concluido', 260.18, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6695', 'Ana Solicitacao', 'cancelado', 196.95, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-18695', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6474', 'Bruno Solicitacao', 'concluido', 304.74, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-79474', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9313', 'Carla Solicitacao', 'pendente', 493.13, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-48313', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9214', 'Diego Solicitacao', 'concluido', 292.14, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-78214', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7391', 'Elena Solicitacao', 'cancelado', 103.91, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-59391', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5923', 'Fábio Solicitacao', 'cancelado', 319.23, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-80923', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4541', 'Gisele Solicitacao', 'pendente', 405.41, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-39541', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7308', 'Hugo Solicitacao', 'ativo', 413.08, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-34f35dc64b', 'REF-40308', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1700', 'Ana Aprovacao', 'ativo', 447.0, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3639', 'Bruno Aprovacao', 'cancelado', 236.39, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7167', 'Carla Aprovacao', 'cancelado', 31.67, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2748', 'Diego Aprovacao', 'ativo', 117.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3599', 'Elena Aprovacao', 'cancelado', 285.99, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2295', 'Fábio Aprovacao', 'cancelado', 502.95, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5104', 'Gisele Aprovacao', 'ativo', 431.04, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3937', 'Hugo Aprovacao', 'pendente', 449.37, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-34f35dc64b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2852', 'Ana Anexo', 'ativo', 238.52, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1542', 'Bruno Anexo', 'concluido', 35.42, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5019', 'Carla Anexo', 'cancelado', 400.19, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1214', 'Diego Anexo', 'concluido', 442.14, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2914', 'Elena Anexo', 'concluido', 319.14, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9591', 'Fábio Anexo', 'cancelado', 165.91, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4434', 'Gisele Anexo', 'concluido', 204.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-34f35dc64b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7423', 'Hugo Anexo', 'cancelado', 64.23, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-34f35dc64b');
