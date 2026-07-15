-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-749c847255
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7716', 'Ana Colaborador', 'ativo', 397.16, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-749c847255', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6747', 'Bruno Colaborador', 'cancelado', 497.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-749c847255', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-5095', 'Carla Colaborador', 'cancelado', 250.95, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-749c847255', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5884', 'Diego Colaborador', 'ativo', 418.84, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-749c847255', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1035', 'Elena Colaborador', 'cancelado', 340.35, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-749c847255', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1426', 'Fábio Colaborador', 'concluido', 94.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-749c847255', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8447', 'Gisele Colaborador', 'cancelado', 24.47, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-749c847255', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6667', 'Hugo Colaborador', 'cancelado', 236.67, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-749c847255', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5491', 'Ana Solicitacao', 'cancelado', 164.91, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-65491', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1190', 'Bruno Solicitacao', 'concluido', 171.9, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-16190', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9569', 'Carla Solicitacao', 'pendente', 325.69, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-81569', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8760', 'Diego Solicitacao', 'ativo', 357.6, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-84760', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3591', 'Elena Solicitacao', 'cancelado', 485.91, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-47591', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1441', 'Fábio Solicitacao', 'pendente', 84.41, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-07441', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9918', 'Gisele Solicitacao', 'concluido', 409.18, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-39918', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-7755', 'Hugo Solicitacao', 'cancelado', 257.55, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-749c847255', 'REF-24755', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3840', 'Ana Aprovacao', 'ativo', 198.4, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3552', 'Bruno Aprovacao', 'ativo', 325.52, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6310', 'Carla Aprovacao', 'concluido', 203.1, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3010', 'Diego Aprovacao', 'concluido', 400.1, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5836', 'Elena Aprovacao', 'ativo', 88.36, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1136', 'Fábio Aprovacao', 'ativo', 381.36, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4379', 'Gisele Aprovacao', 'cancelado', 373.79, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9895', 'Hugo Aprovacao', 'cancelado', 378.95, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-749c847255');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4227', 'Ana Anexo', 'cancelado', 142.27, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9439', 'Bruno Anexo', 'cancelado', 204.39, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5813', 'Carla Anexo', 'pendente', 168.13, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2919', 'Diego Anexo', 'cancelado', 319.19, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5116', 'Elena Anexo', 'ativo', 481.16, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9880', 'Fábio Anexo', 'ativo', 498.8, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5115', 'Gisele Anexo', 'cancelado', 351.15, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-749c847255');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-3241', 'Hugo Anexo', 'pendente', 422.41, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-749c847255');
