-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-07626ade8e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5862', 'Ana Colaborador', 'concluido', 168.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-07626ade8e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8999', 'Bruno Colaborador', 'cancelado', 249.99, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-07626ade8e', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1247', 'Carla Colaborador', 'cancelado', 392.47, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-07626ade8e', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8119', 'Diego Colaborador', 'cancelado', 61.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-07626ade8e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5857', 'Elena Colaborador', 'pendente', 388.57, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-07626ade8e', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6106', 'Fábio Colaborador', 'concluido', 181.06, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-07626ade8e', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8651', 'Gisele Colaborador', 'cancelado', 226.51, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-07626ade8e', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1447', 'Hugo Colaborador', 'cancelado', 104.47, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-07626ade8e', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2764', 'Ana Solicitacao', 'ativo', 317.64, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-80764', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1313', 'Bruno Solicitacao', 'pendente', 253.13, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-24313', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7648', 'Carla Solicitacao', 'ativo', 426.48, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-91648', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5995', 'Diego Solicitacao', 'cancelado', 459.95, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-44995', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1565', 'Elena Solicitacao', 'pendente', 195.65, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-68565', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4905', 'Fábio Solicitacao', 'pendente', 339.05, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-32905', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9310', 'Gisele Solicitacao', 'concluido', 273.1, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-26310', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5207', 'Hugo Solicitacao', 'cancelado', 412.07, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-07626ade8e', 'REF-90207', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9685', 'Ana Aprovacao', 'pendente', 386.85, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6858', 'Bruno Aprovacao', 'concluido', 508.58, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7059', 'Carla Aprovacao', 'cancelado', 240.59, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6021', 'Diego Aprovacao', 'pendente', 330.21, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2602', 'Elena Aprovacao', 'concluido', 186.02, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2940', 'Fábio Aprovacao', 'ativo', 319.4, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7922', 'Gisele Aprovacao', 'concluido', 109.22, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4275', 'Hugo Aprovacao', 'cancelado', 232.75, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-07626ade8e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7679', 'Ana Anexo', 'cancelado', 46.79, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3588', 'Bruno Anexo', 'ativo', 475.88, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2692', 'Carla Anexo', 'ativo', 236.92, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8650', 'Diego Anexo', 'concluido', 116.5, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5636', 'Elena Anexo', 'ativo', 286.36, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3985', 'Fábio Anexo', 'pendente', 449.85, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7755', 'Gisele Anexo', 'cancelado', 207.55, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-07626ade8e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3934', 'Hugo Anexo', 'concluido', 19.34, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-07626ade8e');
