-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-4eb0dce91f
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7652', 'Ana Colaborador', 'ativo', 26.52, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1948', 'Bruno Colaborador', 'ativo', 99.48, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4327', 'Carla Colaborador', 'cancelado', 323.27, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9411', 'Diego Colaborador', 'cancelado', 14.11, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3866', 'Elena Colaborador', 'concluido', 318.66, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1490', 'Fábio Colaborador', 'concluido', 224.9, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8883', 'Gisele Colaborador', 'cancelado', 28.83, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-3470', 'Hugo Colaborador', 'concluido', 184.7, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1230', 'Ana Solicitacao', 'concluido', 292.3, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-28230', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9358', 'Bruno Solicitacao', 'concluido', 243.58, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-73358', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1545', 'Carla Solicitacao', 'pendente', 25.45, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-01545', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6956', 'Diego Solicitacao', 'ativo', 139.56, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-62956', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7518', 'Elena Solicitacao', 'concluido', 155.18, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-14518', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6702', 'Fábio Solicitacao', 'concluido', 237.02, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-72702', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7537', 'Gisele Solicitacao', 'pendente', 435.37, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-42537', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6472', 'Hugo Solicitacao', 'ativo', 244.72, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-4eb0dce91f', 'REF-23472', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9379', 'Ana Aprovacao', 'cancelado', 493.79, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5336', 'Bruno Aprovacao', 'ativo', 393.36, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8511', 'Carla Aprovacao', 'cancelado', 155.11, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9948', 'Diego Aprovacao', 'ativo', 359.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-5447', 'Elena Aprovacao', 'cancelado', 394.47, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2178', 'Fábio Aprovacao', 'concluido', 31.78, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8919', 'Gisele Aprovacao', 'cancelado', 169.19, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9657', 'Hugo Aprovacao', 'pendente', 446.57, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-4eb0dce91f');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-8988', 'Ana Anexo', 'ativo', 249.88, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5542', 'Bruno Anexo', 'concluido', 65.42, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5295', 'Carla Anexo', 'cancelado', 102.95, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-1764', 'Diego Anexo', 'ativo', 287.64, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-8203', 'Elena Anexo', 'cancelado', 152.03, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6444', 'Fábio Anexo', 'ativo', 404.44, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9264', 'Gisele Anexo', 'ativo', 12.64, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6837', 'Hugo Anexo', 'pendente', 388.37, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-4eb0dce91f');
