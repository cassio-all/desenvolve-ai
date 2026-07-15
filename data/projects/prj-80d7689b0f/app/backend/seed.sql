-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-80d7689b0f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2875', 'Ana Colaborador', 'cancelado', 478.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7172', 'Bruno Colaborador', 'ativo', 201.72, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-2292', 'Carla Colaborador', 'ativo', 262.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8231', 'Diego Colaborador', 'cancelado', 502.31, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9060', 'Elena Colaborador', 'ativo', 400.6, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5732', 'Fábio Colaborador', 'ativo', 347.32, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4303', 'Gisele Colaborador', 'cancelado', 323.03, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1344', 'Hugo Colaborador', 'ativo', 183.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2442', 'Ana Solicitacao', 'concluido', 124.42, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-61442', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9920', 'Bruno Solicitacao', 'ativo', 429.2, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-91920', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7610', 'Carla Solicitacao', 'concluido', 476.1, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-96610', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2430', 'Diego Solicitacao', 'concluido', 14.3, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-00430', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3357', 'Elena Solicitacao', 'pendente', 63.57, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-05357', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1040', 'Fábio Solicitacao', 'ativo', 150.4, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-64040', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2515', 'Gisele Solicitacao', 'cancelado', 285.15, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-77515', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-1793', 'Hugo Solicitacao', 'pendente', 387.93, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-80d7689b0f', 'REF-87793', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4408', 'Ana Aprovacao', 'ativo', 274.08, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3835', 'Bruno Aprovacao', 'cancelado', 128.35, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6324', 'Carla Aprovacao', 'ativo', 393.24, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5023', 'Diego Aprovacao', 'cancelado', 410.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4919', 'Elena Aprovacao', 'cancelado', 169.19, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-7130', 'Fábio Aprovacao', 'concluido', 501.3, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3958', 'Gisele Aprovacao', 'concluido', 39.58, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3118', 'Hugo Aprovacao', 'concluido', 341.18, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-80d7689b0f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9208', 'Ana Anexo', 'ativo', 422.08, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8886', 'Bruno Anexo', 'concluido', 348.86, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3715', 'Carla Anexo', 'cancelado', 347.15, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-8667', 'Diego Anexo', 'cancelado', 256.67, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5807', 'Elena Anexo', 'cancelado', 208.07, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4302', 'Fábio Anexo', 'concluido', 133.02, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4931', 'Gisele Anexo', 'cancelado', 119.31, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-80d7689b0f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4162', 'Hugo Anexo', 'concluido', 421.62, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-80d7689b0f');
