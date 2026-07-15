-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-3ab2203420
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-1251', 'Ana Colaborador', 'cancelado', 302.51, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-3ab2203420', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5647', 'Bruno Colaborador', 'cancelado', 496.47, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-3ab2203420', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1315', 'Carla Colaborador', 'cancelado', 143.15, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-3ab2203420', 'carla.colaborador3@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-5514', 'Diego Colaborador', 'concluido', 345.14, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-3ab2203420', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2389', 'Elena Colaborador', 'pendente', 453.89, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-3ab2203420', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8976', 'Fábio Colaborador', 'ativo', 509.76, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-3ab2203420', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-9726', 'Gisele Colaborador', 'concluido', 107.26, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-3ab2203420', 'gisele.colaborador7@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-4922', 'Hugo Colaborador', 'concluido', 309.22, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-3ab2203420', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-6494', 'Ana Solicitacao', 'concluido', 394.94, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-38494', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-1121', 'Bruno Solicitacao', 'pendente', 381.21, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-37121', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-3227', 'Carla Solicitacao', 'cancelado', 102.27, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-09227', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-2613', 'Diego Solicitacao', 'pendente', 416.13, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-40613', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-6037', 'Elena Solicitacao', 'pendente', 160.37, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-65037', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1553', 'Fábio Solicitacao', 'pendente', 245.53, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-73553', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-3376', 'Gisele Solicitacao', 'ativo', 463.76, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-95376', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5680', 'Hugo Solicitacao', 'ativo', 136.8, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-3ab2203420', 'REF-12680', 'baixa');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-7172', 'Ana Aprovacao', 'ativo', 331.72, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-4137', 'Bruno Aprovacao', 'pendente', 471.37, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-6730', 'Carla Aprovacao', 'concluido', 137.3, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-6809', 'Diego Aprovacao', 'pendente', 78.09, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-2141', 'Elena Aprovacao', 'pendente', 371.41, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-5968', 'Fábio Aprovacao', 'ativo', 139.68, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5683', 'Gisele Aprovacao', 'cancelado', 436.83, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4880', 'Hugo Aprovacao', 'ativo', 248.8, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-3ab2203420');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-9376', 'Ana Anexo', 'ativo', 103.76, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-8828', 'Bruno Anexo', 'ativo', 368.28, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-4800', 'Carla Anexo', 'ativo', 208.0, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4847', 'Diego Anexo', 'cancelado', 288.47, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3810', 'Elena Anexo', 'concluido', 388.1, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7754', 'Fábio Anexo', 'concluido', 237.54, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-1439', 'Gisele Anexo', 'cancelado', 414.39, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-3ab2203420');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-1385', 'Hugo Anexo', 'pendente', 173.85, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-3ab2203420');
