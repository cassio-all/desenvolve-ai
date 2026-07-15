-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-db80df59ab
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9630', 'Ana Colaborador', 'concluido', 66.3, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-db80df59ab', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4892', 'Bruno Colaborador', 'ativo', 238.92, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-db80df59ab', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6884', 'Carla Colaborador', 'ativo', 98.84, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-db80df59ab', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5080', 'Diego Colaborador', 'ativo', 320.8, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-db80df59ab', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2386', 'Elena Colaborador', 'concluido', 93.86, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-db80df59ab', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6270', 'Fábio Colaborador', 'concluido', 392.7, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-db80df59ab', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5270', 'Gisele Colaborador', 'concluido', 142.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-db80df59ab', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9907', 'Hugo Colaborador', 'cancelado', 399.07, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-db80df59ab', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1374', 'Ana Solicitacao', 'concluido', 53.74, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-54374', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9747', 'Bruno Solicitacao', 'cancelado', 217.47, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-20747', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8765', 'Carla Solicitacao', 'pendente', 417.65, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-90765', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9943', 'Diego Solicitacao', 'cancelado', 439.43, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-42943', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8447', 'Elena Solicitacao', 'cancelado', 104.47, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-09447', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4786', 'Fábio Solicitacao', 'concluido', 227.86, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-71786', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5000', 'Gisele Solicitacao', 'ativo', 430.0, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-92000', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8360', 'Hugo Solicitacao', 'ativo', 93.6, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-db80df59ab', 'REF-58360', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3961', 'Ana Aprovacao', 'pendente', 429.61, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8558', 'Bruno Aprovacao', 'concluido', 305.58, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5347', 'Carla Aprovacao', 'cancelado', 483.47, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4272', 'Diego Aprovacao', 'ativo', 152.72, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1251', 'Elena Aprovacao', 'cancelado', 432.51, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3798', 'Fábio Aprovacao', 'concluido', 497.98, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7150', 'Gisele Aprovacao', 'concluido', 351.5, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6862', 'Hugo Aprovacao', 'concluido', 108.62, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-db80df59ab');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1296', 'Ana Anexo', 'ativo', 312.96, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-4588', 'Bruno Anexo', 'ativo', 465.88, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7678', 'Carla Anexo', 'concluido', 186.78, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8788', 'Diego Anexo', 'ativo', 397.88, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1278', 'Elena Anexo', 'concluido', 322.78, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9572', 'Fábio Anexo', 'ativo', 325.72, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6071', 'Gisele Anexo', 'cancelado', 390.71, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-db80df59ab');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7034', 'Hugo Anexo', 'concluido', 160.34, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-db80df59ab');
