-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-9a361a4d62
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-7186', 'Ana Colaborador', 'concluido', 441.86, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-6485', 'Bruno Colaborador', 'pendente', 144.85, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'bruno.colaborador2@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4954', 'Carla Colaborador', 'concluido', 189.54, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-9044', 'Diego Colaborador', 'ativo', 130.44, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'diego.colaborador4@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2542', 'Elena Colaborador', 'concluido', 85.42, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2014', 'Fábio Colaborador', 'concluido', 480.14, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'fábio.colaborador6@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-4008', 'Gisele Colaborador', 'ativo', 310.08, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9760', 'Hugo Colaborador', 'ativo', 87.6, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4120', 'Ana Solicitacao', 'ativo', 91.2, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-08120', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-4968', 'Bruno Solicitacao', 'ativo', 119.68, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-10968', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-8517', 'Carla Solicitacao', 'pendente', 505.17, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-49517', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9718', 'Diego Solicitacao', 'concluido', 37.18, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-52718', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6931', 'Elena Solicitacao', 'cancelado', 59.31, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-54931', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-8644', 'Fábio Solicitacao', 'ativo', 126.44, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-11644', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1587', 'Gisele Solicitacao', 'cancelado', 55.87, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-54587', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4946', 'Hugo Solicitacao', 'concluido', 429.46, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-9a361a4d62', 'REF-91946', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-1849', 'Ana Aprovacao', 'pendente', 398.49, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6029', 'Bruno Aprovacao', 'pendente', 420.29, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7472', 'Carla Aprovacao', 'ativo', 214.72, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2102', 'Diego Aprovacao', 'concluido', 311.02, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8800', 'Elena Aprovacao', 'ativo', 188.0, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4478', 'Fábio Aprovacao', 'concluido', 204.78, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-8195', 'Gisele Aprovacao', 'cancelado', 131.95, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9398', 'Hugo Aprovacao', 'concluido', 353.98, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-9a361a4d62');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-5325', 'Ana Anexo', 'pendente', 123.25, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-7076', 'Bruno Anexo', 'ativo', 110.76, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3022', 'Carla Anexo', 'concluido', 260.22, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4825', 'Diego Anexo', 'pendente', 118.25, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-4790', 'Elena Anexo', 'concluido', 437.9, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5720', 'Fábio Anexo', 'ativo', 317.2, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9776', 'Gisele Anexo', 'ativo', 177.76, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-9a361a4d62');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4220', 'Hugo Anexo', 'ativo', 232.2, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-9a361a4d62');
