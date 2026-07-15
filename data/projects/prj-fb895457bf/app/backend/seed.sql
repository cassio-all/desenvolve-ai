-- seed de dados da aplicação gerada pela fábrica
-- project_id=prj-fb895457bf
-- synthetic=true

-- seed sintético: colaborador
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (1, 'COL-3415', 'Ana Colaborador', 'cancelado', 314.15, 'Registro sintético de colaborador #1 (fábrica)', 'synthetic', 'prj-fb895457bf', 'ana.colaborador1@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (2, 'COL-2875', 'Bruno Colaborador', 'cancelado', 258.75, 'Registro sintético de colaborador #2 (fábrica)', 'synthetic', 'prj-fb895457bf', 'bruno.colaborador2@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (3, 'COL-1148', 'Carla Colaborador', 'ativo', 151.48, 'Registro sintético de colaborador #3 (fábrica)', 'synthetic', 'prj-fb895457bf', 'carla.colaborador3@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (4, 'COL-8359', 'Diego Colaborador', 'cancelado', 343.59, 'Registro sintético de colaborador #4 (fábrica)', 'synthetic', 'prj-fb895457bf', 'diego.colaborador4@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (5, 'COL-9883', 'Elena Colaborador', 'cancelado', 498.83, 'Registro sintético de colaborador #5 (fábrica)', 'synthetic', 'prj-fb895457bf', 'elena.colaborador5@exemplo.local', 'usuario');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (6, 'COL-5880', 'Fábio Colaborador', 'ativo', 68.8, 'Registro sintético de colaborador #6 (fábrica)', 'synthetic', 'prj-fb895457bf', 'fábio.colaborador6@exemplo.local', 'admin');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (7, 'COL-6833', 'Gisele Colaborador', 'pendente', 208.33, 'Registro sintético de colaborador #7 (fábrica)', 'synthetic', 'prj-fb895457bf', 'gisele.colaborador7@exemplo.local', 'operador');
INSERT INTO colaborador (id, codigo, nome, status, valor, descricao, origem, projeto_id, email, papel) VALUES (8, 'COL-7474', 'Hugo Colaborador', 'concluido', 454.74, 'Registro sintético de colaborador #8 (fábrica)', 'synthetic', 'prj-fb895457bf', 'hugo.colaborador8@exemplo.local', 'gestor');

-- seed sintético: solicitacao
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (1, 'SOL-4161', 'Ana Solicitacao', 'pendente', 171.61, 'Registro sintético de solicitacao #1 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-66161', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (2, 'SOL-9437', 'Bruno Solicitacao', 'pendente', 124.37, 'Registro sintético de solicitacao #2 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-61437', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (3, 'SOL-5481', 'Carla Solicitacao', 'pendente', 484.81, 'Registro sintético de solicitacao #3 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-47481', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (4, 'SOL-5006', 'Diego Solicitacao', 'concluido', 80.06, 'Registro sintético de solicitacao #4 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-07006', 'media');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (5, 'SOL-4804', 'Elena Solicitacao', 'ativo', 88.04, 'Registro sintético de solicitacao #5 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-57804', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (6, 'SOL-5283', 'Fábio Solicitacao', 'cancelado', 292.83, 'Registro sintético de solicitacao #6 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-28283', 'alta');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (7, 'SOL-8974', 'Gisele Solicitacao', 'concluido', 309.74, 'Registro sintético de solicitacao #7 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-29974', 'baixa');
INSERT INTO solicitacao (id, codigo, nome, status, valor, descricao, origem, projeto_id, referencia, prioridade) VALUES (8, 'SOL-8291', 'Hugo Solicitacao', 'cancelado', 342.91, 'Registro sintético de solicitacao #8 (fábrica)', 'synthetic', 'prj-fb895457bf', 'REF-83291', 'media');

-- seed sintético: aprovacao
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'APR-3950', 'Ana Aprovacao', 'concluido', 499.5, 'Registro sintético de aprovacao #1 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'APR-1854', 'Bruno Aprovacao', 'concluido', 38.54, 'Registro sintético de aprovacao #2 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'APR-9159', 'Carla Aprovacao', 'cancelado', 161.59, 'Registro sintético de aprovacao #3 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'APR-8345', 'Diego Aprovacao', 'pendente', 383.45, 'Registro sintético de aprovacao #4 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'APR-8637', 'Elena Aprovacao', 'pendente', 36.37, 'Registro sintético de aprovacao #5 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'APR-4254', 'Fábio Aprovacao', 'concluido', 472.54, 'Registro sintético de aprovacao #6 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'APR-3148', 'Gisele Aprovacao', 'ativo', 181.48, 'Registro sintético de aprovacao #7 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO aprovacao (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'APR-4487', 'Hugo Aprovacao', 'cancelado', 164.87, 'Registro sintético de aprovacao #8 (fábrica)', 'synthetic', 'prj-fb895457bf');

-- seed sintético: anexo
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (1, 'ANE-7359', 'Ana Anexo', 'cancelado', 213.59, 'Registro sintético de anexo #1 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (2, 'ANE-6584', 'Bruno Anexo', 'ativo', 265.84, 'Registro sintético de anexo #2 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (3, 'ANE-2953', 'Carla Anexo', 'pendente', 29.53, 'Registro sintético de anexo #3 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (4, 'ANE-4146', 'Diego Anexo', 'concluido', 371.46, 'Registro sintético de anexo #4 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (5, 'ANE-6152', 'Elena Anexo', 'ativo', 481.52, 'Registro sintético de anexo #5 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (6, 'ANE-9388', 'Fábio Anexo', 'ativo', 293.88, 'Registro sintético de anexo #6 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (7, 'ANE-9661', 'Gisele Anexo', 'pendente', 386.61, 'Registro sintético de anexo #7 (fábrica)', 'synthetic', 'prj-fb895457bf');
INSERT INTO anexo (id, codigo, nome, status, valor, descricao, origem, projeto_id) VALUES (8, 'ANE-7083', 'Hugo Anexo', 'cancelado', 470.83, 'Registro sintético de anexo #8 (fábrica)', 'synthetic', 'prj-fb895457bf');
