-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-dd7d941789
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-4637', 'Ana Colaborador', 'pendente', 216.37, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-dd7d941789', 'ana.colaborador1@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5134', 'Bruno Colaborador', 'concluido', 101.34, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-dd7d941789', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9521', 'Carla Colaborador', 'pendente', 265.21, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-dd7d941789', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-1377', 'Diego Colaborador', 'pendente', 53.77, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-dd7d941789', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5556', 'Elena Colaborador', 'ativo', 135.56, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-dd7d941789', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-9134', 'Fábio Colaborador', 'concluido', 221.34, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-dd7d941789', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-1085', 'Gisele Colaborador', 'pendente', 300.85, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-dd7d941789', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2156', 'Hugo Colaborador', 'ativo', 191.56, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-dd7d941789', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3366', 'Ana Solicitacao', 'concluido', 213.66, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-20366', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1310', 'Bruno Solicitacao', 'concluido', 23.1, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-01310', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5302', 'Carla Solicitacao', 'concluido', 123.02, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-11302', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2996', 'Diego Solicitacao', 'ativo', 239.96, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-72996', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-1278', 'Elena Solicitacao', 'concluido', 92.78, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-58278', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4491', 'Fábio Solicitacao', 'cancelado', 114.91, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-60491', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-6919', 'Gisele Solicitacao', 'cancelado', 349.19, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-83919', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9834', 'Hugo Solicitacao', 'concluido', 48.34, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-dd7d941789', 'REF-53834', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5941', 'Ana Aprovacao', 'pendente', 219.41, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8878', 'Bruno Aprovacao', 'concluido', 278.78, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-1692', 'Carla Aprovacao', 'ativo', 206.92, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1234', 'Diego Aprovacao', 'concluido', 82.34, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-7877', 'Elena Aprovacao', 'pendente', 318.77, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-3553', 'Fábio Aprovacao', 'pendente', 395.53, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4665', 'Gisele Aprovacao', 'pendente', 426.65, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2760', 'Hugo Aprovacao', 'ativo', 327.6, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-dd7d941789');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9133', 'Ana Anexo', 'pendente', 251.33, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6777', 'Bruno Anexo', 'pendente', 117.77, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-8834', 'Carla Anexo', 'concluido', 288.34, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9665', 'Diego Anexo', 'pendente', 116.65, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2870', 'Elena Anexo', 'concluido', 348.7, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-2714', 'Fábio Anexo', 'concluido', 147.14, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6441', 'Gisele Anexo', 'pendente', 254.41, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-dd7d941789');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4202', 'Hugo Anexo', 'concluido', 322.02, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-dd7d941789');
