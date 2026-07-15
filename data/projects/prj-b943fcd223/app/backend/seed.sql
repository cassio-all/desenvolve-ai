-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-b943fcd223
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1339', 'Ana Colaborador', 'cancelado', 303.39, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-b943fcd223', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8073', 'Bruno Colaborador', 'pendente', 430.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-b943fcd223', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1142', 'Carla Colaborador', 'concluido', 281.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-b943fcd223', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5436', 'Diego Colaborador', 'ativo', 184.36, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-b943fcd223', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4338', 'Elena Colaborador', 'concluido', 273.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-b943fcd223', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4244', 'Fábio Colaborador', 'ativo', 482.44, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-b943fcd223', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2987', 'Gisele Colaborador', 'cancelado', 339.87, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-b943fcd223', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1338', 'Hugo Colaborador', 'concluido', 333.38, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-b943fcd223', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4613', 'Ana Solicitacao', 'pendente', 96.13, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-08613', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1164', 'Bruno Solicitacao', 'ativo', 191.64, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-18164', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3347', 'Carla Solicitacao', 'cancelado', 383.47, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-87347', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-3841', 'Diego Solicitacao', 'pendente', 378.41, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-36841', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9705', 'Elena Solicitacao', 'pendente', 397.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-88705', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9390', 'Fábio Solicitacao', 'concluido', 33.9, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-52390', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2511', 'Gisele Solicitacao', 'cancelado', 205.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-19511', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5656', 'Hugo Solicitacao', 'ativo', 326.56, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-b943fcd223', 'REF-81656', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8290', 'Ana Aprovacao', 'concluido', 492.9, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7778', 'Bruno Aprovacao', 'concluido', 157.78, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5009', 'Carla Aprovacao', 'pendente', 450.09, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7151', 'Diego Aprovacao', 'cancelado', 141.51, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9438', 'Elena Aprovacao', 'concluido', 324.38, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9838', 'Fábio Aprovacao', 'concluido', 178.38, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3625', 'Gisele Aprovacao', 'pendente', 376.25, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1707', 'Hugo Aprovacao', 'cancelado', 507.07, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-b943fcd223');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5782', 'Ana Anexo', 'concluido', 107.82, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6713', 'Bruno Anexo', 'pendente', 167.13, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2389', 'Carla Anexo', 'pendente', 203.89, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3685', 'Diego Anexo', 'pendente', 146.85, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5490', 'Elena Anexo', 'concluido', 84.9, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4820', 'Fábio Anexo', 'ativo', 318.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6406', 'Gisele Anexo', 'concluido', 404.06, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-b943fcd223');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8752', 'Hugo Anexo', 'ativo', 297.52, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-b943fcd223');
