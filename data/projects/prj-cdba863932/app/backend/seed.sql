-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-cdba863932
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-5699', 'Ana Colaborador', 'cancelado', 506.99, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-cdba863932', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-3271', 'Bruno Colaborador', 'cancelado', 32.71, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-cdba863932', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-9609', 'Carla Colaborador', 'pendente', 396.09, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-cdba863932', 'carla.colaborador3@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-7238', 'Diego Colaborador', 'concluido', 262.38, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-cdba863932', 'diego.colaborador4@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-3218', 'Elena Colaborador', 'concluido', 342.18, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-cdba863932', 'elena.colaborador5@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-4283', 'Fábio Colaborador', 'cancelado', 12.83, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-cdba863932', 'fábio.colaborador6@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-5513', 'Gisele Colaborador', 'pendente', 445.13, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-cdba863932', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-9544', 'Hugo Colaborador', 'ativo', 215.44, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-cdba863932', 'hugo.colaborador8@exemplo.local', 'admin');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-9476', 'Ana Solicitacao', 'ativo', 224.76, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-71476', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-6444', 'Bruno Solicitacao', 'ativo', 444.44, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-43444', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-4945', 'Carla Solicitacao', 'pendente', 79.45, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-56945', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-6034', 'Diego Solicitacao', 'concluido', 40.34, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-03034', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8556', 'Elena Solicitacao', 'ativo', 355.56, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-34556', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-1885', 'Fábio Solicitacao', 'pendente', 488.85, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-47885', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-9651', 'Gisele Solicitacao', 'cancelado', 116.51, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-60651', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-5229', 'Hugo Solicitacao', 'pendente', 452.29, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-cdba863932', 'REF-94229', 'alta');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-6484', 'Ana Aprovacao', 'ativo', 14.84, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-6036', 'Bruno Aprovacao', 'ativo', 230.36, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-5551', 'Carla Aprovacao', 'cancelado', 185.51, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-2454', 'Diego Aprovacao', 'concluido', 244.54, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8124', 'Elena Aprovacao', 'ativo', 221.24, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4106', 'Fábio Aprovacao', 'concluido', 201.06, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-5861', 'Gisele Aprovacao', 'pendente', 428.61, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-9622', 'Hugo Aprovacao', 'concluido', 156.22, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-cdba863932');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-2786', 'Ana Anexo', 'concluido', 367.86, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6664', 'Bruno Anexo', 'ativo', 46.64, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-3115', 'Carla Anexo', 'cancelado', 61.15, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-3398', 'Diego Anexo', 'concluido', 123.98, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-9573', 'Elena Anexo', 'pendente', 385.73, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-3310', 'Fábio Anexo', 'concluido', 343.1, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-6134', 'Gisele Anexo', 'concluido', 421.34, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-cdba863932');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-2224', 'Hugo Anexo', 'ativo', 12.24, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-cdba863932');
