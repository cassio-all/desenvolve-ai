-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dd432554bd
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9971', 'Ana Colaborador', 'cancelado', 249.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dd432554bd', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9805', 'Bruno Colaborador', 'pendente', 108.05, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dd432554bd', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2977', 'Carla Colaborador', 'pendente', 389.77, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dd432554bd', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5176', 'Diego Colaborador', 'ativo', 51.76, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dd432554bd', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8750', 'Elena Colaborador', 'concluido', 377.5, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dd432554bd', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7544', 'Fábio Colaborador', 'ativo', 465.44, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dd432554bd', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8329', 'Gisele Colaborador', 'pendente', 473.29, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dd432554bd', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9071', 'Hugo Colaborador', 'cancelado', 300.71, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dd432554bd', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3508', 'Ana Solicitacao', 'ativo', 155.08, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-14508', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7992', 'Bruno Solicitacao', 'ativo', 109.92, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-09992', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4356', 'Carla Solicitacao', 'ativo', 373.56, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-86356', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1119', 'Diego Solicitacao', 'cancelado', 131.19, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-12119', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9138', 'Elena Solicitacao', 'concluido', 261.38, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-75138', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6901', 'Fábio Solicitacao', 'pendente', 209.01, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-69901', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5940', 'Gisele Solicitacao', 'ativo', 199.4, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-68940', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4291', 'Hugo Solicitacao', 'cancelado', 332.91, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-dd432554bd', 'REF-32291', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7357', 'Ana Aprovacao', 'pendente', 153.57, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7794', 'Bruno Aprovacao', 'concluido', 497.94, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2236', 'Carla Aprovacao', 'ativo', 322.36, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6350', 'Diego Aprovacao', 'concluido', 333.5, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6436', 'Elena Aprovacao', 'ativo', 404.36, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3836', 'Fábio Aprovacao', 'ativo', 38.36, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5852', 'Gisele Aprovacao', 'ativo', 308.52, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2230', 'Hugo Aprovacao', 'concluido', 452.3, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-dd432554bd');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8298', 'Ana Anexo', 'concluido', 442.98, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3174', 'Bruno Anexo', 'concluido', 141.74, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2649', 'Carla Anexo', 'pendente', 506.49, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6779', 'Diego Anexo', 'cancelado', 277.79, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5009', 'Elena Anexo', 'pendente', 420.09, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7050', 'Fábio Anexo', 'concluido', 300.5, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2461', 'Gisele Anexo', 'pendente', 344.61, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-dd432554bd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8238', 'Hugo Anexo', 'concluido', 502.38, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-dd432554bd');
