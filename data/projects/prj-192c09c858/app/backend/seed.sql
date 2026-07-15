-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-192c09c858
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3482', 'Ana Colaborador', 'concluido', 444.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-192c09c858', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1876', 'Bruno Colaborador', 'ativo', 78.76, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-192c09c858', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2609', 'Carla Colaborador', 'pendente', 76.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-192c09c858', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3451', 'Diego Colaborador', 'cancelado', 144.51, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-192c09c858', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2917', 'Elena Colaborador', 'pendente', 269.17, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-192c09c858', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5299', 'Fábio Colaborador', 'cancelado', 252.99, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-192c09c858', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5948', 'Gisele Colaborador', 'ativo', 469.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-192c09c858', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4402', 'Hugo Colaborador', 'concluido', 504.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-192c09c858', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7951', 'Ana Solicitacao', 'cancelado', 89.51, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-07951', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2982', 'Bruno Solicitacao', 'concluido', 159.82, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-64982', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6409', 'Carla Solicitacao', 'pendente', 104.09, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-09409', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7407', 'Diego Solicitacao', 'cancelado', 34.07, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-02407', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9734', 'Elena Solicitacao', 'concluido', 197.34, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-18734', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4594', 'Fábio Solicitacao', 'concluido', 375.94, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-36594', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6565', 'Gisele Solicitacao', 'pendente', 365.65, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-35565', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7023', 'Hugo Solicitacao', 'cancelado', 60.23, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-192c09c858', 'REF-05023', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1515', 'Ana Aprovacao', 'cancelado', 485.15, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8289', 'Bruno Aprovacao', 'pendente', 272.89, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1174', 'Carla Aprovacao', 'concluido', 31.74, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6516', 'Diego Aprovacao', 'ativo', 475.16, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6570', 'Elena Aprovacao', 'concluido', 85.7, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7685', 'Fábio Aprovacao', 'pendente', 466.85, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5907', 'Gisele Aprovacao', 'cancelado', 339.07, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2295', 'Hugo Aprovacao', 'cancelado', 102.95, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-192c09c858');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1198', 'Ana Anexo', 'concluido', 331.98, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1809', 'Bruno Anexo', 'pendente', 458.09, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5984', 'Carla Anexo', 'ativo', 469.84, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5599', 'Diego Anexo', 'cancelado', 65.99, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6001', 'Elena Anexo', 'pendente', 320.01, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5061', 'Fábio Anexo', 'pendente', 210.61, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6696', 'Gisele Anexo', 'ativo', 476.96, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-192c09c858');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2955', 'Hugo Anexo', 'cancelado', 419.55, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-192c09c858');
