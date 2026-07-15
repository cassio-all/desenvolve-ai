-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-6b72fd65d1
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3964', 'Ana Colaborador', 'ativo', 169.64, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8876', 'Bruno Colaborador', 'ativo', 388.76, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1045', 'Carla Colaborador', 'pendente', 390.45, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8119', 'Diego Colaborador', 'cancelado', 251.19, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-4204', 'Elena Colaborador', 'ativo', 172.04, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-6352', 'Fábio Colaborador', 'ativo', 393.52, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7386', 'Gisele Colaborador', 'concluido', 283.86, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3724', 'Hugo Colaborador', 'ativo', 427.24, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-3328', 'Ana Solicitacao', 'ativo', 23.28, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-01328', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9057', 'Bruno Solicitacao', 'pendente', 180.57, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-67057', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-9893', 'Carla Solicitacao', 'pendente', 168.93, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-15893', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6016', 'Diego Solicitacao', 'ativo', 270.16, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-76016', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6655', 'Elena Solicitacao', 'cancelado', 176.55, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-16655', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7457', 'Fábio Solicitacao', 'pendente', 344.57, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-83457', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3117', 'Gisele Solicitacao', 'pendente', 411.17, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-90117', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3551', 'Hugo Solicitacao', 'cancelado', 485.51, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-6b72fd65d1', 'REF-97551', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5553', 'Ana Aprovacao', 'pendente', 295.53, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-9623', 'Bruno Aprovacao', 'cancelado', 336.23, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3351', 'Carla Aprovacao', 'cancelado', 463.51, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-3786', 'Diego Aprovacao', 'concluido', 317.86, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5332', 'Elena Aprovacao', 'ativo', 423.32, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5769', 'Fábio Aprovacao', 'pendente', 457.69, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-1706', 'Gisele Aprovacao', 'concluido', 137.06, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9197', 'Hugo Aprovacao', 'pendente', 251.97, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-6b72fd65d1');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-4085', 'Ana Anexo', 'pendente', 270.85, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7024', 'Bruno Anexo', 'ativo', 320.24, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2704', 'Carla Anexo', 'ativo', 237.04, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-2219', 'Diego Anexo', 'cancelado', 342.19, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2545', 'Elena Anexo', 'pendente', 165.45, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7531', 'Fábio Anexo', 'cancelado', 395.31, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2084', 'Gisele Anexo', 'ativo', 450.84, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5890', 'Hugo Anexo', 'concluido', 178.9, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-6b72fd65d1');
