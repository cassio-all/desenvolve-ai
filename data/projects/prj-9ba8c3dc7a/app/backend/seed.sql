-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9ba8c3dc7a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-6662', 'Ana Colaborador', 'concluido', 336.62, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2456', 'Bruno Colaborador', 'ativo', 454.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6992', 'Carla Colaborador', 'ativo', 399.92, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9355', 'Diego Colaborador', 'cancelado', 143.55, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2293', 'Elena Colaborador', 'pendente', 62.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1812', 'Fábio Colaborador', 'ativo', 418.12, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4764', 'Gisele Colaborador', 'ativo', 307.64, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4383', 'Hugo Colaborador', 'cancelado', 133.83, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1395', 'Ana Solicitacao', 'cancelado', 123.95, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-61395', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2122', 'Bruno Solicitacao', 'concluido', 171.22, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-66122', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2256', 'Carla Solicitacao', 'ativo', 22.56, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-51256', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2926', 'Diego Solicitacao', 'concluido', 219.26, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-70926', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5718', 'Elena Solicitacao', 'concluido', 417.18, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-90718', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2501', 'Fábio Solicitacao', 'pendente', 495.01, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-48501', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4262', 'Gisele Solicitacao', 'concluido', 242.62, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-73262', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5993', 'Hugo Solicitacao', 'pendente', 159.93, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a', 'REF-14993', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2512', 'Ana Aprovacao', 'ativo', 135.12, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-2387', 'Bruno Aprovacao', 'cancelado', 233.87, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2872', 'Carla Aprovacao', 'ativo', 358.72, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3719', 'Diego Aprovacao', 'cancelado', 27.19, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1807', 'Elena Aprovacao', 'cancelado', 158.07, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1364', 'Fábio Aprovacao', 'ativo', 53.64, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-6631', 'Gisele Aprovacao', 'cancelado', 466.31, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-8499', 'Hugo Aprovacao', 'cancelado', 404.99, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2113', 'Ana Anexo', 'pendente', 431.13, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5965', 'Bruno Anexo', 'pendente', 19.65, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4927', 'Carla Anexo', 'cancelado', 359.27, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2791', 'Diego Anexo', 'cancelado', 367.91, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3113', 'Elena Anexo', 'pendente', 121.13, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5171', 'Fábio Anexo', 'cancelado', 161.71, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2169', 'Gisele Anexo', 'pendente', 371.69, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7494', 'Hugo Anexo', 'concluido', 64.94, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9ba8c3dc7a');
