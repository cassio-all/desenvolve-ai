-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-bfcf957097
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1040', 'Ana Colaborador', 'ativo', 410.4, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-bfcf957097', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-7725', 'Bruno Colaborador', 'pendente', 437.25, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-bfcf957097', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7416', 'Carla Colaborador', 'ativo', 214.16, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-bfcf957097', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1735', 'Diego Colaborador', 'cancelado', 47.35, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-bfcf957097', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4112', 'Elena Colaborador', 'ativo', 291.12, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-bfcf957097', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2763', 'Fábio Colaborador', 'cancelado', 257.63, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-bfcf957097', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7753', 'Gisele Colaborador', 'pendente', 107.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-bfcf957097', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7088', 'Hugo Colaborador', 'ativo', 230.88, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-bfcf957097', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1566', 'Ana Solicitacao', 'concluido', 235.66, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-22566', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5977', 'Bruno Solicitacao', 'pendente', 489.77, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-47977', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7805', 'Carla Solicitacao', 'pendente', 168.05, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-65805', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4927', 'Diego Solicitacao', 'cancelado', 69.27, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-05927', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5405', 'Elena Solicitacao', 'pendente', 204.05, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-69405', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2822', 'Fábio Solicitacao', 'concluido', 58.22, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-54822', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7022', 'Gisele Solicitacao', 'concluido', 320.22, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-81022', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2114', 'Hugo Solicitacao', 'concluido', 461.14, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-bfcf957097', 'REF-45114', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8463', 'Ana Aprovacao', 'cancelado', 54.63, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6541', 'Bruno Aprovacao', 'pendente', 255.41, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1315', 'Carla Aprovacao', 'cancelado', 183.15, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9415', 'Diego Aprovacao', 'cancelado', 214.15, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1045', 'Elena Aprovacao', 'pendente', 430.45, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2994', 'Fábio Aprovacao', 'concluido', 369.94, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8444', 'Gisele Aprovacao', 'ativo', 64.44, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6831', 'Hugo Aprovacao', 'cancelado', 98.31, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-bfcf957097');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7063', 'Ana Anexo', 'cancelado', 120.63, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6775', 'Bruno Anexo', 'cancelado', 67.75, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4778', 'Carla Anexo', 'concluido', 507.78, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2025', 'Diego Anexo', 'pendente', 150.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1890', 'Elena Anexo', 'concluido', 428.9, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2801', 'Fábio Anexo', 'pendente', 28.01, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1860', 'Gisele Anexo', 'ativo', 108.6, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-bfcf957097');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8420', 'Hugo Anexo', 'ativo', 264.2, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-bfcf957097');
