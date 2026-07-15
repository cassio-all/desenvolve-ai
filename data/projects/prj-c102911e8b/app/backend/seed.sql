-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c102911e8b
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6698', 'Ana Colaborador', 'concluido', 436.98, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c102911e8b', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3050', 'Bruno Colaborador', 'concluido', 60.5, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c102911e8b', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5494', 'Carla Colaborador', 'concluido', 454.94, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c102911e8b', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4560', 'Diego Colaborador', 'ativo', 425.6, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c102911e8b', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8199', 'Elena Colaborador', 'cancelado', 31.99, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c102911e8b', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2490', 'Fábio Colaborador', 'concluido', 184.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c102911e8b', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3592', 'Gisele Colaborador', 'ativo', 265.92, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c102911e8b', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7746', 'Hugo Colaborador', 'concluido', 177.46, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c102911e8b', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2732', 'Ana Solicitacao', 'ativo', 407.32, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-89732', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1387', 'Bruno Solicitacao', 'cancelado', 333.87, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-82387', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9599', 'Carla Solicitacao', 'cancelado', 15.99, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-50599', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3266', 'Diego Solicitacao', 'concluido', 492.66, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-48266', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4359', 'Elena Solicitacao', 'cancelado', 283.59, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-27359', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8882', 'Fábio Solicitacao', 'concluido', 98.82, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-08882', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1876', 'Gisele Solicitacao', 'ativo', 318.76, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-30876', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4644', 'Hugo Solicitacao', 'ativo', 36.44, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-c102911e8b', 'REF-52644', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1977', 'Ana Aprovacao', 'pendente', 179.77, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3299', 'Bruno Aprovacao', 'cancelado', 502.99, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4571', 'Carla Aprovacao', 'cancelado', 365.71, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3017', 'Diego Aprovacao', 'pendente', 120.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9514', 'Elena Aprovacao', 'concluido', 185.14, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7808', 'Fábio Aprovacao', 'ativo', 308.08, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8113', 'Gisele Aprovacao', 'pendente', 381.13, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-5811', 'Hugo Aprovacao', 'cancelado', 508.11, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-c102911e8b');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1008', 'Ana Anexo', 'ativo', 340.08, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8614', 'Bruno Anexo', 'concluido', 126.14, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1231', 'Carla Anexo', 'cancelado', 32.31, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2791', 'Diego Anexo', 'cancelado', 117.91, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2216', 'Elena Anexo', 'ativo', 312.16, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2111', 'Fábio Anexo', 'cancelado', 401.11, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9939', 'Gisele Anexo', 'cancelado', 299.39, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-c102911e8b');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1245', 'Hugo Anexo', 'pendente', 152.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-c102911e8b');
