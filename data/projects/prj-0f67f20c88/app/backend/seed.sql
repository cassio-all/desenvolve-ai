-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0f67f20c88
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1471', 'Ana Colaborador', 'cancelado', 504.71, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7469', 'Bruno Colaborador', 'pendente', 204.69, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8653', 'Carla Colaborador', 'pendente', 256.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3938', 'Diego Colaborador', 'concluido', 269.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3754', 'Elena Colaborador', 'concluido', 67.54, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2187', 'Fábio Colaborador', 'cancelado', 361.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4673', 'Gisele Colaborador', 'pendente', 446.73, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6635', 'Hugo Colaborador', 'cancelado', 56.35, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4429', 'Ana Solicitacao', 'pendente', 114.29, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-60429', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3949', 'Bruno Solicitacao', 'pendente', 389.49, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-37949', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4177', 'Carla Solicitacao', 'pendente', 191.77, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-18177', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8658', 'Diego Solicitacao', 'concluido', 296.58, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-78658', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8440', 'Elena Solicitacao', 'ativo', 334.4, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-82440', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1671', 'Fábio Solicitacao', 'cancelado', 66.71, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-55671', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3411', 'Gisele Solicitacao', 'cancelado', 414.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-90411', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4773', 'Hugo Solicitacao', 'pendente', 37.73, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-0f67f20c88', 'REF-52773', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8882', 'Ana Aprovacao', 'concluido', 388.82, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8190', 'Bruno Aprovacao', 'concluido', 121.9, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1465', 'Carla Aprovacao', 'pendente', 264.65, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5895', 'Diego Aprovacao', 'cancelado', 28.95, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7810', 'Elena Aprovacao', 'concluido', 38.1, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1261', 'Fábio Aprovacao', 'pendente', 132.61, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4455', 'Gisele Aprovacao', 'cancelado', 254.55, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8760', 'Hugo Aprovacao', 'ativo', 157.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-0f67f20c88');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9924', 'Ana Anexo', 'ativo', 29.24, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2074', 'Bruno Anexo', 'concluido', 340.74, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8579', 'Carla Anexo', 'cancelado', 255.79, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5406', 'Diego Anexo', 'concluido', 424.06, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6575', 'Elena Anexo', 'cancelado', 205.75, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7856', 'Fábio Anexo', 'ativo', 118.56, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2047', 'Gisele Anexo', 'cancelado', 160.47, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-0f67f20c88');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1980', 'Hugo Anexo', 'ativo', 289.8, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-0f67f20c88');
