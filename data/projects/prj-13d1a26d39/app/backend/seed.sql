-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-13d1a26d39
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8059', 'Ana Colaborador', 'cancelado', 440.59, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-1760', 'Bruno Colaborador', 'ativo', 37.6, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-4141', 'Carla Colaborador', 'pendente', 11.41, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5390', 'Diego Colaborador', 'concluido', 473.9, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-6982', 'Elena Colaborador', 'concluido', 419.82, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4249', 'Fábio Colaborador', 'pendente', 382.49, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5280', 'Gisele Colaborador', 'ativo', 232.8, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4804', 'Hugo Colaborador', 'ativo', 138.04, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6479', 'Ana Solicitacao', 'cancelado', 214.79, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-70479', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9335', 'Bruno Solicitacao', 'cancelado', 343.35, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-33335', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-1174', 'Carla Solicitacao', 'concluido', 91.74, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-58174', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2684', 'Diego Solicitacao', 'ativo', 246.84, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-23684', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-2644', 'Elena Solicitacao', 'ativo', 26.44, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-51644', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-7246', 'Fábio Solicitacao', 'concluido', 22.46, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-51246', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-5025', 'Gisele Solicitacao', 'pendente', 20.25, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-51025', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-4139', 'Hugo Solicitacao', 'cancelado', 421.39, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-13d1a26d39', 'REF-91139', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9761', 'Ana Aprovacao', 'pendente', 257.61, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4734', 'Bruno Aprovacao', 'concluido', 87.34, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7921', 'Carla Aprovacao', 'pendente', 219.21, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-7423', 'Diego Aprovacao', 'cancelado', 364.23, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4468', 'Elena Aprovacao', 'ativo', 304.68, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4822', 'Fábio Aprovacao', 'concluido', 308.22, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9531', 'Gisele Aprovacao', 'cancelado', 115.31, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9502', 'Hugo Aprovacao', 'concluido', 445.02, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-13d1a26d39');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-3344', 'Ana Anexo', 'ativo', 373.44, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2002', 'Bruno Anexo', 'concluido', 500.02, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-7479', 'Carla Anexo', 'cancelado', 164.79, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-7396', 'Diego Anexo', 'ativo', 353.96, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-5665', 'Elena Anexo', 'pendente', 376.65, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-5569', 'Fábio Anexo', 'pendente', 145.69, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9896', 'Gisele Anexo', 'ativo', 388.96, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-13d1a26d39');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-8873', 'Hugo Anexo', 'pendente', 188.73, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-13d1a26d39');
