-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cfe362056e
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5070', 'Ana Colaborador', 'concluido', 440.7, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cfe362056e', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2828', 'Bruno Colaborador', 'ativo', 398.28, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cfe362056e', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8148', 'Carla Colaborador', 'ativo', 21.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cfe362056e', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5975', 'Diego Colaborador', 'cancelado', 509.75, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cfe362056e', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3356', 'Elena Colaborador', 'ativo', 153.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cfe362056e', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6471', 'Fábio Colaborador', 'cancelado', 44.71, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cfe362056e', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3148', 'Gisele Colaborador', 'ativo', 171.48, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cfe362056e', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9240', 'Hugo Colaborador', 'ativo', 472.4, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cfe362056e', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6717', 'Ana Solicitacao', 'pendente', 57.17, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-04717', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2546', 'Bruno Solicitacao', 'concluido', 305.46, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-29546', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5369', 'Carla Solicitacao', 'pendente', 63.69, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-55369', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1674', 'Diego Solicitacao', 'concluido', 296.74, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-28674', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8457', 'Elena Solicitacao', 'pendente', 184.57, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-67457', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-3095', 'Fábio Solicitacao', 'cancelado', 250.95, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-74095', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9304', 'Gisele Solicitacao', 'ativo', 373.04, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-36304', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5514', 'Hugo Solicitacao', 'concluido', 65.14, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-cfe362056e', 'REF-05514', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2155', 'Ana Aprovacao', 'cancelado', 361.55, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5034', 'Bruno Aprovacao', 'concluido', 170.34, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4292', 'Carla Aprovacao', 'ativo', 492.92, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3552', 'Diego Aprovacao', 'ativo', 445.52, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9092', 'Elena Aprovacao', 'ativo', 310.92, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2644', 'Fábio Aprovacao', 'ativo', 296.44, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9570', 'Gisele Aprovacao', 'concluido', 215.7, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7958', 'Hugo Aprovacao', 'concluido', 449.58, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-cfe362056e');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8834', 'Ana Anexo', 'concluido', 138.34, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8335', 'Bruno Anexo', 'cancelado', 273.35, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2840', 'Carla Anexo', 'ativo', 228.4, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3697', 'Diego Anexo', 'pendente', 206.97, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2091', 'Elena Anexo', 'cancelado', 190.91, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6680', 'Fábio Anexo', 'ativo', 306.8, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2180', 'Gisele Anexo', 'ativo', 401.8, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-cfe362056e');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1494', 'Hugo Anexo', 'concluido', 94.94, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-cfe362056e');
