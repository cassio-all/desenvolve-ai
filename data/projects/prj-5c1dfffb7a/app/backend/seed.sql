-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5c1dfffb7a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5554', 'Ana Colaborador', 'concluido', 445.54, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3077', 'Bruno Colaborador', 'pendente', 360.77, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3661', 'Carla Colaborador', 'pendente', 356.61, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3588', 'Diego Colaborador', 'ativo', 125.88, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1195', 'Elena Colaborador', 'cancelado', 391.95, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8197', 'Fábio Colaborador', 'pendente', 141.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6897', 'Gisele Colaborador', 'pendente', 478.97, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3787', 'Hugo Colaborador', 'cancelado', 207.87, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1132', 'Ana Solicitacao', 'ativo', 31.32, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-02132', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1919', 'Bruno Solicitacao', 'cancelado', 109.19, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-09919', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6867', 'Carla Solicitacao', 'cancelado', 428.67, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-91867', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6083', 'Diego Solicitacao', 'cancelado', 30.83, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-52083', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9160', 'Elena Solicitacao', 'ativo', 41.6, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-03160', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9951', 'Fábio Solicitacao', 'cancelado', 469.51, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-45951', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-2211', 'Gisele Solicitacao', 'cancelado', 92.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-58211', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9807', 'Hugo Solicitacao', 'cancelado', 18.07, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-5c1dfffb7a', 'REF-50807', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5539', 'Ana Aprovacao', 'cancelado', 305.39, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2671', 'Bruno Aprovacao', 'cancelado', 456.71, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3830', 'Carla Aprovacao', 'concluido', 188.3, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5610', 'Diego Aprovacao', 'concluido', 266.1, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-9428', 'Elena Aprovacao', 'ativo', 454.28, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1065', 'Fábio Aprovacao', 'pendente', 220.65, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5460', 'Gisele Aprovacao', 'ativo', 484.6, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1425', 'Hugo Aprovacao', 'pendente', 454.25, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3935', 'Ana Anexo', 'cancelado', 429.35, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-9868', 'Bruno Anexo', 'ativo', 248.68, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-9610', 'Carla Anexo', 'concluido', 76.1, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4038', 'Diego Anexo', 'concluido', 370.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5362', 'Elena Anexo', 'concluido', 323.62, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-4728', 'Fábio Anexo', 'ativo', 307.28, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4666', 'Gisele Anexo', 'concluido', 346.66, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5190', 'Hugo Anexo', 'concluido', 131.9, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-5c1dfffb7a');
