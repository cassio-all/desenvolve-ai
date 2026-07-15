-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-60d0d66970
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5718', 'Ana Colaborador', 'concluido', 177.18, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-60d0d66970', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-4412', 'Bruno Colaborador', 'ativo', 104.12, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-60d0d66970', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-8710', 'Carla Colaborador', 'concluido', 117.1, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-60d0d66970', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2341', 'Diego Colaborador', 'pendente', 273.41, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-60d0d66970', 'diego.colaborador4@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-8363', 'Elena Colaborador', 'cancelado', 333.63, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-60d0d66970', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-1698', 'Fábio Colaborador', 'concluido', 76.98, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-60d0d66970', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-2155', 'Gisele Colaborador', 'cancelado', 281.55, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-60d0d66970', 'gisele.colaborador7@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-5019', 'Hugo Colaborador', 'cancelado', 480.19, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-60d0d66970', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-2313', 'Ana Solicitacao', 'pendente', 243.13, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-23313', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-7776', 'Bruno Solicitacao', 'ativo', 447.76, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-93776', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5718', 'Carla Solicitacao', 'concluido', 307.18, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-29718', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6126', 'Diego Solicitacao', 'concluido', 341.26, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-83126', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6846', 'Elena Solicitacao', 'concluido', 58.46, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-04846', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-4984', 'Fábio Solicitacao', 'ativo', 19.84, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-50984', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1708', 'Gisele Solicitacao', 'ativo', 297.08, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-78708', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-6368', 'Hugo Solicitacao', 'ativo', 173.68, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-60d0d66970', 'REF-16368', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6954', 'Ana Aprovacao', 'concluido', 19.54, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8429', 'Bruno Aprovacao', 'pendente', 84.29, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-8885', 'Carla Aprovacao', 'pendente', 108.85, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8990', 'Diego Aprovacao', 'concluido', 329.9, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8471', 'Elena Aprovacao', 'cancelado', 294.71, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-8495', 'Fábio Aprovacao', 'cancelado', 164.95, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5642', 'Gisele Aprovacao', 'concluido', 66.42, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3609', 'Hugo Aprovacao', 'pendente', 166.09, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-60d0d66970');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2932', 'Ana Anexo', 'ativo', 449.32, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-1988', 'Bruno Anexo', 'ativo', 409.88, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1570', 'Carla Anexo', 'concluido', 235.7, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7946', 'Diego Anexo', 'concluido', 49.46, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5080', 'Elena Anexo', 'ativo', 120.8, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1073', 'Fábio Anexo', 'pendente', 210.73, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-4026', 'Gisele Anexo', 'concluido', 330.26, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-60d0d66970');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8938', 'Hugo Anexo', 'concluido', 419.38, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-60d0d66970');
