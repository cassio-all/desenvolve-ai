-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-24daca828d
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7057', 'Ana Colaborador', 'pendente', 400.57, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-24daca828d', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2874', 'Bruno Colaborador', 'concluido', 188.74, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-24daca828d', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9087', 'Carla Colaborador', 'cancelado', 480.87, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-24daca828d', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2795', 'Diego Colaborador', 'cancelado', 317.95, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-24daca828d', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4911', 'Elena Colaborador', 'cancelado', 179.11, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-24daca828d', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8236', 'Fábio Colaborador', 'ativo', 252.36, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-24daca828d', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3506', 'Gisele Colaborador', 'concluido', 275.06, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-24daca828d', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9115', 'Hugo Colaborador', 'cancelado', 491.15, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-24daca828d', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7961', 'Ana Solicitacao', 'pendente', 389.61, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-87961', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1732', 'Bruno Solicitacao', 'ativo', 87.32, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-57732', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3883', 'Carla Solicitacao', 'cancelado', 368.83, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-35883', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3037', 'Diego Solicitacao', 'pendente', 380.37, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-87037', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5355', 'Elena Solicitacao', 'cancelado', 203.55, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-19355', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3052', 'Fábio Solicitacao', 'ativo', 10.52, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-50052', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8487', 'Gisele Solicitacao', 'cancelado', 274.87, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-76487', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3505', 'Hugo Solicitacao', 'pendente', 415.05, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-24daca828d', 'REF-90505', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9124', 'Ana Aprovacao', 'ativo', 391.24, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5352', 'Bruno Aprovacao', 'ativo', 223.52, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2437', 'Carla Aprovacao', 'pendente', 224.37, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9080', 'Diego Aprovacao', 'ativo', 350.8, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7633', 'Elena Aprovacao', 'pendente', 426.33, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1593', 'Fábio Aprovacao', 'pendente', 335.93, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3353', 'Gisele Aprovacao', 'pendente', 273.53, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7392', 'Hugo Aprovacao', 'ativo', 403.92, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-24daca828d');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3005', 'Ana Anexo', 'pendente', 400.05, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9638', 'Bruno Anexo', 'concluido', 286.38, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4340', 'Carla Anexo', 'ativo', 353.4, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4481', 'Diego Anexo', 'pendente', 384.81, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3577', 'Elena Anexo', 'pendente', 205.77, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9162', 'Fábio Anexo', 'concluido', 91.62, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-7654', 'Gisele Anexo', 'concluido', 256.54, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-24daca828d');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6648', 'Hugo Anexo', 'ativo', 326.48, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-24daca828d');
