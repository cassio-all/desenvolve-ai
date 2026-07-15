-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-5335c22ece
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3156', 'Ana Colaborador', 'ativo', 221.56, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-5335c22ece', 'ana.colaborador1@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-5756', 'Bruno Colaborador', 'ativo', 37.56, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-5335c22ece', 'bruno.colaborador2@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-6501', 'Carla Colaborador', 'pendente', 15.01, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-5335c22ece', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-2755', 'Diego Colaborador', 'cancelado', 107.55, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-5335c22ece', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-1106', 'Elena Colaborador', 'concluido', 351.06, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-5335c22ece', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-8087', 'Fábio Colaborador', 'cancelado', 420.87, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-5335c22ece', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-8408', 'Gisele Colaborador', 'ativo', 244.08, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-5335c22ece', 'gisele.colaborador7@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9902', 'Hugo Colaborador', 'concluido', 179.02, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-5335c22ece', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-7687', 'Ana Solicitacao', 'cancelado', 496.87, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-48687', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9202', 'Bruno Solicitacao', 'concluido', 332.02, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-32202', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-6941', 'Carla Solicitacao', 'pendente', 339.41, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-82941', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-9423', 'Diego Solicitacao', 'cancelado', 174.23, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-66423', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4799', 'Elena Solicitacao', 'cancelado', 97.99, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-58799', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-2857', 'Fábio Solicitacao', 'pendente', 368.57, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-85857', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-4652', 'Gisele Solicitacao', 'ativo', 246.52, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-73652', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-3656', 'Hugo Solicitacao', 'ativo', 96.56, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-5335c22ece', 'REF-08656', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-9052', 'Ana Aprovacao', 'ativo', 70.52, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1630', 'Bruno Aprovacao', 'concluido', 446.3, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7897', 'Carla Aprovacao', 'pendente', 278.97, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-4217', 'Diego Aprovacao', 'pendente', 32.17, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-6410', 'Elena Aprovacao', 'concluido', 334.1, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-9873', 'Fábio Aprovacao', 'pendente', 318.73, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-7454', 'Gisele Aprovacao', 'concluido', 114.54, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-7685', 'Hugo Aprovacao', 'pendente', 356.85, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-5335c22ece');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-6573', 'Ana Anexo', 'pendente', 305.73, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6657', 'Bruno Anexo', 'pendente', 406.57, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-5231', 'Carla Anexo', 'cancelado', 42.31, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4869', 'Diego Anexo', 'pendente', 128.69, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6608', 'Elena Anexo', 'ativo', 186.08, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-7632', 'Fábio Anexo', 'ativo', 186.32, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9728', 'Gisele Anexo', 'ativo', 207.28, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-5335c22ece');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7315', 'Hugo Anexo', 'cancelado', 343.15, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-5335c22ece');
