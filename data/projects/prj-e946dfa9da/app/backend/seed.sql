-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e946dfa9da
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3039', 'Ana Colaborador', 'cancelado', 120.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2140', 'Bruno Colaborador', 'ativo', 231.4, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3663', 'Carla Colaborador', 'cancelado', 316.63, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1371', 'Diego Colaborador', 'cancelado', 483.71, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5458', 'Elena Colaborador', 'concluido', 404.58, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3975', 'Fábio Colaborador', 'cancelado', 89.75, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7642', 'Gisele Colaborador', 'concluido', 126.42, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9762', 'Hugo Colaborador', 'concluido', 87.62, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5534', 'Ana Solicitacao', 'concluido', 365.34, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-35534', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6448', 'Bruno Solicitacao', 'ativo', 104.48, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-59448', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6177', 'Carla Solicitacao', 'pendente', 471.77, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-46177', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4002', 'Diego Solicitacao', 'concluido', 60.02, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-05002', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4482', 'Elena Solicitacao', 'concluido', 404.82, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-39482', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2792', 'Fábio Solicitacao', 'ativo', 27.92, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-51792', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5543', 'Gisele Solicitacao', 'cancelado', 195.43, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-18543', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9914', 'Hugo Solicitacao', 'concluido', 29.14, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e946dfa9da', 'REF-51914', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5031', 'Ana Aprovacao', 'cancelado', 260.31, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6232', 'Bruno Aprovacao', 'ativo', 432.32, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7181', 'Carla Aprovacao', 'pendente', 451.81, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1649', 'Diego Aprovacao', 'pendente', 486.49, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4758', 'Elena Aprovacao', 'concluido', 427.58, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6520', 'Fábio Aprovacao', 'ativo', 255.2, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7377', 'Gisele Aprovacao', 'pendente', 73.77, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3640', 'Hugo Aprovacao', 'ativo', 206.4, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e946dfa9da');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9130', 'Ana Anexo', 'concluido', 481.3, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6998', 'Bruno Anexo', 'concluido', 439.98, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5716', 'Carla Anexo', 'ativo', 157.16, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8768', 'Diego Anexo', 'ativo', 467.68, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7592', 'Elena Anexo', 'ativo', 495.92, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6895', 'Fábio Anexo', 'cancelado', 278.95, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4545', 'Gisele Anexo', 'pendente', 395.45, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e946dfa9da');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5326', 'Hugo Anexo', 'concluido', 383.26, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e946dfa9da');
