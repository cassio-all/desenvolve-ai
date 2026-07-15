-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-1828260d28
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4250', 'Ana Colaborador', 'concluido', 62.5, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-1828260d28', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9919', 'Bruno Colaborador', 'cancelado', 139.19, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-1828260d28', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6140', 'Carla Colaborador', 'ativo', 181.4, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-1828260d28', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2950', 'Diego Colaborador', 'concluido', 199.5, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-1828260d28', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4476', 'Elena Colaborador', 'ativo', 284.76, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-1828260d28', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9702', 'Fábio Colaborador', 'concluido', 187.02, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-1828260d28', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4631', 'Gisele Colaborador', 'cancelado', 476.31, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-1828260d28', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8476', 'Hugo Colaborador', 'ativo', 234.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-1828260d28', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5825', 'Ana Solicitacao', 'pendente', 198.25, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-68825', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6085', 'Bruno Solicitacao', 'pendente', 460.85, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-45085', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5797', 'Carla Solicitacao', 'pendente', 397.97, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-38797', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7925', 'Diego Solicitacao', 'pendente', 299.25, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-78925', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6559', 'Elena Solicitacao', 'cancelado', 475.59, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-46559', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9396', 'Fábio Solicitacao', 'ativo', 163.96, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-65396', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9241', 'Gisele Solicitacao', 'pendente', 122.41, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-11241', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1722', 'Hugo Solicitacao', 'concluido', 307.22, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-1828260d28', 'REF-79722', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3537', 'Ana Aprovacao', 'pendente', 125.37, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7655', 'Bruno Aprovacao', 'cancelado', 66.55, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5011', 'Carla Aprovacao', 'cancelado', 410.11, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7723', 'Diego Aprovacao', 'cancelado', 337.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3278', 'Elena Aprovacao', 'concluido', 362.78, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3218', 'Fábio Aprovacao', 'concluido', 272.18, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9919', 'Gisele Aprovacao', 'cancelado', 159.19, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5503', 'Hugo Aprovacao', 'cancelado', 485.03, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-1828260d28');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4977', 'Ana Anexo', 'pendente', 139.77, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2407', 'Bruno Anexo', 'cancelado', 84.07, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7061', 'Carla Anexo', 'pendente', 280.61, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6981', 'Diego Anexo', 'pendente', 339.81, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8773', 'Elena Anexo', 'pendente', 77.73, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6802', 'Fábio Anexo', 'concluido', 98.02, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6624', 'Gisele Anexo', 'ativo', 416.24, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-1828260d28');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7271', 'Hugo Anexo', 'cancelado', 442.71, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-1828260d28');
