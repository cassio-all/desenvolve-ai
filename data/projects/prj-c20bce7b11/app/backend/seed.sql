-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-c20bce7b11
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9156', 'Ana Colaborador', 'ativo', 261.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5255', 'Bruno Colaborador', 'cancelado', 162.55, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6933', 'Carla Colaborador', 'pendente', 419.33, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9061', 'Diego Colaborador', 'pendente', 170.61, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4018', 'Elena Colaborador', 'concluido', 350.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6211', 'Fábio Colaborador', 'cancelado', 172.11, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1453', 'Gisele Colaborador', 'pendente', 414.53, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9181', 'Hugo Colaborador', 'pendente', 161.81, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5594', 'Ana Solicitacao', 'concluido', 255.94, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-74594', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8684', 'Bruno Solicitacao', 'ativo', 466.84, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-45684', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8405', 'Carla Solicitacao', 'pendente', 444.05, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-43405', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7250', 'Diego Solicitacao', 'concluido', 372.5, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-86250', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3152', 'Elena Solicitacao', 'ativo', 501.52, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-49152', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2969', 'Fábio Solicitacao', 'pendente', 19.69, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-50969', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4375', 'Gisele Solicitacao', 'cancelado', 243.75, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-23375', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6417', 'Hugo Solicitacao', 'pendente', 414.17, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-c20bce7b11', 'REF-40417', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-4759', 'Ana Aprovacao', 'cancelado', 387.59, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5343', 'Bruno Aprovacao', 'cancelado', 393.43, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-4013', 'Carla Aprovacao', 'pendente', 90.13, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4859', 'Diego Aprovacao', 'cancelado', 508.59, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-3609', 'Elena Aprovacao', 'pendente', 146.09, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6362', 'Fábio Aprovacao', 'concluido', 173.62, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1755', 'Gisele Aprovacao', 'cancelado', 87.55, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7488', 'Hugo Aprovacao', 'ativo', 224.88, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-c20bce7b11');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5984', 'Ana Anexo', 'ativo', 329.84, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3839', 'Bruno Anexo', 'cancelado', 398.39, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6864', 'Carla Anexo', 'ativo', 158.64, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3207', 'Diego Anexo', 'cancelado', 352.07, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3491', 'Elena Anexo', 'cancelado', 134.91, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1547', 'Fábio Anexo', 'cancelado', 35.47, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5586', 'Gisele Anexo', 'concluido', 465.86, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-c20bce7b11');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1045', 'Hugo Anexo', 'pendente', 260.45, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-c20bce7b11');
