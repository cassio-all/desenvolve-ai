-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-33995e08a4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1404', 'Ana Colaborador', 'ativo', 334.04, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-33995e08a4', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2634', 'Bruno Colaborador', 'concluido', 376.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-33995e08a4', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8253', 'Carla Colaborador', 'pendente', 382.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-33995e08a4', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7957', 'Diego Colaborador', 'pendente', 329.57, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-33995e08a4', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2853', 'Elena Colaborador', 'pendente', 88.53, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-33995e08a4', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8480', 'Fábio Colaborador', 'ativo', 354.8, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-33995e08a4', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3494', 'Gisele Colaborador', 'concluido', 174.94, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-33995e08a4', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6982', 'Hugo Colaborador', 'concluido', 29.82, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-33995e08a4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7433', 'Ana Solicitacao', 'pendente', 374.33, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-36433', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8747', 'Bruno Solicitacao', 'cancelado', 157.47, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-64747', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7868', 'Carla Solicitacao', 'ativo', 408.68, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-89868', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2824', 'Diego Solicitacao', 'ativo', 218.24, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-20824', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7789', 'Elena Solicitacao', 'pendente', 67.89, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-05789', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8074', 'Fábio Solicitacao', 'concluido', 200.74, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-69074', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8346', 'Gisele Solicitacao', 'concluido', 13.46, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-50346', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4138', 'Hugo Solicitacao', 'concluido', 201.38, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-33995e08a4', 'REF-69138', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3172', 'Ana Aprovacao', 'ativo', 41.72, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1138', 'Bruno Aprovacao', 'concluido', 151.38, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4446', 'Carla Aprovacao', 'concluido', 304.46, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7690', 'Diego Aprovacao', 'concluido', 106.9, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3743', 'Elena Aprovacao', 'cancelado', 507.43, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3345', 'Fábio Aprovacao', 'pendente', 363.45, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6435', 'Gisele Aprovacao', 'cancelado', 494.35, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8667', 'Hugo Aprovacao', 'cancelado', 136.67, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-33995e08a4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2247', 'Ana Anexo', 'cancelado', 302.47, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2660', 'Bruno Anexo', 'ativo', 256.6, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5212', 'Carla Anexo', 'ativo', 312.12, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5951', 'Diego Anexo', 'cancelado', 459.51, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-7416', 'Elena Anexo', 'ativo', 54.16, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8386', 'Fábio Anexo', 'concluido', 173.86, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3400', 'Gisele Anexo', 'ativo', 104.0, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-33995e08a4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2478', 'Hugo Anexo', 'concluido', 314.78, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-33995e08a4');
