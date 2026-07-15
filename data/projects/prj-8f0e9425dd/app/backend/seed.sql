-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-8f0e9425dd
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8375', 'Ana Colaborador', 'cancelado', 213.75, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9122', 'Bruno Colaborador', 'concluido', 381.22, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'bruno.colaborador2@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-7508', 'Carla Colaborador', 'ativo', 245.08, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-3130', 'Diego Colaborador', 'concluido', 411.3, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3213', 'Elena Colaborador', 'pendente', 302.13, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1326', 'Fábio Colaborador', 'concluido', 63.26, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-3715', 'Gisele Colaborador', 'cancelado', 397.15, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-2837', 'Hugo Colaborador', 'pendente', 108.37, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'hugo.colaborador8@exemplo.local', 'operador');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6256', 'Ana Solicitacao', 'ativo', 32.56, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-02256', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-2873', 'Bruno Solicitacao', 'pendente', 478.73, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-46873', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7262', 'Carla Solicitacao', 'concluido', 372.62, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-86262', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2673', 'Diego Solicitacao', 'pendente', 186.73, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-17673', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6469', 'Elena Solicitacao', 'pendente', 324.69, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-81469', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5753', 'Fábio Solicitacao', 'pendente', 47.53, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-53753', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4148', 'Gisele Solicitacao', 'ativo', 151.48, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-64148', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-2907', 'Hugo Solicitacao', 'cancelado', 59.07, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-8f0e9425dd', 'REF-04907', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-2621', 'Ana Aprovacao', 'pendente', 496.21, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-5541', 'Bruno Aprovacao', 'pendente', 225.41, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2916', 'Carla Aprovacao', 'ativo', 319.16, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-1748', 'Diego Aprovacao', 'ativo', 437.48, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4568', 'Elena Aprovacao', 'ativo', 335.68, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-6221', 'Fábio Aprovacao', 'pendente', 162.21, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4878', 'Gisele Aprovacao', 'concluido', 488.78, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4474', 'Hugo Aprovacao', 'concluido', 464.74, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-8f0e9425dd');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5131', 'Ana Anexo', 'cancelado', 391.31, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-5803', 'Bruno Anexo', 'cancelado', 78.03, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3038', 'Carla Anexo', 'concluido', 340.38, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-5240', 'Diego Anexo', 'ativo', 112.4, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-2736', 'Elena Anexo', 'ativo', 287.36, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-8720', 'Fábio Anexo', 'ativo', 477.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3915', 'Gisele Anexo', 'cancelado', 39.15, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-6559', 'Hugo Anexo', 'cancelado', 275.59, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-8f0e9425dd');
