-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-a4441d8322
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2461', 'Ana Colaborador', 'pendente', 134.61, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-a4441d8322', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6783', 'Bruno Colaborador', 'cancelado', 47.83, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-a4441d8322', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3581', 'Carla Colaborador', 'pendente', 85.81, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-a4441d8322', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9385', 'Diego Colaborador', 'pendente', 473.85, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-a4441d8322', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4968', 'Elena Colaborador', 'ativo', 499.68, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-a4441d8322', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5869', 'Fábio Colaborador', 'pendente', 358.69, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-a4441d8322', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2372', 'Gisele Colaborador', 'ativo', 63.72, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-a4441d8322', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5908', 'Hugo Colaborador', 'ativo', 169.08, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-a4441d8322', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3474', 'Ana Solicitacao', 'concluido', 54.74, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-54474', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4187', 'Bruno Solicitacao', 'cancelado', 491.87, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-48187', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4796', 'Carla Solicitacao', 'ativo', 297.96, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-28796', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6114', 'Diego Solicitacao', 'concluido', 311.14, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-30114', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3990', 'Elena Solicitacao', 'concluido', 409.9, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-39990', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9981', 'Fábio Solicitacao', 'pendente', 329.81, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-81981', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1606', 'Gisele Solicitacao', 'concluido', 496.06, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-98606', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6694', 'Hugo Solicitacao', 'concluido', 356.94, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-a4441d8322', 'REF-34694', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9817', 'Ana Aprovacao', 'pendente', 188.17, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9515', 'Bruno Aprovacao', 'cancelado', 25.15, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1088', 'Carla Aprovacao', 'ativo', 250.88, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2027', 'Diego Aprovacao', 'cancelado', 500.27, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2532', 'Elena Aprovacao', 'ativo', 365.32, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1101', 'Fábio Aprovacao', 'pendente', 181.01, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3284', 'Gisele Aprovacao', 'ativo', 142.84, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8240', 'Hugo Aprovacao', 'ativo', 202.4, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-a4441d8322');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2330', 'Ana Anexo', 'concluido', 163.3, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5145', 'Bruno Anexo', 'pendente', 241.45, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9669', 'Carla Anexo', 'pendente', 306.69, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6699', 'Diego Anexo', 'cancelado', 256.99, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9190', 'Elena Anexo', 'concluido', 81.9, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5733', 'Fábio Anexo', 'pendente', 497.33, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3765', 'Gisele Anexo', 'pendente', 17.65, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-a4441d8322');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-9051', 'Hugo Anexo', 'cancelado', 460.51, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-a4441d8322');
