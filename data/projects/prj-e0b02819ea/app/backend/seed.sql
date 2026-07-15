-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-e0b02819ea
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-8214', 'Ana Colaborador', 'concluido', 432.14, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'ana.colaborador1@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-9375', 'Bruno Colaborador', 'cancelado', 123.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-3626', 'Carla Colaborador', 'concluido', 16.26, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'carla.colaborador3@exemplo.local', 'gestor');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8023', 'Diego Colaborador', 'cancelado', 190.23, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-2793', 'Elena Colaborador', 'pendente', 207.93, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'elena.colaborador5@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-2397', 'Fábio Colaborador', 'pendente', 353.97, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'fábio.colaborador6@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-7961', 'Gisele Colaborador', 'pendente', 399.61, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-8191', 'Hugo Colaborador', 'cancelado', 421.91, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'hugo.colaborador8@exemplo.local', 'usuario');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-1894', 'Ana Solicitacao', 'concluido', 428.94, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-91894', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-8971', 'Bruno Solicitacao', 'cancelado', 219.71, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-20971', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-2589', 'Carla Solicitacao', 'pendente', 395.89, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-88589', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-4894', 'Diego Solicitacao', 'concluido', 28.94, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-01894', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-8745', 'Elena Solicitacao', 'pendente', 177.45, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-66745', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-6852', 'Fábio Solicitacao', 'ativo', 38.52, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-52852', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-1011', 'Gisele Solicitacao', 'cancelado', 170.11, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-66011', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-9368', 'Hugo Solicitacao', 'ativo', 83.68, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-e0b02819ea', 'REF-07368', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-5974', 'Ana Aprovacao', 'concluido', 429.74, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-8024', 'Bruno Aprovacao', 'ativo', 450.24, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-7669', 'Carla Aprovacao', 'pendente', 146.69, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-9936', 'Diego Aprovacao', 'ativo', 229.36, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-4582', 'Elena Aprovacao', 'concluido', 375.82, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-2749', 'Fábio Aprovacao', 'pendente', 197.49, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-9932', 'Gisele Aprovacao', 'ativo', 469.32, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-3697', 'Hugo Aprovacao', 'pendente', 466.97, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-e0b02819ea');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-1592', 'Ana Anexo', 'ativo', 415.92, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-2174', 'Bruno Anexo', 'concluido', 31.74, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2491', 'Carla Anexo', 'cancelado', 254.91, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-6751', 'Diego Anexo', 'cancelado', 327.51, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-3706', 'Elena Anexo', 'concluido', 187.06, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-6081', 'Fábio Anexo', 'pendente', 210.81, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-2064', 'Gisele Anexo', 'ativo', 110.64, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-e0b02819ea');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-4457', 'Hugo Anexo', 'pendente', 284.57, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-e0b02819ea');
