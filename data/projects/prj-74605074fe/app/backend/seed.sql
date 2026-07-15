-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-74605074fe
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4240', 'Ana Colaborador', 'ativo', 22.4, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-74605074fe', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2516', 'Bruno Colaborador', 'ativo', 455.16, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-74605074fe', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9353', 'Carla Colaborador', 'pendente', 153.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-74605074fe', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8474', 'Diego Colaborador', 'concluido', 374.74, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-74605074fe', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5470', 'Elena Colaborador', 'concluido', 364.7, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-74605074fe', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8037', 'Fábio Colaborador', 'pendente', 280.37, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-74605074fe', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9220', 'Gisele Colaborador', 'ativo', 162.2, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-74605074fe', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9112', 'Hugo Colaborador', 'ativo', 431.12, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-74605074fe', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3544', 'Ana Solicitacao', 'ativo', 345.44, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-83544', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4235', 'Bruno Solicitacao', 'cancelado', 42.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-53235', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1613', 'Carla Solicitacao', 'pendente', 406.13, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-89613', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7770', 'Diego Solicitacao', 'concluido', 497.7, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-98770', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1989', 'Elena Solicitacao', 'pendente', 419.89, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-90989', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4839', 'Fábio Solicitacao', 'cancelado', 238.39, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-22839', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3572', 'Gisele Solicitacao', 'ativo', 465.72, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-95572', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6122', 'Hugo Solicitacao', 'concluido', 41.22, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-74605074fe', 'REF-53122', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8572', 'Ana Aprovacao', 'ativo', 435.72, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-7318', 'Bruno Aprovacao', 'concluido', 353.18, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7740', 'Carla Aprovacao', 'ativo', 497.4, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9975', 'Diego Aprovacao', 'cancelado', 409.75, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2040', 'Elena Aprovacao', 'ativo', 40.4, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3772', 'Fábio Aprovacao', 'ativo', 157.72, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2107', 'Gisele Aprovacao', 'cancelado', 371.07, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6316', 'Hugo Aprovacao', 'ativo', 233.16, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-74605074fe');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1848', 'Ana Anexo', 'ativo', 38.48, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7545', 'Bruno Anexo', 'pendente', 465.45, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2696', 'Carla Anexo', 'ativo', 406.96, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9736', 'Diego Anexo', 'ativo', 97.36, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5857', 'Elena Anexo', 'pendente', 328.57, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5398', 'Fábio Anexo', 'concluido', 133.98, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3010', 'Gisele Anexo', 'concluido', 100.1, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-74605074fe');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7924', 'Hugo Anexo', 'ativo', 259.24, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-74605074fe');
