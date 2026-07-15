-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-ee1efa0a5a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5005', 'Ana Colaborador', 'pendente', 10.05, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1683', 'Bruno Colaborador', 'cancelado', 246.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8582', 'Carla Colaborador', 'concluido', 155.82, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5231', 'Diego Colaborador', 'cancelado', 172.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7700', 'Elena Colaborador', 'ativo', 47.0, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-3239', 'Fábio Colaborador', 'cancelado', 462.39, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9670', 'Gisele Colaborador', 'concluido', 106.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4628', 'Hugo Colaborador', 'ativo', 386.28, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2366', 'Ana Solicitacao', 'concluido', 33.66, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-52366', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7864', 'Bruno Solicitacao', 'ativo', 38.64, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-02864', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8821', 'Carla Solicitacao', 'pendente', 218.21, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-70821', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8997', 'Diego Solicitacao', 'pendente', 369.97, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-85997', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5262', 'Elena Solicitacao', 'concluido', 282.62, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-77262', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2197', 'Fábio Solicitacao', 'pendente', 201.97, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-19197', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9708', 'Gisele Solicitacao', 'ativo', 317.08, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-80708', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1087', 'Hugo Solicitacao', 'cancelado', 90.87, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-ee1efa0a5a', 'REF-08087', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8636', 'Ana Aprovacao', 'ativo', 166.36, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2727', 'Bruno Aprovacao', 'cancelado', 77.27, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9026', 'Carla Aprovacao', 'concluido', 480.26, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6761', 'Diego Aprovacao', 'pendente', 337.61, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3108', 'Elena Aprovacao', 'ativo', 131.08, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3836', 'Fábio Aprovacao', 'ativo', 18.36, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2365', 'Gisele Aprovacao', 'pendente', 93.65, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7321', 'Hugo Aprovacao', 'pendente', 473.21, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6519', 'Ana Anexo', 'cancelado', 45.19, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7471', 'Bruno Anexo', 'cancelado', 254.71, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2677', 'Carla Anexo', 'pendente', 106.77, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7352', 'Diego Anexo', 'ativo', 393.52, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7562', 'Elena Anexo', 'concluido', 375.62, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1985', 'Fábio Anexo', 'pendente', 459.85, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4885', 'Gisele Anexo', 'pendente', 138.85, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7050', 'Hugo Anexo', 'concluido', 180.5, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-ee1efa0a5a');
