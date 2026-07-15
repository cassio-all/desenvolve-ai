-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-0a8e53474a
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9844', 'Ana Colaborador', 'ativo', 88.44, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4370', 'Bruno Colaborador', 'concluido', 423.7, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6276', 'Carla Colaborador', 'ativo', 332.76, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2309', 'Diego Colaborador', 'pendente', 233.09, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-5564', 'Elena Colaborador', 'ativo', 175.64, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2962', 'Fábio Colaborador', 'concluido', 179.62, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3459', 'Gisele Colaborador', 'cancelado', 354.59, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2941', 'Hugo Colaborador', 'pendente', 449.41, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-5159', 'Ana Solicitacao', 'cancelado', 141.59, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-13159', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6507', 'Bruno Solicitacao', 'cancelado', 495.07, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-48507', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1611', 'Carla Solicitacao', 'cancelado', 326.11, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-81611', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4708', 'Diego Solicitacao', 'ativo', 117.08, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-10708', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-3098', 'Elena Solicitacao', 'concluido', 300.98, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-79098', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2663', 'Fábio Solicitacao', 'cancelado', 16.63, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-00663', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-7959', 'Gisele Solicitacao', 'cancelado', 289.59, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-77959', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2975', 'Hugo Solicitacao', 'cancelado', 489.75, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-0a8e53474a', 'REF-47975', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9629', 'Ana Aprovacao', 'pendente', 16.29, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-3686', 'Bruno Aprovacao', 'concluido', 86.86, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6361', 'Carla Aprovacao', 'pendente', 503.61, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5330', 'Diego Aprovacao', 'concluido', 223.3, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-1924', 'Elena Aprovacao', 'ativo', 79.24, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6888', 'Fábio Aprovacao', 'ativo', 268.88, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-2382', 'Gisele Aprovacao', 'concluido', 233.82, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-6626', 'Hugo Aprovacao', 'concluido', 386.26, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-0a8e53474a');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3395', 'Ana Anexo', 'cancelado', 373.95, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8864', 'Bruno Anexo', 'ativo', 278.64, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-6773', 'Carla Anexo', 'pendente', 17.73, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5594', 'Diego Anexo', 'concluido', 405.94, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4932', 'Elena Anexo', 'ativo', 419.32, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7732', 'Fábio Anexo', 'ativo', 97.32, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2891', 'Gisele Anexo', 'cancelado', 378.91, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-0a8e53474a');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6568', 'Hugo Anexo', 'ativo', 405.68, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-0a8e53474a');
