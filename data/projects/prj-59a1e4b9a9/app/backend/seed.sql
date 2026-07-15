-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-59a1e4b9a9
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-9866', 'Ana Colaborador', 'concluido', 38.66, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9557', 'Bruno Colaborador', 'pendente', 375.57, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6153', 'Carla Colaborador', 'pendente', 381.53, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-4902', 'Diego Colaborador', 'concluido', 439.02, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6596', 'Elena Colaborador', 'ativo', 35.96, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'elena.colaborador5@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8715', 'Fábio Colaborador', 'cancelado', 177.15, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4570', 'Gisele Colaborador', 'concluido', 335.7, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-1976', 'Hugo Colaborador', 'ativo', 149.76, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4605', 'Ana Solicitacao', 'pendente', 486.05, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-97605', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8213', 'Bruno Solicitacao', 'pendente', 422.13, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-91213', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-7442', 'Carla Solicitacao', 'concluido', 464.42, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-45442', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-1725', 'Diego Solicitacao', 'pendente', 97.25, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-08725', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-7836', 'Elena Solicitacao', 'ativo', 308.36, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-29836', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-9128', 'Fábio Solicitacao', 'ativo', 271.28, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-76128', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4246', 'Gisele Solicitacao', 'concluido', 12.46, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-00246', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8015', 'Hugo Solicitacao', 'cancelado', 50.15, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-59a1e4b9a9', 'REF-04015', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-8790', 'Ana Aprovacao', 'concluido', 287.9, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1958', 'Bruno Aprovacao', 'concluido', 99.58, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-2685', 'Carla Aprovacao', 'pendente', 406.85, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-5613', 'Diego Aprovacao', 'pendente', 366.13, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4198', 'Elena Aprovacao', 'concluido', 431.98, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9798', 'Fábio Aprovacao', 'concluido', 277.98, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-4523', 'Gisele Aprovacao', 'cancelado', 505.23, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-2250', 'Hugo Aprovacao', 'concluido', 322.5, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3389', 'Ana Anexo', 'pendente', 363.89, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7840', 'Bruno Anexo', 'ativo', 178.4, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-1480', 'Carla Anexo', 'ativo', 484.8, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3148', 'Diego Anexo', 'ativo', 201.48, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4078', 'Elena Anexo', 'concluido', 290.78, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-1319', 'Fábio Anexo', 'cancelado', 363.19, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-3551', 'Gisele Anexo', 'cancelado', 165.51, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-5518', 'Hugo Anexo', 'concluido', 65.18, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-59a1e4b9a9');
