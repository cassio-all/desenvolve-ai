-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6b74d877fa
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1496', 'Ana Colaborador', 'ativo', 394.96, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9690', 'Bruno Colaborador', 'concluido', 386.9, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1019', 'Carla Colaborador', 'cancelado', 270.19, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4990', 'Diego Colaborador', 'concluido', 239.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7922', 'Elena Colaborador', 'concluido', 69.22, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6900', 'Fábio Colaborador', 'ativo', 39.0, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6085', 'Gisele Colaborador', 'pendente', 350.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8656', 'Hugo Colaborador', 'ativo', 236.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5520', 'Ana Solicitacao', 'ativo', 45.2, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-53520', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2152', 'Bruno Solicitacao', 'ativo', 461.52, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-95152', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6701', 'Carla Solicitacao', 'pendente', 287.01, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-27701', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3587', 'Diego Solicitacao', 'cancelado', 185.87, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-17587', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5446', 'Elena Solicitacao', 'concluido', 194.46, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-18446', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4808', 'Fábio Solicitacao', 'ativo', 478.08, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-96808', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9890', 'Gisele Solicitacao', 'concluido', 468.9, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-95890', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1203', 'Hugo Solicitacao', 'cancelado', 262.03, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6b74d877fa', 'REF-75203', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5375', 'Ana Aprovacao', 'cancelado', 383.75, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9471', 'Bruno Aprovacao', 'cancelado', 64.71, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3064', 'Carla Aprovacao', 'ativo', 470.64, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7976', 'Diego Aprovacao', 'ativo', 109.76, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9558', 'Elena Aprovacao', 'concluido', 75.58, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1567', 'Fábio Aprovacao', 'cancelado', 405.67, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2672', 'Gisele Aprovacao', 'ativo', 386.72, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6178', 'Hugo Aprovacao', 'concluido', 441.78, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6b74d877fa');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5040', 'Ana Anexo', 'ativo', 160.4, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3989', 'Bruno Anexo', 'pendente', 139.89, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1733', 'Carla Anexo', 'pendente', 137.33, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1559', 'Diego Anexo', 'cancelado', 205.59, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6422', 'Elena Anexo', 'concluido', 424.22, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8034', 'Fábio Anexo', 'concluido', 270.34, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3798', 'Gisele Anexo', 'concluido', 377.98, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6b74d877fa');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2034', 'Hugo Anexo', 'concluido', 390.34, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6b74d877fa');
