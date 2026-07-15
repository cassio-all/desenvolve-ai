-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-beda8b5de4
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-2782', 'Ana Colaborador', 'concluido', 227.82, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4711', 'Bruno Colaborador', 'cancelado', 487.11, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9658', 'Carla Colaborador', 'concluido', 96.58, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9149', 'Diego Colaborador', 'pendente', 241.49, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3949', 'Elena Colaborador', 'pendente', 139.49, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6039', 'Fábio Colaborador', 'cancelado', 350.39, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7443', 'Gisele Colaborador', 'cancelado', 74.43, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-6710', 'Hugo Colaborador', 'concluido', 207.1, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3012', 'Ana Solicitacao', 'ativo', 340.12, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-83012', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7557', 'Bruno Solicitacao', 'pendente', 275.57, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-76557', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6619', 'Carla Solicitacao', 'cancelado', 116.19, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-10619', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8713', 'Diego Solicitacao', 'pendente', 187.13, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-17713', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4664', 'Elena Solicitacao', 'ativo', 226.64, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-21664', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9305', 'Fábio Solicitacao', 'pendente', 443.05, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-93305', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5725', 'Gisele Solicitacao', 'pendente', 167.25, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-15725', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6545', 'Hugo Solicitacao', 'pendente', 455.45, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-beda8b5de4', 'REF-44545', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4497', 'Ana Aprovacao', 'pendente', 304.97, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1981', 'Bruno Aprovacao', 'pendente', 109.81, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3493', 'Carla Aprovacao', 'pendente', 324.93, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4353', 'Diego Aprovacao', 'pendente', 103.53, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5621', 'Elena Aprovacao', 'pendente', 166.21, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2190', 'Fábio Aprovacao', 'concluido', 251.9, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9600', 'Gisele Aprovacao', 'ativo', 186.0, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-1211', 'Hugo Aprovacao', 'cancelado', 152.11, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-beda8b5de4');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6400', 'Ana Anexo', 'ativo', 444.0, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3595', 'Bruno Anexo', 'cancelado', 115.95, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8151', 'Carla Anexo', 'cancelado', 151.51, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9438', 'Diego Anexo', 'concluido', 124.38, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-1520', 'Elena Anexo', 'ativo', 135.2, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6727', 'Fábio Anexo', 'cancelado', 87.27, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3350', 'Gisele Anexo', 'concluido', 373.5, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-beda8b5de4');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5999', 'Hugo Anexo', 'cancelado', 499.99, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-beda8b5de4');
