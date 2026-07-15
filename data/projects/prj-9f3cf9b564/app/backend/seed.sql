-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9f3cf9b564
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6280', 'Ana Colaborador', 'ativo', 482.8, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9347', 'Bruno Colaborador', 'cancelado', 433.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3242', 'Carla Colaborador', 'concluido', 162.42, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-6311', 'Diego Colaborador', 'cancelado', 223.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7238', 'Elena Colaborador', 'concluido', 332.38, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4867', 'Fábio Colaborador', 'cancelado', 378.67, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6827', 'Gisele Colaborador', 'cancelado', 468.27, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4634', 'Hugo Colaborador', 'concluido', 396.34, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3834', 'Ana Solicitacao', 'concluido', 508.34, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-49834', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5663', 'Bruno Solicitacao', 'cancelado', 176.63, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-16663', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3378', 'Carla Solicitacao', 'concluido', 203.78, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-19378', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4180', 'Diego Solicitacao', 'ativo', 221.8, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-71180', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1726', 'Elena Solicitacao', 'concluido', 307.26, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-29726', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2913', 'Fábio Solicitacao', 'pendente', 409.13, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-89913', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7880', 'Gisele Solicitacao', 'ativo', 28.8, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-51880', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7951', 'Hugo Solicitacao', 'cancelado', 309.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9f3cf9b564', 'REF-79951', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3062', 'Ana Aprovacao', 'concluido', 450.62, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6421', 'Bruno Aprovacao', 'pendente', 454.21, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3876', 'Carla Aprovacao', 'ativo', 308.76, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8533', 'Diego Aprovacao', 'pendente', 75.33, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9889', 'Elena Aprovacao', 'pendente', 348.89, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2835', 'Fábio Aprovacao', 'cancelado', 408.35, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7912', 'Gisele Aprovacao', 'ativo', 39.12, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7860', 'Hugo Aprovacao', 'ativo', 178.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9f3cf9b564');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6078', 'Ana Anexo', 'concluido', 390.78, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9687', 'Bruno Anexo', 'cancelado', 106.87, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6023', 'Carla Anexo', 'cancelado', 430.23, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6133', 'Diego Anexo', 'pendente', 91.33, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2929', 'Elena Anexo', 'pendente', 499.29, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4149', 'Fábio Anexo', 'pendente', 421.49, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5627', 'Gisele Anexo', 'cancelado', 206.27, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7142', 'Hugo Anexo', 'concluido', 401.42, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9f3cf9b564');
