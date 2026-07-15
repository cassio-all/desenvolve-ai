-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-686b01ec81
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2987', 'Ana Colaborador', 'cancelado', 229.87, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-686b01ec81', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7575', 'Bruno Colaborador', 'cancelado', 255.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-686b01ec81', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7978', 'Carla Colaborador', 'concluido', 239.78, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-686b01ec81', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1023', 'Diego Colaborador', 'cancelado', 500.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-686b01ec81', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7312', 'Elena Colaborador', 'ativo', 183.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-686b01ec81', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7434', 'Fábio Colaborador', 'concluido', 424.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-686b01ec81', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6346', 'Gisele Colaborador', 'concluido', 103.46, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-686b01ec81', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3067', 'Hugo Colaborador', 'cancelado', 150.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-686b01ec81', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6912', 'Ana Solicitacao', 'ativo', 89.12, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-07912', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-3076', 'Bruno Solicitacao', 'ativo', 30.76, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-02076', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1893', 'Carla Solicitacao', 'pendente', 408.93, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-89893', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5292', 'Diego Solicitacao', 'ativo', 192.92, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-18292', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3354', 'Elena Solicitacao', 'concluido', 193.54, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-68354', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4087', 'Fábio Solicitacao', 'cancelado', 220.87, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-21087', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9407', 'Gisele Solicitacao', 'cancelado', 124.07, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-61407', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9427', 'Hugo Solicitacao', 'cancelado', 34.27, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-686b01ec81', 'REF-02427', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3703', 'Ana Aprovacao', 'cancelado', 397.03, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7087', 'Bruno Aprovacao', 'cancelado', 430.87, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5294', 'Carla Aprovacao', 'concluido', 322.94, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7434', 'Diego Aprovacao', 'concluido', 454.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8476', 'Elena Aprovacao', 'ativo', 254.76, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7981', 'Fábio Aprovacao', 'pendente', 89.81, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6468', 'Gisele Aprovacao', 'ativo', 314.68, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6802', 'Hugo Aprovacao', 'concluido', 498.02, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-686b01ec81');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8863', 'Ana Anexo', 'cancelado', 108.63, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1500', 'Bruno Anexo', 'ativo', 45.0, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9012', 'Carla Anexo', 'ativo', 340.12, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3550', 'Diego Anexo', 'concluido', 405.5, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9224', 'Elena Anexo', 'ativo', 172.24, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4464', 'Fábio Anexo', 'ativo', 54.64, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6536', 'Gisele Anexo', 'ativo', 65.36, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-686b01ec81');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2953', 'Hugo Anexo', 'pendente', 379.53, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-686b01ec81');
