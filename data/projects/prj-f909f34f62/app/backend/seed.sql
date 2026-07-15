-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-f909f34f62
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5589', 'Ana Colaborador', 'pendente', 405.89, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-f909f34f62', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1573', 'Bruno Colaborador', 'pendente', 305.73, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-f909f34f62', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9789', 'Carla Colaborador', 'pendente', 307.89, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-f909f34f62', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8982', 'Diego Colaborador', 'concluido', 319.82, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-f909f34f62', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8752', 'Elena Colaborador', 'ativo', 307.52, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-f909f34f62', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4767', 'Fábio Colaborador', 'cancelado', 17.67, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-f909f34f62', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7955', 'Gisele Colaborador', 'cancelado', 99.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-f909f34f62', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9765', 'Hugo Colaborador', 'pendente', 437.65, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-f909f34f62', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1518', 'Ana Solicitacao', 'concluido', 175.18, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-66518', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-5614', 'Bruno Solicitacao', 'concluido', 496.14, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-98614', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3589', 'Carla Solicitacao', 'pendente', 415.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-40589', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-8195', 'Diego Solicitacao', 'cancelado', 501.95, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-99195', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-5501', 'Elena Solicitacao', 'pendente', 295.01, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-28501', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8048', 'Fábio Solicitacao', 'ativo', 220.48, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-71048', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8585', 'Gisele Solicitacao', 'pendente', 175.85, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-16585', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3653', 'Hugo Solicitacao', 'pendente', 286.53, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-f909f34f62', 'REF-27653', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2599', 'Ana Aprovacao', 'cancelado', 225.99, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5613', 'Bruno Aprovacao', 'pendente', 96.13, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3727', 'Carla Aprovacao', 'cancelado', 477.27, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6520', 'Diego Aprovacao', 'ativo', 415.2, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4352', 'Elena Aprovacao', 'ativo', 493.52, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1140', 'Fábio Aprovacao', 'ativo', 61.4, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4721', 'Gisele Aprovacao', 'pendente', 47.21, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4826', 'Hugo Aprovacao', 'concluido', 448.26, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-f909f34f62');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5746', 'Ana Anexo', 'concluido', 47.46, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1550', 'Bruno Anexo', 'concluido', 65.5, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6029', 'Carla Anexo', 'pendente', 290.29, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2706', 'Diego Anexo', 'concluido', 337.06, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9426', 'Elena Anexo', 'concluido', 424.26, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2312', 'Fábio Anexo', 'ativo', 93.12, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5651', 'Gisele Anexo', 'cancelado', 236.51, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-f909f34f62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7379', 'Hugo Anexo', 'cancelado', 63.79, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-f909f34f62');
