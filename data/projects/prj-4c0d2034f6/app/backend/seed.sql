-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4c0d2034f6
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7296', 'Ana Colaborador', 'ativo', 232.96, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-8527', 'Bruno Colaborador', 'cancelado', 155.27, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3903', 'Carla Colaborador', 'cancelado', 49.03, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2724', 'Diego Colaborador', 'ativo', 357.24, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-7263', 'Elena Colaborador', 'cancelado', 292.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-7264', 'Fábio Colaborador', 'ativo', 22.64, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8269', 'Gisele Colaborador', 'pendente', 12.69, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2894', 'Hugo Colaborador', 'concluido', 318.94, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4021', 'Ana Solicitacao', 'pendente', 190.21, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-68021', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4031', 'Bruno Solicitacao', 'cancelado', 190.31, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-18031', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6663', 'Carla Solicitacao', 'cancelado', 96.63, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-08663', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-7680', 'Diego Solicitacao', 'ativo', 226.8, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-71680', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-9120', 'Elena Solicitacao', 'ativo', 211.2, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-70120', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7739', 'Fábio Solicitacao', 'cancelado', 157.39, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-14739', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3944', 'Gisele Solicitacao', 'ativo', 19.44, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-00944', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2285', 'Hugo Solicitacao', 'pendente', 202.85, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4c0d2034f6', 'REF-69285', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9420', 'Ana Aprovacao', 'ativo', 274.2, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5033', 'Bruno Aprovacao', 'pendente', 130.33, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-3838', 'Carla Aprovacao', 'concluido', 118.38, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1218', 'Diego Aprovacao', 'concluido', 102.18, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2960', 'Elena Aprovacao', 'ativo', 139.6, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-1496', 'Fábio Aprovacao', 'ativo', 294.96, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5115', 'Gisele Aprovacao', 'cancelado', 361.15, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6791', 'Hugo Aprovacao', 'cancelado', 347.91, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4c0d2034f6');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3140', 'Ana Anexo', 'ativo', 321.4, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-3656', 'Bruno Anexo', 'ativo', 416.56, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5157', 'Carla Anexo', 'pendente', 451.57, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-9084', 'Diego Anexo', 'ativo', 490.84, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6132', 'Elena Anexo', 'ativo', 101.32, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9987', 'Fábio Anexo', 'cancelado', 49.87, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-5941', 'Gisele Anexo', 'pendente', 189.41, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7063', 'Hugo Anexo', 'cancelado', 210.63, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4c0d2034f6');
